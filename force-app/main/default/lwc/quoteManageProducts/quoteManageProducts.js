import { api, LightningElement, wire } from "lwc";
import { MessageContext, publish } from "lightning/messageService";
import QUOTE_PRODUCTS_CHANGED from "@salesforce/messageChannel/QuoteProductsChanged__c";
import { CloseActionScreenEvent } from "lightning/actions";
import { NavigationMixin } from "lightning/navigation";
import { ShowToastEvent } from "lightning/platformShowToastEvent";
import { RefreshEvent } from "lightning/refresh";
import { notifyRecordUpdateAvailable } from "lightning/uiRecordApi";
import { loadStyle } from "lightning/platformResourceLoader";
import quoteManageProductsModal from "@salesforce/resourceUrl/QuoteManageProductsModal";
import getContext from "@salesforce/apex/QuoteManageProductsController.getContext";
import saveProducts from "@salesforce/apex/QuoteManageProductsController.saveProducts";
import searchProducts from "@salesforce/apex/QuoteManageProductsController.searchProducts";
import updateItemLine from "@salesforce/apex/QuoteManageProductsController.updateItemLine";
import deleteLine from "@salesforce/apex/QuoteLineItemsController.deleteLine";
import deleteBundle from "@salesforce/apex/QuoteLineItemsController.deleteBundle";
import LightningConfirm from "lightning/confirm";

const BUNDLE_TYPE = "Bundle";
const ITEM_TYPE = "Item";
const PLUS_OPPORTUNITY_RECORD_TYPE = "Plus_Attivazione_Rinnovo";
const STANDARD_OPPORTUNITY_RECORD_TYPE = "Vendita_Standard";

export default class QuoteManageProducts extends NavigationMixin(
  LightningElement
) {
  _recordId;
  modalStylesRequested = false;

  renderedCallback() {
    if (this.modalStylesRequested) return;
    this.modalStylesRequested = true;
    loadStyle(this, quoteManageProductsModal).catch((error) => {
      this.showError(error);
    });
  }

  @wire(MessageContext)
  messageContext;
  searchRequestId = 0;
  saveInProgress = false;

  isLoading = false;
  isSearching = false;
  isPickerOpen = false;
  hasLoaded = false;
  quoteName = "";
  quoteStatus = "";
  isEditable = false;
  hasItemLines = false;
  opportunityRecordTypeDeveloperName = "";
  hasPlusLine = false;
  existingBundleLine;
  existingProducts = [];
  existingTranches = [];
  productOptions = [];
  selectedProducts = [];
  selectedRowSequence = 0;
  selectedTrancheDates = {};
  selectedTrancheDiscounts = {};
  selectedTranchePrices = {};
  searchTerm = "";
  editingItem;

  get contentClass() {
    return this.isPlusOpportunity ? "content plus-content" : "content";
  }

  get selectedProductsWithAmounts() {
    return this.selectedProducts.map((product) => {
      const netAmount = this.calculateNetAmount(
        product.quantity,
        product.newPrice
      );
      return {
        ...product,
        netAmount,
        netAmountLabel: netAmount == null ? "" : this.formatAmount(netAmount)
      };
    });
  }

  get editingNetAmount() {
    return this.calculateNetAmount(
      this.editingItem?.quantity,
      this.editingItem?.newPrice
    );
  }

  get editingNetAmountLabel() {
    const amount = this.editingNetAmount;
    return amount == null ? "" : this.formatAmount(amount);
  }

  calculateNetAmount(quantity, price) {
    if (quantity == null || quantity === "" || price == null || price === "") {
      return null;
    }
    const amount = Number(quantity) * Number(price);
    return Number.isFinite(amount) ? this.roundToTwoDecimals(amount) : null;
  }

  get showItemEditor() {
    return !!this.editingItem;
  }

  get itemEditorDisabled() {
    return this.isLoading || this.saveInProgress;
  }

  get existingEditDisabled() {
    return this.itemEditorDisabled || this.hasSelectedProducts;
  }

  get existingDeleteDisabled() {
    return this.existingEditDisabled || this.showItemEditor;
  }

  get canDeleteExistingBundle() {
    return (
      this.hasExistingBundle &&
      this.isEditable &&
      ["Bozza", "In Trattativa"].includes(this.quoteStatus)
    );
  }

  async handleDeleteExistingBundle() {
    if (!this.canDeleteExistingBundle || this.existingDeleteDisabled) return;
    await this.deleteSavedProduct(this.existingBundleLine, true);
  }

  async handleDeleteExistingProduct(event) {
    if (this.existingDeleteDisabled) return;
    const product = this.existingProducts.find(
      (row) => row.quoteLineItemId === event.currentTarget.dataset.id
    );
    if (!product?.canEditItem) return;
    await this.deleteSavedProduct(product, false);
  }

  async deleteSavedProduct(product, isBundle) {
    this.saveInProgress = true;
    try {
      const confirmed = await LightningConfirm.open({
        label: isBundle ? "Elimina bundle" : "Elimina prodotto",
        message: isBundle
          ? `Eliminare il bundle ${product.productName} e tutti i suoi componenti dal preventivo?`
          : this.isPlusOpportunity
            ? "Eliminare il prodotto Plus? Saranno eliminate tutte le righe del preventivo e le relative tranche rimaste senza prodotti."
            : `Eliminare ${product.productName} dal preventivo?`,
        variant: "header"
      });
      if (!confirmed) return;

      if (isBundle) {
        await deleteBundle({
          quoteId: this.recordId,
          bundleName: product.productName
        });
      } else {
        await deleteLine({
          quoteId: this.recordId,
          lineId: product.quoteLineItemId
        });
      }
      await notifyRecordUpdateAvailable([{ recordId: this.recordId }]);
      publish(this.messageContext, QUOTE_PRODUCTS_CHANGED, {
        quoteId: this.recordId
      });
      this.dispatchEvent(new RefreshEvent());
      await this.loadContext();
      this.dispatchEvent(
        new ShowToastEvent({
          title: isBundle ? "Bundle eliminato" : "Prodotto eliminato",
          message: isBundle
            ? "Il bundle e i suoi componenti sono stati eliminati dal preventivo."
            : "Il prodotto e stato eliminato dal preventivo.",
          variant: "success"
        })
      );
    } catch (error) {
      this.showError(error);
    } finally {
      this.saveInProgress = false;
    }
  }

  get editQuantityDisabled() {
    return this.itemEditorDisabled || this.editingItem?.isPlus;
  }

  handleEditItem(event) {
    if (this.itemEditorDisabled || this.hasSelectedProducts) return;
    const product = this.existingProducts.find(
      (row) => row.quoteLineItemId === event.currentTarget.dataset.id
    );
    if (!product?.canEditItem) return;
    this.editingItem = {
      ...product,
      newPrice: Number(product.unitPrice),
      discountPercent: Number(product.discountPercent) || 0
    };
  }

  handleCancelItemEdit() {
    if (!this.saveInProgress) this.editingItem = undefined;
  }

  handleExistingItemChange(event) {
    const field = event.target.dataset.field;
    if (field === "trancheDueDate") {
      this.editingItem = {
        ...this.editingItem,
        trancheDueDate: event.target.value
      };
      return;
    }
    const value = this.parseNumber(event.target.value);
    const draft = { ...this.editingItem, [field]: value };
    const listPrice = Number(draft.listPrice) || 0;
    if (field === "discountPercent") {
      draft.newPrice =
        value == null
          ? null
          : this.roundToTwoDecimals(listPrice * (1 - value / 100));
    } else if (field === "newPrice") {
      draft.discountPercent =
        value == null
          ? null
          : listPrice > 0
            ? this.roundToTwoDecimals((1 - value / listPrice) * 100)
            : 0;
    }
    this.editingItem = draft;
  }

  async handleSaveItemEdit() {
    if (!this.editingItem || this.itemEditorDisabled) return;
    const inputs = [
      ...this.template.querySelectorAll(".item-editor lightning-input")
    ];
    if (
      !inputs
        .filter((input) => !input.disabled)
        .every((input) => input.reportValidity())
    )
      return;
    this.saveInProgress = true;
    try {
      await updateItemLine({
        quoteId: this.recordId,
        lineId: this.editingItem.quoteLineItemId,
        quantity: this.editingItem.quantity,
        discountPercent: this.editingItem.discountPercent,
        newPrice: this.editingItem.newPrice,
        ...(this.editingItem.isPlus
          ? { dueDate: this.editingItem.trancheDueDate }
          : {})
      });
      const changedIds = [
        this.recordId,
        this.editingItem.quoteLineItemId,
        this.editingItem.trancheId
      ];
      this.editingItem = undefined;
      await notifyRecordUpdateAvailable(
        changedIds.filter(Boolean).map((recordId) => ({ recordId }))
      );
      publish(this.messageContext, QUOTE_PRODUCTS_CHANGED, {
        quoteId: this.recordId
      });
      this.dispatchEvent(new RefreshEvent());
      await this.loadContext();
      this.dispatchEvent(
        new ShowToastEvent({
          title: "Prodotto aggiornato",
          message: "La riga del preventivo e stata aggiornata.",
          variant: "success"
        })
      );
    } catch (error) {
      this.showError(error);
    } finally {
      this.saveInProgress = false;
    }
  }

  @api
  get recordId() {
    return this._recordId;
  }

  set recordId(value) {
    this._recordId = value;
    if (value) {
      this.loadContext();
    }
  }

  get showInitialLoader() {
    return !this.hasLoaded && this.isLoading;
  }

  get hasExistingBundle() {
    return !!this.existingBundleLine;
  }

  get hasProductOptions() {
    return this.productOptions.length > 0;
  }

  get hasSelectedProducts() {
    return this.selectedProducts.length > 0;
  }

  get selectedProductCountLabel() {
    return this.selectedProducts.length === 1
      ? "1 prodotto selezionato"
      : `${this.selectedProducts.length} prodotti selezionati`;
  }

  get hasSelectedItemPricing() {
    return this.selectedProducts.some((product) => product.hasItemPricing);
  }

  get selectedTableClass() {
    return this.hasSelectedItemPricing
      ? "selected-table item-selection-table"
      : "selected-table";
  }

  get hasExistingProducts() {
    return this.existingProducts.length > 0;
  }

  get hasExistingTranches() {
    return this.existingTranches.length > 0;
  }

  get showExistingTrancheSummary() {
    return this.hasExistingTranches && !this.hasSelectedProducts;
  }

  get selectedPlusProduct() {
    return this.isPlusOpportunity && this.hasSelectedProducts
      ? this.selectedProducts[0]
      : null;
  }

  get selectedTrancheCount() {
    const count = Number(this.selectedPlusProduct?.trancheCount);
    return Number.isInteger(count) && count > 0 && count <= 20 ? count : 0;
  }

  get selectedTrancheCountLabel() {
    return this.selectedTrancheCount ? String(this.selectedTrancheCount) : "-";
  }

  get showSelectedTranchePreview() {
    return !!this.selectedPlusProduct;
  }

  get hasValidSelectedTrancheCount() {
    return this.selectedTrancheCount > 0;
  }

  get selectedTranchePreviewRows() {
    const product = this.selectedPlusProduct;
    if (!product || !this.selectedTrancheCount) {
      return [];
    }

    return Array.from({ length: this.selectedTrancheCount }, (_, index) => {
      const sequence = index + 1;
      const listPrice = Number(product.unitPrice) || 0;
      const discountPercent = Object.prototype.hasOwnProperty.call(
        this.selectedTrancheDiscounts,
        index
      )
        ? this.selectedTrancheDiscounts[index]
        : 0;
      const newPrice = Object.prototype.hasOwnProperty.call(
        this.selectedTranchePrices,
        index
      )
        ? this.selectedTranchePrices[index]
        : listPrice;
      const netAmount = this.calculateNetAmount(product.quantity, newPrice);
      return {
        key: `selected-tranche-${sequence}`,
        label: `Tranche ${sequence}`,
        index,
        productName: product.productName,
        listPriceLabel: this.formatAmount(listPrice),
        discountPercent,
        newPrice,
        netAmount,
        netAmountLabel: netAmount == null ? "" : this.formatAmount(netAmount),
        dueDate: this.selectedTrancheDates[index] || ""
      };
    });
  }

  get hasValidSelectedTrancheDates() {
    if (!this.showSelectedTranchePreview || !this.selectedTrancheCount) {
      return true;
    }

    const dueDates = this.selectedTranchePreviewRows.map(
      (tranche) => tranche.dueDate
    );
    return (
      dueDates.every(
        (dueDate) => dueDate && dueDate >= this.minimumTrancheDate
      ) && new Set(dueDates).size === dueDates.length
    );
  }

  get minimumTrancheDate() {
    const today = new Date();
    const year = today.getFullYear();
    const month = String(today.getMonth() + 1).padStart(2, "0");
    const day = String(today.getDate()).padStart(2, "0");
    return `${year}-${month}-${day}`;
  }

  get hasPastSelectedTrancheDate() {
    return this.selectedTranchePreviewRows.some(
      (tranche) => tranche.dueDate && tranche.dueDate < this.minimumTrancheDate
    );
  }

  get hasDuplicateSelectedTrancheDates() {
    const dueDates = this.selectedTranchePreviewRows
      .map((tranche) => tranche.dueDate)
      .filter((dueDate) => dueDate);
    return new Set(dueDates).size !== dueDates.length;
  }

  get hasValidSelectedTranchePricing() {
    if (!this.showSelectedTranchePreview || !this.selectedTrancheCount) {
      return true;
    }

    return this.selectedTranchePreviewRows.every(
      (tranche) =>
        tranche.discountPercent != null &&
        Number.isFinite(Number(tranche.discountPercent)) &&
        Number(tranche.discountPercent) <= 100 &&
        tranche.newPrice != null &&
        Number.isFinite(Number(tranche.newPrice)) &&
        Number(tranche.newPrice) >= 0
    );
  }

  get showExistingProducts() {
    return !this.isPickerOpen && this.hasExistingProducts;
  }

  get showNewSelection() {
    return !this.isPickerOpen && this.hasSelectedProducts;
  }

  get showPickerSelection() {
    return this.isPickerOpen && this.hasSelectedProducts;
  }

  get isFormDisabled() {
    return (
      !this.isEditable ||
      this.hasExistingBundle ||
      (this.isPlusOpportunity && this.hasPlusLine)
    );
  }

  get isSearchDisabled() {
    return this.isFormDisabled;
  }

  get isPrimaryDisabled() {
    return (
      this.isFormDisabled ||
      this.isLoading ||
      this.saveInProgress ||
      !this.hasSelectedProducts ||
      (this.showSelectedTranchePreview && !this.hasValidSelectedTrancheCount) ||
      !this.hasValidSelectedTrancheDates ||
      !this.hasValidSelectedTranchePricing ||
      this.selectedProducts.some(
        (product) =>
          !product.quantity ||
          Number(product.quantity) <= 0 ||
          (product.hasItemPricing &&
            (product.discountPercent == null ||
              !Number.isFinite(product.discountPercent) ||
              product.discountPercent > 100 ||
              product.newPrice == null ||
              !Number.isFinite(product.newPrice) ||
              product.newPrice < 0)) ||
          (product.requiresTranche && !product.trancheId)
      )
    );
  }

  get showTypeHelp() {
    return (
      !this.isPlusOpportunity && !this.hasExistingBundle && !this.hasItemLines
    );
  }

  get isPlusOpportunity() {
    return (
      this.opportunityRecordTypeDeveloperName === PLUS_OPPORTUNITY_RECORD_TYPE
    );
  }

  get isStandardOpportunity() {
    return (
      this.opportunityRecordTypeDeveloperName ===
      STANDARD_OPPORTUNITY_RECORD_TYPE
    );
  }

  get showPlusLineMessage() {
    return this.isPlusOpportunity && this.hasPlusLine;
  }

  get showItemLinesHelp() {
    return !this.isPlusOpportunity && this.hasItemLines;
  }

  get modeMessage() {
    if (this.isPlusOpportunity) {
      return "Questo preventivo puo contenere un solo prodotto Item Plus con tranche pianificate.";
    }
    if (this.hasItemLines) {
      return "Questo preventivo contiene prodotti Item. Puoi aggiungere solo altri prodotti Item.";
    }
    if (!this.hasExistingBundle) {
      return "Se selezioni un bundle, il preventivo non potra contenere prodotti Item.";
    }
    return "";
  }

  get hasModeMessage() {
    return !!this.modeMessage && !this.showPlusLineMessage;
  }

  get showNoResultsMessage() {
    return (
      this.hasLoaded &&
      !this.isSearching &&
      !this.hasProductOptions &&
      this.isPickerOpen &&
      !this.isFormDisabled
    );
  }

  get addProductsDisabled() {
    return (
      this.isFormDisabled ||
      this.isLoading ||
      this.saveInProgress ||
      this.showItemEditor
    );
  }

  get statusClass() {
    return this.isEditable ? "status-pill editable" : "status-pill locked";
  }

  async loadContext() {
    this.isLoading = true;
    try {
      const context = await getContext({ quoteId: this.recordId });
      this.quoteName = context.quoteName || "";
      this.quoteStatus = context.quoteStatus || "";
      this.isEditable = context.isEditable === true;
      this.hasItemLines = context.hasItemLines === true;
      this.opportunityRecordTypeDeveloperName =
        context.opportunityRecordTypeDeveloperName || "";
      this.hasPlusLine = context.hasPlusLine === true;
      this.existingBundleLine = context.existingBundleLine || null;
      this.existingProducts = this.decorateExistingProducts(
        context.existingLines || []
      );
      this.existingTranches = this.decorateExistingTranches(
        this.existingProducts
      );
    } catch (error) {
      this.showError(error);
    } finally {
      this.hasLoaded = true;
      this.isLoading = false;
    }
  }

  handleSearchChange(event) {
    this.searchTerm = event.target.value || "";
    this.runSearch();
  }

  handleOpenPicker() {
    if (this.addProductsDisabled) {
      return;
    }
    this.isPickerOpen = true;
    this.searchTerm = "";
    this.runSearch();
  }

  handleClosePicker() {
    this.isPickerOpen = false;
    this.closeProductList();
  }

  async runSearch() {
    const currentSearchTerm = this.searchTerm.trim();
    const currentRequestId = ++this.searchRequestId;

    if (this.isSearchDisabled) {
      this.productOptions = [];
      return;
    }

    this.isSearching = true;
    try {
      const results = await searchProducts({
        quoteId: this.recordId,
        searchTerm: currentSearchTerm
      });
      if (currentRequestId !== this.searchRequestId) {
        return;
      }
      this.productOptions = this.decorateOptions(
        this.excludeExistingProducts(results || [])
      );
    } catch (error) {
      this.showError(error);
    } finally {
      if (currentRequestId === this.searchRequestId) {
        this.isSearching = false;
      }
    }
  }

  handleSelectProduct(event) {
    const pricebookEntryId = event.currentTarget.dataset.id;
    const option = this.productOptions.find(
      (candidate) => candidate.pricebookEntryId === pricebookEntryId
    );
    if (!option) {
      return;
    }

    if (option.isSelected) {
      this.removeSelectedProduct(pricebookEntryId);
      this.productOptions = this.decorateOptions(this.productOptions);
      return;
    }

    if (option.isDisabled) {
      return;
    }

    if (this.isPlusOpportunity) {
      this.selectedProducts = [
        {
          ...option,
          rowKey: option.pricebookEntryId,
          isExisting: false,
          rowStatus: "Da aggiungere",
          quantity: 1,
          quantityDisabled: true,
          trancheId: "",
          requiresTranche: false,
          rowClass: "selected-row"
        }
      ];
      this.resetSelectedTrancheValues();
      this.isPickerOpen = false;
      this.closeProductList();
    } else if (option.productType === BUNDLE_TYPE) {
      this.selectedProducts = [
        {
          ...option,
          rowKey: option.pricebookEntryId,
          isExisting: false,
          rowStatus: "Da aggiungere",
          quantity: 1,
          quantityDisabled: true,
          trancheId: "",
          requiresTranche: false,
          rowClass: "selected-row"
        }
      ];
    } else {
      const requiresTranche =
        this.isStandardOpportunity && this.hasExistingTranches;
      const rowKey = this.canRepeatProduct(option)
        ? `${option.pricebookEntryId}-${++this.selectedRowSequence}`
        : option.pricebookEntryId;
      this.selectedProducts = [
        ...this.selectedProducts,
        {
          ...option,
          rowKey,
          isExisting: false,
          rowStatus: "Da aggiungere",
          quantity: 1,
          quantityDisabled: false,
          hasItemPricing: this.isStandardOpportunity,
          discountPercent: 0,
          newPrice: Number(option.unitPrice),
          trancheId: "",
          requiresTranche,
          rowClass: requiresTranche
            ? "selected-row selected-row-with-tranche"
            : "selected-row",
          trancheChoices: requiresTranche
            ? this.buildTrancheChoices(rowKey)
            : []
        }
      ];
    }

    this.productOptions = this.decorateOptions(this.productOptions);
  }

  handleQuantityChange(event) {
    const rowKey = event.target.dataset.rowKey || event.target.dataset.id;
    const quantity = event.target.value;
    this.selectedProducts = this.selectedProducts.map((product) => {
      if (product.rowKey === rowKey) {
        return { ...product, quantity };
      }
      return product;
    });
  }

  handleItemDiscountChange(event) {
    this.updateItemPricing(event, true);
  }

  handleItemPriceChange(event) {
    this.updateItemPricing(event, false);
  }

  updateItemPricing(event, isDiscountChange) {
    const rowKey = event.target.dataset.rowKey || event.target.dataset.id;
    const value = this.parseNumber(event.target.value);
    this.selectedProducts = this.selectedProducts.map((product) => {
      if (product.rowKey !== rowKey || !product.hasItemPricing) {
        return product;
      }
      const listPrice = Number(product.unitPrice) || 0;
      const discountPercent = isDiscountChange
        ? value
        : value == null
          ? null
          : listPrice > 0
            ? this.roundToTwoDecimals((1 - value / listPrice) * 100)
            : 0;
      const newPrice = isDiscountChange
        ? value == null
          ? null
          : this.roundToTwoDecimals(listPrice * (1 - value / 100))
        : value;
      return { ...product, discountPercent, newPrice };
    });
  }

  handleTrancheChoice(event) {
    const rowKey =
      event.currentTarget.dataset.rowKey ||
      event.currentTarget.dataset.productId;
    const trancheId = event.currentTarget.dataset.trancheId;
    this.selectedProducts = this.selectedProducts.map((product) => {
      if (product.rowKey !== rowKey) {
        return product;
      }
      return {
        ...product,
        trancheId,
        trancheChoices: product.trancheChoices.map((choice) => ({
          ...choice,
          buttonClass:
            choice.id === trancheId
              ? "tranche-choice selected"
              : "tranche-choice"
        }))
      };
    });
  }

  buildTrancheChoices(pricebookEntryId) {
    const choicesById = new Map();
    this.existingTranches.forEach((tranche) => {
      if (!choicesById.has(tranche.id)) {
        choicesById.set(tranche.id, {
          key: `${pricebookEntryId}-${tranche.id}`,
          id: tranche.id,
          label: tranche.label,
          details: `Scadenza ${tranche.dueDateLabel} · ${tranche.amountLabel}`,
          buttonClass: "tranche-choice"
        });
      }
    });
    return [...choicesById.values()];
  }

  handleSelectedTrancheDueDateChange(event) {
    const index = Number(event.target.dataset.index);
    this.selectedTrancheDates = {
      ...this.selectedTrancheDates,
      [index]: event.detail.value
    };
  }

  handleSelectedTrancheDiscountChange(event) {
    const index = Number(event.target.dataset.index);
    const discountPercent = this.parseNumber(event.target.value);
    const listPrice = Number(this.selectedPlusProduct?.unitPrice) || 0;
    const newPrice =
      discountPercent == null
        ? null
        : this.roundToTwoDecimals(
            listPrice * (1 - Number(discountPercent) / 100)
          );

    this.selectedTrancheDiscounts = {
      ...this.selectedTrancheDiscounts,
      [index]: discountPercent
    };
    this.selectedTranchePrices = {
      ...this.selectedTranchePrices,
      [index]: newPrice
    };
  }

  handleSelectedTranchePriceChange(event) {
    const index = Number(event.target.dataset.index);
    const newPrice = this.parseNumber(event.target.value);
    const listPrice = Number(this.selectedPlusProduct?.unitPrice) || 0;
    const discountPercent =
      newPrice == null
        ? null
        : listPrice > 0
          ? this.roundToTwoDecimals((1 - Number(newPrice) / listPrice) * 100)
          : 0;

    this.selectedTranchePrices = {
      ...this.selectedTranchePrices,
      [index]: newPrice
    };
    this.selectedTrancheDiscounts = {
      ...this.selectedTrancheDiscounts,
      [index]: discountPercent
    };
  }

  handleRemoveProduct(event) {
    const rowKey =
      event.currentTarget.dataset.rowKey || event.currentTarget.dataset.id;
    this.removeSelectedProduct(rowKey);
    this.productOptions = this.decorateOptions(this.productOptions);
  }

  async handleSave() {
    if (this.isPrimaryDisabled || this.saveInProgress) {
      return;
    }

    const inputs = [...this.template.querySelectorAll("lightning-input")];
    if (
      !inputs
        .filter((input) => !input.disabled)
        .every((input) => input.reportValidity())
    ) {
      return;
    }

    this.saveInProgress = true;
    this.isLoading = true;
    try {
      await saveProducts({
        quoteId: this.recordId,
        products: this.selectedProducts.map((product) => ({
          pricebookEntryId: product.pricebookEntryId,
          quantity: Number(product.quantity),
          ...(product.hasItemPricing
            ? {
                discountPercent: product.discountPercent,
                newPrice: product.newPrice
              }
            : {}),
          trancheId: product.requiresTranche ? product.trancheId : null
        })),
        tranches: this.showSelectedTranchePreview
          ? this.selectedTranchePreviewRows.map((tranche) => ({
              dueDate: tranche.dueDate,
              discountPercent: Number(tranche.discountPercent),
              newPrice: Number(tranche.newPrice)
            }))
          : null
      });

      this.dispatchEvent(
        new ShowToastEvent({
          title: "Prodotti salvati",
          message: "I prodotti sono stati aggiunti al preventivo.",
          variant: "success"
        })
      );
      await notifyRecordUpdateAvailable([{ recordId: this.recordId }]);
      publish(this.messageContext, QUOTE_PRODUCTS_CHANGED, {
        quoteId: this.recordId
      });
      this.dispatchEvent(new RefreshEvent());
      this.dispatchEvent(new CloseActionScreenEvent());
    } catch (error) {
      this.showError(error);
    } finally {
      this.isLoading = false;
      this.saveInProgress = false;
    }
  }

  handleCancel() {
    this.dispatchEvent(new CloseActionScreenEvent());
  }

  closeProductList() {
    this.searchRequestId += 1;
    this.searchTerm = "";
    this.productOptions = [];
    this.isSearching = false;
  }

  removeSelectedProduct(rowKey) {
    this.selectedProducts = this.selectedProducts.filter(
      (product) => product.rowKey !== rowKey
    );
    this.resetSelectedTrancheValues();
  }

  resetSelectedTrancheValues() {
    this.selectedTrancheDates = {};
    this.selectedTrancheDiscounts = {};
    this.selectedTranchePrices = {};
  }

  parseNumber(value) {
    return value === "" || value == null ? null : Number(value);
  }

  roundToTwoDecimals(value) {
    return Math.round((Number(value) + Number.EPSILON) * 100) / 100;
  }

  canRepeatProduct(product) {
    return this.isStandardOpportunity && product.productType === ITEM_TYPE;
  }

  excludeExistingProducts(options) {
    const selectedIds = new Set(
      this.existingProducts.map((product) => product.pricebookEntryId)
    );
    return options.filter(
      (option) =>
        this.canRepeatProduct(option) ||
        !selectedIds.has(option.pricebookEntryId)
    );
  }

  decorateExistingProducts(lines) {
    return lines.map((line) => ({
      pricebookEntryId: line.pricebookEntryId,
      quoteLineItemId: line.quoteLineItemId,
      rowKey: line.quoteLineItemId,
      productName: line.productName || "Prodotto senza nome",
      productCode: line.productCode || "Nessun codice",
      productType: line.productType,
      typeLabel: line.productType === BUNDLE_TYPE ? "Bundle" : "Item",
      isPlus: this.isPlusOpportunity,
      unitPrice: line.unitPrice,
      listPrice: line.listPrice,
      discountPercent: line.discountPercent,
      discountLabel: `${new Intl.NumberFormat(undefined, {
        maximumFractionDigits: 2
      }).format(line.discountPercent ?? 0)}%`,
      totalPriceLabel: this.formatAmount(line.totalPrice),
      unitPriceLabel: this.formatAmount(line.unitPrice),
      listPriceLabel: this.formatAmount(line.listPrice),
      quantity: line.quantity,
      quantityDisabled: true,
      trancheId: line.trancheId,
      trancheName: line.trancheName,
      trancheSequence: line.trancheSequence,
      trancheDueDate: line.trancheDueDate,
      trancheDueDateLabel: this.formatDate(line.trancheDueDate),
      trancheAmount: line.trancheAmount,
      trancheAmountLabel:
        line.trancheAmount == null ? "" : this.formatAmount(line.trancheAmount),
      hasTranche: !!line.trancheId,
      trancheLabel: this.formatTrancheLabel(line),
      isExisting: true,
      rowStatus: "Gia nel preventivo",
      canEditItem:
        line.canEditItem === true &&
        this.isEditable &&
        (this.isStandardOpportunity ||
          (this.isPlusOpportunity && !!line.trancheId)) &&
        ["Bozza", "In Trattativa"].includes(this.quoteStatus)
    }));
  }

  decorateExistingTranches(products) {
    return products
      .filter((product) => product.hasTranche)
      .map((product) => ({
        key: product.trancheId || product.quoteLineItemId,
        id: product.trancheId,
        sequence: product.trancheSequence,
        label: product.trancheLabel,
        productName: product.productName,
        amountLabel: product.trancheAmountLabel || product.unitPriceLabel,
        dueDateLabel: product.trancheDueDateLabel || "Da definire"
      }));
  }

  handleOpenTranche(event) {
    const recordId = event.currentTarget.dataset.id;
    if (!recordId) {
      return;
    }

    this[NavigationMixin.Navigate]({
      type: "standard__recordPage",
      attributes: {
        recordId,
        objectApiName: "Tranche__c",
        actionName: "view"
      }
    });
  }

  decorateOptions(options) {
    const selectedIds = new Set(
      this.selectedProducts.map((product) => product.pricebookEntryId)
    );
    const hasSelectedBundle = this.selectedProducts.some(
      (product) => product.productType === BUNDLE_TYPE
    );
    const hasSelectedItems = this.selectedProducts.some(
      (product) => product.productType === ITEM_TYPE
    );
    const selectedPricebook2Id = this.selectedProducts[0]?.pricebook2Id;

    return options.map((option) => {
      const isSelected =
        !this.canRepeatProduct(option) &&
        selectedIds.has(option.pricebookEntryId);
      const typeConflict =
        (hasSelectedBundle && option.productType === ITEM_TYPE) ||
        (hasSelectedItems && option.productType === BUNDLE_TYPE);
      const pricebookConflict =
        selectedPricebook2Id && option.pricebook2Id !== selectedPricebook2Id;
      const isDisabled = !isSelected && (typeConflict || pricebookConflict);
      return {
        ...option,
        isSelected,
        isDisabled,
        typeLabel: option.productType === BUNDLE_TYPE ? "Bundle" : "Item",
        buttonClass: isSelected ? "option selected removable" : "option"
      };
    });
  }

  formatAmount(value) {
    return new Intl.NumberFormat("it-IT", {
      style: "currency",
      currency: "EUR",
      useGrouping: "always",
      minimumFractionDigits: 2,
      maximumFractionDigits: 2
    }).format(value || 0);
  }

  formatDate(value) {
    if (!value) {
      return "";
    }

    const [year, month, day] = value.split("-");
    return `${day}/${month}/${year}`;
  }

  formatTrancheLabel(line) {
    if (line.trancheSequence) {
      return `Tranche ${line.trancheSequence}`;
    }

    return line.trancheName || "Tranche";
  }

  showError(error) {
    this.dispatchEvent(
      new ShowToastEvent({
        title: "Errore",
        message: this.reduceError(error),
        variant: "error"
      })
    );
  }

  reduceError(error) {
    if (!error) {
      return "Errore sconosciuto";
    }

    if (typeof error === "string") {
      return error;
    }

    const messages = [];
    const body = error.body ?? error;

    if (Array.isArray(body)) {
      messages.push(...body.map((entry) => entry?.message).filter(Boolean));
    }

    if (body?.message) {
      messages.push(body.message);
    }

    if (Array.isArray(body?.pageErrors)) {
      messages.push(
        ...body.pageErrors.map((entry) => entry?.message).filter(Boolean)
      );
    }

    if (body?.fieldErrors) {
      for (const fieldName of Object.keys(body.fieldErrors)) {
        messages.push(
          ...body.fieldErrors[fieldName]
            .map((entry) => entry?.message)
            .filter(Boolean)
        );
      }
    }

    if (Array.isArray(body?.output?.errors)) {
      messages.push(
        ...body.output.errors.map((entry) => entry?.message).filter(Boolean)
      );
    }

    if (body?.output?.fieldErrors) {
      for (const fieldName of Object.keys(body.output.fieldErrors)) {
        messages.push(
          ...body.output.fieldErrors[fieldName]
            .map((entry) => entry?.message)
            .filter(Boolean)
        );
      }
    }

    if (error.message) {
      messages.push(error.message);
    }

    return messages.filter(Boolean).join(" | ") || "Errore inatteso";
  }
}
