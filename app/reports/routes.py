from datetime import date, datetime, timedelta

from flask import render_template, request
from flask_login import login_required, current_user
from sqlalchemy import func

from app.reports import reports_bp
from app.decorators import role_required
from app.extensions import db
from app.models.order import Order
from app.models.order_item import OrderItem
from app.models.product import Product
from app.models.store import Store


def get_current_store_id():
    if current_user.employee:
        return current_user.employee.store_id
    return None


@reports_bp.route("/revenue")
@login_required
@role_required("ADMIN", "MANAGER")
def revenue_report():
    today = date.today()
    current_store_id = get_current_store_id()
    is_manager = current_user.role and current_user.role.role_name == "MANAGER"

    start_date = request.args.get("start_date", "").strip()
    end_date = request.args.get("end_date", "").strip()

    start_dt = None
    end_dt = None

    if start_date:
        try:
            start_dt = datetime.strptime(start_date, "%Y-%m-%d")
        except ValueError:
            start_dt = None

    if end_date:
        try:
            end_dt = datetime.strptime(end_date, "%Y-%m-%d") + timedelta(days=1)
        except ValueError:
            end_dt = None

    if start_dt and end_dt:
    # end_dt đang bị cộng 1 ngày để lọc hết ngày cuối,
    # nên cần so sánh bằng giá trị gốc từ input
        raw_start = datetime.strptime(start_date, "%Y-%m-%d").date()
        raw_end = datetime.strptime(end_date, "%Y-%m-%d").date()

        if raw_end < raw_start:
            flash("Đến ngày phải lớn hơn hoặc bằng Từ ngày.", "danger")
            return render_template(
                "reports/revenue.html",
                paid_orders_today=0,
                revenue_today=0,
                total_paid_orders=0,
                total_revenue=0,
                revenue_by_store=[],
                top_products=[],
                start_date=start_date,
                end_date=end_date,
                is_manager=is_manager
            )

    revenue_statuses = ["paid", "cleared"]

    report_filters = [Order.status.in_(revenue_statuses)]

    if is_manager and current_store_id:
        report_filters.append(Order.store_id == current_store_id)

    if start_dt:
        report_filters.append(Order.order_time >= start_dt)

    if end_dt:
        report_filters.append(Order.order_time < end_dt)

    # Tóm tắt doanh thu hôm nay
    paid_today_query = Order.query.filter(
        Order.status.in_(revenue_statuses),
        func.date(Order.order_time) == today
    )
    if is_manager and current_store_id:
        paid_today_query = paid_today_query.filter(Order.store_id == current_store_id)

    paid_orders_today = paid_today_query.count()

    revenue_today_query = db.session.query(
        func.coalesce(func.sum(Order.total_amount), 0)
    ).filter(
        Order.status.in_(revenue_statuses),
        func.date(Order.order_time) == today
    )
    if is_manager and current_store_id:
        revenue_today_query = revenue_today_query.filter(Order.store_id == current_store_id)

    revenue_today = revenue_today_query.scalar() or 0

    # Tổng doanh thu theo bộ lọc
    total_paid_orders = db.session.query(
        func.count(Order.order_id)
    ).filter(*report_filters).scalar() or 0

    total_revenue = db.session.query(
        func.coalesce(func.sum(Order.total_amount), 0)
    ).filter(*report_filters).scalar() or 0

    # Doanh thu theo cửa hàng
    revenue_by_store_query = (
        db.session.query(
            Store.store_name,
            func.count(Order.order_id).label("paid_orders"),
            func.coalesce(func.sum(Order.total_amount), 0).label("revenue")
        )
        .join(Order, Order.store_id == Store.store_id)
        .filter(*report_filters)
        .group_by(Store.store_id, Store.store_name)
        .order_by(func.coalesce(func.sum(Order.total_amount), 0).desc())
    )

    revenue_by_store = revenue_by_store_query.all()

    # Top sản phẩm bán chạy
    top_products_query = (
        db.session.query(
            Product.product_name,
            func.coalesce(func.sum(OrderItem.quantity), 0).label("total_quantity"),
            func.coalesce(func.sum(OrderItem.line_total), 0).label("total_revenue")
        )
        .join(OrderItem, OrderItem.product_id == Product.product_id)
        .join(Order, Order.order_id == OrderItem.order_id)
        .filter(*report_filters)
        .group_by(Product.product_id, Product.product_name)
        .order_by(func.coalesce(func.sum(OrderItem.quantity), 0).desc())
    )

    top_products = top_products_query.limit(10).all()

    return render_template(
        "reports/revenue.html",
        paid_orders_today=paid_orders_today,
        revenue_today=revenue_today,
        total_paid_orders=total_paid_orders,
        total_revenue=total_revenue,
        revenue_by_store=revenue_by_store,
        top_products=top_products,
        start_date=start_date,
        end_date=end_date,
        is_manager=is_manager
    )