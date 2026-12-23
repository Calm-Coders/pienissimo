import { api, LightningElement } from "lwc";
import { CloseActionScreenEvent } from "lightning/actions";
import { ShowToastEvent } from "lightning/platformShowToastEvent";
import { RefreshEvent } from "lightning/refresh";
import { notifyRecordUpdateAvailable } from "lightning/uiRecordApi";
import getSummary from "@salesforce/apex/CreditNoteConfirmationController.getSummary";
import confirmNote from "@salesforce/apex/CreditNoteConfirmationController.confirmNote";

export default class CreditNoteConfirm extends LightningElement {
  _recordId;
  summary;
  isLoading = false;
  errorMessage = "";
  acknowledged = false;

  @api
  get recordId() {
    return this._recordId;
  }
  set recordId(value) {
    if (value && value !== this._recordId) {
      this._recordId = value;
      this.loadSummary();
    }
  }

  async loadSummary() {
    this.isLoading = true;
    this.acknowledged = false;
    this.errorMessage = "";
    try {
      this.summary = await getSummary({ noteId: this.recordId });
    } catch (error) {
      this.summary = undefined;
      this.errorMessage = this.message(error);
    } finally {
      this.isLoading = false;
    }
  }

  get problems() {
    return (this.summary?.problems || []).map((message, index) => ({
      id: String(index),
      message
    }));
  }
  get hasProblems() {
    return this.problems.length > 0;
  }
  get confirmDisabled() {
    return this.isLoading || !this.summary?.canConfirm || !this.acknowledged;
  }
  get acknowledgementDisabled() {
    return this.isLoading || !this.summary?.canConfirm;
  }

  handleAcknowledgement(event) {
    this.acknowledged = event.target.checked;
  }
  close() {
    if (!this.isLoading) {
      this.dispatchEvent(new CloseActionScreenEvent());
    }
  }

  async confirm() {
    if (this.confirmDisabled) {
      return;
    }
    this.isLoading = true;
    this.errorMessage = "";
    try {
      await confirmNote({ noteId: this.recordId });
    } catch (error) {
      this.isLoading = false;
      this.errorMessage = this.message(error);
      this.acknowledged = false;
      return;
    }
    notifyRecordUpdateAvailable([{ recordId: this.recordId }]).catch(() => {});
    this.dispatchEvent(new RefreshEvent());
    this.dispatchEvent(
      new ShowToastEvent({
        title: "Nota di credito confermata",
        message:
          "Le righe ordine selezionate sono state stornate e gli eventuali biglietti collegati sono stati annullati.",
        variant: "success"
      })
    );
    this.dispatchEvent(new CloseActionScreenEvent());
  }

  message(error) {
    return (
      error?.body?.message ||
      error?.message ||
      "Operazione non riuscita. Riprova."
    );
  }
}
