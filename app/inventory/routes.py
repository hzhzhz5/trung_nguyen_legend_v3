from datetime import datetime, timedelta
from flask import render_template, redirect, url_for, flash, request
from decimal import Decimal
from uuid import uuid4

from flask_login import login_required, current_user

from app.inventory import inventory_bp

from app.decorators import role_required
from app.extensions import db
from app.models.store import Store
from app.models.ingredient import Ingredient
from app.models.supplier import Supplier
from app.models.purchase_order import PurchaseOrder
from app.models.purchase_order_item import PurchaseOrderItem
from app.models.store_inventory import StoreInventory
from app.models.inventory_transaction import InventoryTransaction

from app.inventory.forms import (
    IngredientForm,
    SupplierForm,
    CreatePurchaseOrderForm,
    AddPurchaseOrderItemForm,
    SubmitApprovalForm,
    ApprovePurchaseOrderForm,
    RejectPurchaseOrderForm,
    ConfirmReceiveForm,
    DeletePurchaseOrderForm,
    ConsumeInventoryForm,
)


def generate_purchase_order_code():
    return f"PO{uuid4().hex[:8].upper()}"


def recalculate_purchase_order_total(purchase_order):
    total = sum(item.line_total for item in purchase_order.items) if purchase_order.items else Decimal("0")
    purchase_order.total_amount = total


def load_store_choices(form):
    if current_user.role and current_user.role.role_name == "MANAGER":
        if not current_user.employee:
            form.store_id.choices = []
            return

        store = current_user.employee.store
        form.store_id.choices = [
            (store.store_id, f"{store.store_code} - {store.store_name}")
        ]
    else:
        stores = Store.query.order_by(Store.store_name.asc()).all()
        form.store_id.choices = [
            (store.store_id, f"{store.store_code} - {store.store_name}")
            for store in stores
        ]


def load_supplier_choices(form):
    suppliers = Supplier.query.filter_by(status="active").order_by(Supplier.supplier_name.asc()).all()
    form.supplier_id.choices = [
        (supplier.supplier_id, f"{supplier.supplier_code} - {supplier.supplier_name}")
        for supplier in suppliers
    ]


def load_ingredient_choices(form):
    ingredients = Ingredient.query.filter_by(status="active").order_by(Ingredient.ingredient_name.asc()).all()
    form.ingredient_id.choices = [
        (ingredient.ingredient_id, f"{ingredient.ingredient_name} ({ingredient.unit})")
        for ingredient in ingredients
    ]

def is_admin():
    return current_user.role and current_user.role.role_name == "ADMIN"


def is_manager():
    return current_user.role and current_user.role.role_name == "MANAGER"


def manager_can_access_purchase_order(purchase_order):
    return (
        current_user.employee
        and purchase_order.store_id == current_user.employee.store_id
    )


# =========================
# INGREDIENT ROUTES
# =========================

@inventory_bp.route("/ingredients")
@login_required
@role_required("ADMIN", "MANAGER")
def ingredients_list():
    ingredients = Ingredient.query.order_by(Ingredient.ingredient_id.desc()).all()
    return render_template("inventory/ingredients_list.html", ingredients=ingredients)


@inventory_bp.route("/ingredients/create", methods=["GET", "POST"])
@login_required
@role_required("ADMIN", "MANAGER")
def create_ingredient():
    form = IngredientForm()

    if form.validate_on_submit():
        existing_ingredient = Ingredient.query.filter_by(
            ingredient_code=form.ingredient_code.data.strip()
        ).first()

        if existing_ingredient:
            flash("Mã nguyên liệu đã tồn tại.", "danger")
            return render_template("inventory/ingredient_form.html", form=form, title="Thêm nguyên liệu")

        ingredient = Ingredient(
            ingredient_code=form.ingredient_code.data.strip(),
            ingredient_name=form.ingredient_name.data.strip(),
            unit=form.unit.data.strip(),
            min_stock_level=form.min_stock_level.data,
            status=form.status.data
        )

        db.session.add(ingredient)
        db.session.commit()

        flash("Thêm nguyên liệu thành công.", "success")
        return redirect(url_for("inventory.ingredients_list"))

    return render_template("inventory/ingredient_form.html", form=form, title="Thêm nguyên liệu")


@inventory_bp.route("/ingredients/<int:ingredient_id>/edit", methods=["GET", "POST"])
@login_required
@role_required("ADMIN", "MANAGER")
def edit_ingredient(ingredient_id):
    ingredient = Ingredient.query.get_or_404(ingredient_id)
    form = IngredientForm(obj=ingredient)

    if form.validate_on_submit():
        existing_ingredient = Ingredient.query.filter(
            Ingredient.ingredient_code == form.ingredient_code.data.strip(),
            Ingredient.ingredient_id != ingredient.ingredient_id
        ).first()

        if existing_ingredient:
            flash("Mã nguyên liệu đã tồn tại ở nguyên liệu khác.", "danger")
            return render_template("inventory/ingredient_form.html", form=form, title="Sửa nguyên liệu")

        ingredient.ingredient_code = form.ingredient_code.data.strip()
        ingredient.ingredient_name = form.ingredient_name.data.strip()
        ingredient.unit = form.unit.data.strip()
        ingredient.min_stock_level = form.min_stock_level.data
        ingredient.status = form.status.data

        db.session.commit()

        flash("Cập nhật nguyên liệu thành công.", "success")
        return redirect(url_for("inventory.ingredients_list"))

    return render_template("inventory/ingredient_form.html", form=form, title="Sửa nguyên liệu")


@inventory_bp.route("/ingredients/<int:ingredient_id>/delete", methods=["POST"])
@login_required
@role_required("ADMIN", "MANAGER")
def delete_ingredient(ingredient_id):
    ingredient = Ingredient.query.get_or_404(ingredient_id)

    if ingredient.purchase_order_items or ingredient.inventory_records or ingredient.inventory_transactions:
        flash("Không thể xóa nguyên liệu đã phát sinh giao dịch hoặc tồn kho.", "danger")
        return redirect(url_for("inventory.ingredients_list"))

    db.session.delete(ingredient)
    db.session.commit()

    flash("Xóa nguyên liệu thành công.", "success")
    return redirect(url_for("inventory.ingredients_list"))


# =========================
# SUPPLIER ROUTES
# =========================

@inventory_bp.route("/suppliers")
@login_required
@role_required("ADMIN", "MANAGER")
def suppliers_list():
    suppliers = Supplier.query.order_by(Supplier.supplier_id.desc()).all()
    return render_template("inventory/suppliers_list.html", suppliers=suppliers)


@inventory_bp.route("/suppliers/create", methods=["GET", "POST"])
@login_required
@role_required("ADMIN", "MANAGER")
def create_supplier():
    form = SupplierForm()

    if form.validate_on_submit():
        existing_supplier = Supplier.query.filter_by(
            supplier_code=form.supplier_code.data.strip()
        ).first()

        if existing_supplier:
            flash("Mã nhà cung cấp đã tồn tại.", "danger")
            return render_template("inventory/supplier_form.html", form=form, title="Thêm nhà cung cấp")

        supplier = Supplier(
            supplier_code=form.supplier_code.data.strip(),
            supplier_name=form.supplier_name.data.strip(),
            phone=form.phone.data.strip() if form.phone.data else None,
            email=form.email.data.strip() if form.email.data else None,
            address=form.address.data.strip() if form.address.data else None,
            status=form.status.data
        )

        db.session.add(supplier)
        db.session.commit()

        flash("Thêm nhà cung cấp thành công.", "success")
        return redirect(url_for("inventory.suppliers_list"))

    return render_template("inventory/supplier_form.html", form=form, title="Thêm nhà cung cấp")


@inventory_bp.route("/suppliers/<int:supplier_id>/edit", methods=["GET", "POST"])
@login_required
@role_required("ADMIN", "MANAGER")
def edit_supplier(supplier_id):
    supplier = Supplier.query.get_or_404(supplier_id)
    form = SupplierForm(obj=supplier)

    if form.validate_on_submit():
        existing_supplier = Supplier.query.filter(
            Supplier.supplier_code == form.supplier_code.data.strip(),
            Supplier.supplier_id != supplier.supplier_id
        ).first()

        if existing_supplier:
            flash("Mã nhà cung cấp đã tồn tại ở nhà cung cấp khác.", "danger")
            return render_template("inventory/supplier_form.html", form=form, title="Sửa nhà cung cấp")

        supplier.supplier_code = form.supplier_code.data.strip()
        supplier.supplier_name = form.supplier_name.data.strip()
        supplier.phone = form.phone.data.strip() if form.phone.data else None
        supplier.email = form.email.data.strip() if form.email.data else None
        supplier.address = form.address.data.strip() if form.address.data else None
        supplier.status = form.status.data

        db.session.commit()

        flash("Cập nhật nhà cung cấp thành công.", "success")
        return redirect(url_for("inventory.suppliers_list"))

    return render_template("inventory/supplier_form.html", form=form, title="Sửa nhà cung cấp")


@inventory_bp.route("/suppliers/<int:supplier_id>/delete", methods=["POST"])
@login_required
@role_required("ADMIN", "MANAGER")
def delete_supplier(supplier_id):
    supplier = Supplier.query.get_or_404(supplier_id)

    if supplier.purchase_orders:
        flash("Không thể xóa nhà cung cấp đã có phiếu nhập.", "danger")
        return redirect(url_for("inventory.suppliers_list"))

    db.session.delete(supplier)
    db.session.commit()

    flash("Xóa nhà cung cấp thành công.", "success")
    return redirect(url_for("inventory.suppliers_list"))


# =========================
# PURCHASE ORDER ROUTES
# =========================

@inventory_bp.route("/purchase-orders")
@login_required
@role_required("ADMIN", "MANAGER")
def purchase_orders_list():
    query = PurchaseOrder.query.order_by(PurchaseOrder.purchase_order_id.desc())

    if current_user.role and current_user.role.role_name == "MANAGER":
        if current_user.employee:
            query = query.filter_by(store_id=current_user.employee.store_id)

    start_date = request.args.get("start_date", "").strip()
    end_date = request.args.get("end_date", "").strip()

    if start_date:
        try:
            start_dt = datetime.strptime(start_date, "%Y-%m-%d")
            query = query.filter(PurchaseOrder.order_date >= start_dt)
        except ValueError:
            flash("Start date không hợp lệ.", "danger")

    if end_date:
        try:
            end_dt = datetime.strptime(end_date, "%Y-%m-%d") + timedelta(days=1)
            query = query.filter(PurchaseOrder.order_date < end_dt)
        except ValueError:
            flash("End date không hợp lệ.", "danger")

    purchase_orders = query.all()

    return render_template(
        "inventory/purchase_orders_list.html",
        purchase_orders=purchase_orders,
        start_date=start_date,
        end_date=end_date
    )


@inventory_bp.route("/purchase-orders/create", methods=["GET", "POST"])
@login_required
@role_required("MANAGER")
def create_purchase_order():
    form = CreatePurchaseOrderForm()
    load_supplier_choices(form)
    load_store_choices(form)

    if form.validate_on_submit():
        purchase_order = PurchaseOrder(
            purchase_order_code=generate_purchase_order_code(),
            supplier_id=form.supplier_id.data,
            store_id=form.store_id.data,
            created_by=current_user.employee.employee_id if current_user.employee else None,
            status="draft",
            total_amount=0,
            note=form.note.data.strip() if form.note.data else None
        )

        db.session.add(purchase_order)
        db.session.commit()

        flash("Tạo phiếu nhập thành công. Hãy thêm nguyên liệu vào phiếu.", "success")
        return redirect(url_for("inventory.purchase_order_detail", purchase_order_id=purchase_order.purchase_order_id))

    return render_template("inventory/purchase_order_form.html", form=form, title="Tạo phiếu nhập")


@inventory_bp.route("/purchase-orders/<int:purchase_order_id>")
@login_required
@role_required("ADMIN", "MANAGER")
def purchase_order_detail(purchase_order_id):
    purchase_order = PurchaseOrder.query.get_or_404(purchase_order_id)

    if is_manager():
        if not manager_can_access_purchase_order(purchase_order):
            flash("Bạn không có quyền xem phiếu nhập này.", "danger")
            return redirect(url_for("inventory.purchase_orders_list"))

    add_form = AddPurchaseOrderItemForm()
    load_ingredient_choices(add_form)

    submit_form = SubmitApprovalForm()
    approve_form = ApprovePurchaseOrderForm()
    reject_form = RejectPurchaseOrderForm()
    confirm_form = ConfirmReceiveForm()
    delete_form = DeletePurchaseOrderForm()

    return render_template(
        "inventory/purchase_order_detail.html",
        purchase_order=purchase_order,
        add_form=add_form,
        submit_form=submit_form,
        approve_form=approve_form,
        reject_form=reject_form,
        confirm_form=confirm_form,
        delete_form=delete_form
    )


@inventory_bp.route("/purchase-orders/<int:purchase_order_id>/add-item", methods=["POST"])
@login_required
@role_required("MANAGER")
def add_purchase_order_item(purchase_order_id):
    purchase_order = PurchaseOrder.query.get_or_404(purchase_order_id)

    if purchase_order.status != "draft":
        flash("Chỉ có thể thêm nguyên liệu vào phiếu nhập nháp.", "danger")
        return redirect(url_for("inventory.purchase_order_detail", purchase_order_id=purchase_order.purchase_order_id))

    if current_user.role and current_user.role.role_name == "MANAGER":
        if current_user.employee and purchase_order.store_id != current_user.employee.store_id:
            flash("Bạn không có quyền thao tác phiếu nhập này.", "danger")
            return redirect(url_for("inventory.purchase_orders_list"))

    form = AddPurchaseOrderItemForm()
    load_ingredient_choices(form)

    if form.validate_on_submit():
        ingredient = Ingredient.query.get_or_404(form.ingredient_id.data)

        quantity = Decimal(str(form.quantity.data))
        unit_price = Decimal(str(form.unit_price.data))
        line_total = quantity * unit_price

        item = PurchaseOrderItem(
            purchase_order_id=purchase_order.purchase_order_id,
            ingredient_id=ingredient.ingredient_id,
            quantity=quantity,
            unit_price=unit_price,
            line_total=line_total,
            note=form.note.data.strip() if form.note.data else None
        )

        db.session.add(item)
        db.session.flush()

        recalculate_purchase_order_total(purchase_order)
        db.session.commit()

        flash("Thêm nguyên liệu vào phiếu nhập thành công.", "success")
    else:
        flash("Dữ liệu nguyên liệu không hợp lệ.", "danger")

    return redirect(url_for("inventory.purchase_order_detail", purchase_order_id=purchase_order.purchase_order_id))


@inventory_bp.route("/purchase-orders/<int:purchase_order_id>/items/<int:item_id>/delete", methods=["POST"])
@login_required
@role_required("MANAGER")
def delete_purchase_order_item(purchase_order_id, item_id):
    purchase_order = PurchaseOrder.query.get_or_404(purchase_order_id)
    item = PurchaseOrderItem.query.get_or_404(item_id)

    if purchase_order.status != "draft":
        flash("Không thể xóa dòng nguyên liệu của phiếu đã hoàn tất.", "danger")
        return redirect(url_for("inventory.purchase_order_detail", purchase_order_id=purchase_order.purchase_order_id))

    if item.purchase_order_id != purchase_order.purchase_order_id:
        flash("Dòng nguyên liệu không thuộc phiếu nhập này.", "danger")
        return redirect(url_for("inventory.purchase_order_detail", purchase_order_id=purchase_order.purchase_order_id))

    db.session.delete(item)
    db.session.flush()

    recalculate_purchase_order_total(purchase_order)
    db.session.commit()

    flash("Xóa dòng nguyên liệu thành công.", "success")
    return redirect(url_for("inventory.purchase_order_detail", purchase_order_id=purchase_order.purchase_order_id))

@inventory_bp.route("/purchase-orders/<int:purchase_order_id>/confirm", methods=["POST"])
@login_required
@role_required("MANAGER")
def confirm_purchase_order(purchase_order_id):
    purchase_order = PurchaseOrder.query.get_or_404(purchase_order_id)
    form = ConfirmReceiveForm()

    if not form.validate_on_submit():
        flash("Yêu cầu xác nhận không hợp lệ.", "danger")
        return redirect(url_for("inventory.purchase_order_detail", purchase_order_id=purchase_order.purchase_order_id))

    if not manager_can_access_purchase_order(purchase_order):
        flash("Bạn không có quyền xác nhận phiếu nhập này.", "danger")
        return redirect(url_for("inventory.purchase_orders_list"))

    if purchase_order.status != "approved":
        flash("Chỉ phiếu đã được admin duyệt mới được xác nhận nhập kho.", "danger")
        return redirect(url_for("inventory.purchase_order_detail", purchase_order_id=purchase_order.purchase_order_id))

    if not purchase_order.items:
        flash("Phiếu nhập chưa có nguyên liệu nào.", "danger")
        return redirect(url_for("inventory.purchase_order_detail", purchase_order_id=purchase_order.purchase_order_id))

    confirmed_time = datetime.now()
    operator_employee_id = current_user.employee.employee_id if current_user.employee else purchase_order.created_by

    for item in purchase_order.items:
        inventory_record = StoreInventory.query.filter_by(
            store_id=purchase_order.store_id,
            ingredient_id=item.ingredient_id
        ).first()

        if not inventory_record:
            inventory_record = StoreInventory(
                store_id=purchase_order.store_id,
                ingredient_id=item.ingredient_id,
                quantity_on_hand=0
            )
            db.session.add(inventory_record)
            db.session.flush()

        inventory_record.quantity_on_hand = Decimal(str(inventory_record.quantity_on_hand or 0)) + Decimal(str(item.quantity))

        transaction = InventoryTransaction(
            store_id=purchase_order.store_id,
            ingredient_id=item.ingredient_id,
            transaction_type="IN",
            quantity=item.quantity,
            reference_type="PURCHASE_ORDER",
            reference_id=purchase_order.purchase_order_id,
            created_by=operator_employee_id,
            note=f"Nhập kho từ phiếu {purchase_order.purchase_order_code} - xác nhận ngày {confirmed_time.strftime('%Y-%m-%d %H:%M:%S')}"
        )
        db.session.add(transaction)

    recalculate_purchase_order_total(purchase_order)
    purchase_order.status = "completed"
    purchase_order.confirmed_at = confirmed_time
    purchase_order.confirmed_by = current_user.username

    db.session.commit()

    flash("Xác nhận nhập kho thành công.", "success")
    return redirect(url_for("inventory.purchase_orders_list"))

# =========================
# INVENTORY VIEWS
# =========================

@inventory_bp.route("/stock")
@login_required
@role_required("ADMIN", "MANAGER")
def inventory_list():
    query = StoreInventory.query.order_by(StoreInventory.inventory_id.desc())

    if current_user.role and current_user.role.role_name == "MANAGER":
        if current_user.employee:
            query = query.filter_by(store_id=current_user.employee.store_id)

    inventory_records = query.all()
    consume_form = ConsumeInventoryForm()

    return render_template(
        "inventory/inventory_list.html",
        inventory_records=inventory_records,
        consume_form=consume_form
    )


@inventory_bp.route("/transactions")
@login_required
@role_required("ADMIN", "MANAGER")
def transactions_list():
    query = InventoryTransaction.query.order_by(InventoryTransaction.transaction_id.desc())

    if current_user.role and current_user.role.role_name == "MANAGER":
        if current_user.employee:
            query = query.filter_by(store_id=current_user.employee.store_id)

    start_date = request.args.get("start_date", "").strip()
    end_date = request.args.get("end_date", "").strip()

    if start_date:
        try:
            start_dt = datetime.strptime(start_date, "%Y-%m-%d")
            query = query.filter(InventoryTransaction.created_at >= start_dt)
        except ValueError:
            flash("Start date không hợp lệ.", "danger")

    if end_date:
        try:
            end_dt = datetime.strptime(end_date, "%Y-%m-%d") + timedelta(days=1)
            query = query.filter(InventoryTransaction.created_at < end_dt)
        except ValueError:
            flash("End date không hợp lệ.", "danger")

    transactions = query.all()

    return render_template(
        "inventory/transactions_list.html",
        transactions=transactions,
        start_date=start_date,
        end_date=end_date
    )

@inventory_bp.route("/purchase-orders/<int:purchase_order_id>/submit", methods=["POST"])
@login_required
@role_required("MANAGER")
def submit_purchase_order(purchase_order_id):
    purchase_order = PurchaseOrder.query.get_or_404(purchase_order_id)
    form = SubmitApprovalForm()

    if not form.validate_on_submit():
        flash("Yêu cầu gửi duyệt không hợp lệ.", "danger")
        return redirect(url_for("inventory.purchase_order_detail", purchase_order_id=purchase_order.purchase_order_id))

    if not manager_can_access_purchase_order(purchase_order):
        flash("Bạn không có quyền gửi duyệt phiếu nhập này.", "danger")
        return redirect(url_for("inventory.purchase_orders_list"))

    if purchase_order.status != "draft":
        flash("Chỉ phiếu nháp mới được gửi duyệt.", "danger")
        return redirect(url_for("inventory.purchase_order_detail", purchase_order_id=purchase_order.purchase_order_id))

    if not purchase_order.items:
        flash("Phiếu nhập chưa có nguyên liệu nào.", "danger")
        return redirect(url_for("inventory.purchase_order_detail", purchase_order_id=purchase_order.purchase_order_id))

    recalculate_purchase_order_total(purchase_order)
    purchase_order.status = "pending_approval"
    purchase_order.submitted_at = datetime.now()

    db.session.commit()

    flash("Đã gửi phiếu cho admin duyệt.", "success")
    return redirect(url_for("inventory.purchase_order_detail", purchase_order_id=purchase_order.purchase_order_id))

@inventory_bp.route("/purchase-orders/<int:purchase_order_id>/approve", methods=["POST"])
@login_required
@role_required("ADMIN")
def approve_purchase_order(purchase_order_id):
    purchase_order = PurchaseOrder.query.get_or_404(purchase_order_id)
    form = ApprovePurchaseOrderForm()

    if not form.validate_on_submit():
        flash("Yêu cầu duyệt không hợp lệ.", "danger")
        return redirect(url_for("inventory.purchase_order_detail", purchase_order_id=purchase_order.purchase_order_id))

    if purchase_order.status != "pending_approval":
        flash("Chỉ phiếu đang chờ duyệt mới được duyệt.", "danger")
        return redirect(url_for("inventory.purchase_order_detail", purchase_order_id=purchase_order.purchase_order_id))

    purchase_order.status = "approved"
    purchase_order.approved_at = datetime.now()
    purchase_order.approved_by = current_user.username

    purchase_order.rejected_at = None
    purchase_order.rejected_by = None
    purchase_order.rejection_reason = None

    db.session.commit()

    flash("Admin đã duyệt phiếu nhập. Manager có thể xác nhận nhập kho.", "success")
    return redirect(url_for("inventory.purchase_order_detail", purchase_order_id=purchase_order.purchase_order_id))

@inventory_bp.route("/purchase-orders/<int:purchase_order_id>/reject", methods=["POST"])
@login_required
@role_required("ADMIN")
def reject_purchase_order(purchase_order_id):
    purchase_order = PurchaseOrder.query.get_or_404(purchase_order_id)
    form = RejectPurchaseOrderForm()

    if not form.validate_on_submit():
        flash("Bạn phải nhập lý do từ chối.", "danger")
        return redirect(url_for("inventory.purchase_order_detail", purchase_order_id=purchase_order.purchase_order_id))

    if purchase_order.status != "pending_approval":
        flash("Chỉ phiếu đang chờ duyệt mới được từ chối.", "danger")
        return redirect(url_for("inventory.purchase_order_detail", purchase_order_id=purchase_order.purchase_order_id))

    purchase_order.status = "rejected"
    purchase_order.rejected_at = datetime.now()
    purchase_order.rejected_by = current_user.username
    purchase_order.rejection_reason = form.rejection_reason.data.strip()

    db.session.commit()

    flash("Đã từ chối phiếu nhập.", "warning")
    return redirect(url_for("inventory.purchase_order_detail", purchase_order_id=purchase_order.purchase_order_id))

@inventory_bp.route("/purchase-orders/<int:purchase_order_id>/delete", methods=["POST"])
@login_required
@role_required("MANAGER")
def delete_purchase_order(purchase_order_id):
    purchase_order = PurchaseOrder.query.get_or_404(purchase_order_id)
    form = DeletePurchaseOrderForm()

    if not form.validate_on_submit():
        flash("Yêu cầu xóa không hợp lệ.", "danger")
        return redirect(url_for("inventory.purchase_order_detail", purchase_order_id=purchase_order.purchase_order_id))

    if not manager_can_access_purchase_order(purchase_order):
        flash("Bạn không có quyền xóa phiếu này.", "danger")
        return redirect(url_for("inventory.purchase_orders_list"))

    if purchase_order.status != "draft":
        flash("Chỉ phiếu nhập ở trạng thái nháp mới được xóa.", "danger")
        return redirect(url_for("inventory.purchase_order_detail", purchase_order_id=purchase_order.purchase_order_id))

    db.session.delete(purchase_order)
    db.session.commit()

    flash("Xóa phiếu nhập thành công.", "success")
    return redirect(url_for("inventory.purchase_orders_list"))


@inventory_bp.route("/stock/<int:inventory_id>/consume", methods=["POST"])
@login_required
@role_required("MANAGER")
def consume_inventory(inventory_id):
    inventory_record = StoreInventory.query.get_or_404(inventory_id)
    form = ConsumeInventoryForm()

    if not form.validate_on_submit():
        flash("Dữ liệu xuất kho không hợp lệ.", "danger")
        return redirect(url_for("inventory.inventory_list"))

    if not current_user.employee or inventory_record.store_id != current_user.employee.store_id:
        flash("Bạn không có quyền thao tác tồn kho của cửa hàng khác.", "danger")
        return redirect(url_for("inventory.inventory_list"))

    used_quantity = Decimal(str(form.quantity.data))
    current_quantity = Decimal(str(inventory_record.quantity_on_hand or 0))

    if used_quantity > current_quantity:
        flash("Số lượng sử dụng vượt quá tồn kho hiện tại.", "danger")
        return redirect(url_for("inventory.inventory_list"))

    inventory_record.quantity_on_hand = current_quantity - used_quantity

    transaction = InventoryTransaction(
        store_id=inventory_record.store_id,
        ingredient_id=inventory_record.ingredient_id,
        transaction_type="OUT",
        quantity=used_quantity,
        reference_type="USAGE",
        reference_id=inventory_record.inventory_id,
        created_by=current_user.employee.employee_id if current_user.employee else None,
        note=form.note.data.strip() if form.note.data else "Xuất kho do sử dụng nguyên liệu"
    )
    db.session.add(transaction)
    db.session.commit()

    flash("Đã ghi nhận sử dụng nguyên liệu và trừ kho thành công.", "success")
    return redirect(url_for("inventory.inventory_list"))