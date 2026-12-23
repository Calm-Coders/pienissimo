import { createElement } from "lwc";
import ParticipantRegistrationPage from "c/participantRegistrationPage";
import { CurrentPageReference } from "lightning/navigation";
import loadPage from "@salesforce/apex/ParticipantRegistrationController.loadPage";

jest.mock(
  "@salesforce/apex/ParticipantRegistrationController.loadPage",
  () => ({ default: jest.fn() }),
  { virtual: true }
);
jest.mock(
  "@salesforce/apex/ParticipantRegistrationController.findContact",
  () => ({ default: jest.fn() }),
  { virtual: true }
);
jest.mock(
  "@salesforce/apex/ParticipantRegistrationController.savePage",
  () => ({ default: jest.fn() }),
  { virtual: true }
);
jest.mock(
  "@salesforce/apex/ParticipantRegistrationController.markParticipationGroupRinuncia",
  () => ({ default: jest.fn() }),
  { virtual: true }
);

function group(id, startDate, endDate) {
  return {
    groupId: id,
    campaignName: `Edizione ${id}`,
    eventStartDate: startDate,
    eventEndDate: endDate,
    canRinuncia: false,
    tickets: [
      {
        assetId: id,
        productName: "Biglietto",
        editable: true,
        status: "Disponibile"
      }
    ]
  };
}

async function mount(groups) {
  loadPage.mockResolvedValue({
    state: "READY",
    accountName: "Test Account",
    orderNumber: "00000001",
    groups,
    tickets: groups.flatMap((entry) => entry.tickets)
  });
  const element = createElement("c-participant-registration-page", {
    is: ParticipantRegistrationPage
  });
  document.body.appendChild(element);
  CurrentPageReference.emit({ state: { token: "test-token" } });
  await Promise.resolve();
  await Promise.resolve();
  await Promise.resolve();
  return element;
}

describe("c-participant-registration-page event dates", () => {
  afterEach(() => {
    document.body.replaceChildren();
    jest.resetAllMocks();
  });

  it("shows labelled start and end dates once above the edition's tickets", async () => {
    const entry = group("first", "2027-01-19", "2027-01-21");
    entry.tickets.push({ ...entry.tickets[0], assetId: "second-ticket" });
    const element = await mount([entry]);
    const header = element.shadowRoot.querySelector(".participation-header");
    expect(header.textContent).toContain("Data inizio evento:");
    expect(header.textContent).toContain("Data fine evento:");
    const dates = [...header.querySelectorAll("lightning-formatted-date-time")];
    expect(dates.map((date) => date.value)).toEqual([
      "2027-01-19",
      "2027-01-21"
    ]);
    expect(dates.every((date) => date.timeZone === "UTC")).toBe(true);
    expect(element.shadowRoot.querySelectorAll(".event-dates")).toHaveLength(1);
    expect(element.shadowRoot.querySelectorAll(".ticket-card")).toHaveLength(2);
  });

  it("shows both dates for a single-day event", async () => {
    const element = await mount([group("first", "2027-01-19", "2027-01-19")]);
    expect(
      [
        ...element.shadowRoot.querySelectorAll("lightning-formatted-date-time")
      ].map((date) => date.value)
    ).toEqual(["2027-01-19", "2027-01-19"]);
  });

  it("keeps each edition's dates separate", async () => {
    const element = await mount([
      group("first", "2027-01-19", "2027-01-21"),
      group("second", "2027-03-04", "2027-03-05")
    ]);
    const headers = [
      ...element.shadowRoot.querySelectorAll(".participation-header")
    ];
    expect(
      headers.map((header) =>
        [...header.querySelectorAll("lightning-formatted-date-time")].map(
          (date) => date.value
        )
      )
    ).toEqual([
      ["2027-01-19", "2027-01-21"],
      ["2027-03-04", "2027-03-05"]
    ]);
  });

  it.each([
    ["2027-01-19", null, 1],
    [null, "2027-01-21", 1],
    [null, null, 2]
  ])(
    "marks missing dates as unavailable without inventing values",
    async (startDate, endDate, missingCount) => {
      const element = await mount([group("first", startDate, endDate)]);
      const header = element.shadowRoot.querySelector(".participation-header");
      expect(
        [...header.querySelectorAll("dd")].filter((value) =>
          value.textContent.includes("Non disponibile")
        )
      ).toHaveLength(missingCount);
      expect(
        header.querySelectorAll("lightning-formatted-date-time")
      ).toHaveLength(2 - missingCount);
    }
  );
});
