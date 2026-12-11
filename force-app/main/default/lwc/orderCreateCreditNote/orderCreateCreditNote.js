import { api, LightningElement, wire } from "lwc";
import { getRecord, getFieldValue } from "lightning/uiRecordApi";
import ORDER_NUMBER from "@salesforce/schema/Order.OrderNumber";
import ACCOUNT_NAME from "@salesforce/schema/Order.Account.Name";
import { CloseActionScreenEvent } from "lightning/actions";
import { ShowToastEvent } from "lightning/platformShowToastEvent";
import { NavigationMixin } from "lightning/navigation";
import { RefreshEvent } from "lightning/refresh";
import getOrderItems from "@salesforce/apex/OrderCreditNoteController.getOrderItems";
import saveDraft from "@salesforce/apex/OrderCreditNoteController.saveDraft";

export default class OrderCreateCreditNote extends NavigationMixin(
  LightningElement
) {
  _recordId;
  rows = [];
  isLoading = false;
  errorMessage = "";
  orderNumber;
  accountName;

  @wire(getRecord, {
    recordId: "$_recordId",
    fields: [ORDER_NUMBER],
    optionalFields: [ACCOUNT_NAME]
  })
  wiredOrder({ data }) {
    if (data) {
      this.orderNumber = getFieldValue(data, ORDER_NUMBER);
      this.accountName = getFieldValue(data, ACCOUNT_NAME);
    }
  }

  @api
  get recordId() {
    return this._recordId;
  }
  set recordId(value) {
    if (value && value !== this._recordId) {
      this._recordId = value;
      this.loadOrderItems();
    }
  }

  async loadOrderItems() {
    this.isLoading = true;
    this.errorMessage = "";
    try {
      const rows = await getOrderItems({ orderId: this.recordId });
      this.rows = rows.map((row, index) => ({
        ...row,
        lineLabel: `Riga ${String(index + 1).padStart(2, "0")}`,
        selected: false,
        disabled:
          Boolean(row.disabledReason) ||
          !(row.ticketCount > 0) ||
          row.unitPrice == null ||
          row.unitPrice < 0 ||
          row.quantity == null ||
          row.quantity <= 0 ||
          row.totalPrice == null ||
          row.totalPrice < 0,
        disabledReason:
          row.disabledReason ||
          (row.unitPrice == null ||
          row.unitPrice < 0 ||
          row.quantity == null ||
          row.quantity <= 0 ||
          row.totalPrice == null ||
          row.totalPrice < 0
            ? "Quantità o importi della riga ordine non validi"
            : !(row.ticketCount > 0)
              ? "Nessun biglietto collegato alla riga ordine"
              : "")
      }));
    } catch (error) {
      this.errorMessage = this.message(error);
    } finally {
      this.isLoading = false;
    }
  }

  get hasRows() {
    return this.rows.length > 0;
  }
  get itemRows() {
    return this.rows.map((row) => ({
      ...row,
      cardClass: `item-card${row.selected ? " is-selected" : ""}${row.disabled ? " is-disabled" : ""}`,
      selectionDisabled: this.isLoading || row.disabled,
      ticketLabel: row.ticketCount
        ? `${row.ticketCount} biglietti collegati`
        : "Nessun biglietto collegato"
    }));
  }
  get availableCount() {
    return this.rows.filter((row) => !row.disabled).length;
  }
  get selectedRows() {
    return this.rows.filter((row) => row.selected);
  }
  get selectedCount() {
    return this.selectedRows.length;
  }
  get total() {
    return (
      this.selectedRows.reduce(
        (sum, row) => sum + Math.round(Number(row.totalPrice || 0) * 100),
        0
      ) / 100
    );
  }
  get selectedTicketCount() {
    return this.selectedRows.reduce(
      (count, row) => count + Number(row.ticketCount || 0),
      0
    );
  }

  get saveDisabled() {
    return this.isLoading || this.selectedCount === 0;
  }

  handleSelection(event) {
    const id = event.target.dataset.id;
    this.rows = this.rows.map((row) => {
      return row.id === id && !row.disabled
        ? { ...row, selected: event.target.checked }
        : row;
    });
    this.errorMessage = "";
  }

  close() {
    if (!this.isLoading) {
      this.dispatchEvent(new CloseActionScreenEvent());
    }
  }

  async save() {
    if (this.isLoading) {
      return;
    }
    if (this.selectedCount === 0 || this.selectedCount > 200) {
      this.errorMessage = "Seleziona da 1 a 200 righe ordine.";
      return;
    }
    if (!this.validInputs()) {
      return;
    }
    this.isLoading = true;
    this.errorMessage = "";
    try {
      const id = await saveDraft({
        orderId: this.recordId,
        linesJson: JSON.stringify(
          this.selectedRows.map((row) => ({
            orderItemId: row.id,
            quantity: Number(row.quantity),
            unitPrice: Number(row.unitPrice),
            totalPrice: Number(row.totalPrice)
          }))
        )
      });
      this.dispatchEvent(
        new ShowToastEvent({
          title: "Bozza creata",
          message:
            "Nota di credito salvata in Bozza per le righe ordine selezionate. Nessun biglietto è stato annullato.",
          variant: "success"
        })
      );
      this.dispatchEvent(new RefreshEvent());
      this.dispatchEvent(new CloseActionScreenEvent());
      this[NavigationMixin.Navigate]({
        type: "standard__recordPage",
        attributes: {
          recordId: id,
          objectApiName: "Nota_Credito__c",
          actionName: "view"
        }
      });
    } catch (error) {
      this.errorMessage = this.message(error);
    } finally {
      this.isLoading = false;
    }
  }

  validInputs() {
    return [...this.template.querySelectorAll("lightning-input")].reduce(
      (valid, input) => input.reportValidity() && valid,
      true
    );
  }

  message(error) {
    return (
      error?.body?.message ||
      error?.message ||
      "Operazione non riuscita. Riprova."
    );
  }
}
