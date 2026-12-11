/**
 * Hand-written reference data for the synthetic dataset. Merchant and person
 * names are fictional. Amount and fee profiles are loosely realistic so the
 * data has shape (big-ticket travel, frequent small groceries, etc.).
 */

export type Segment = "retail" | "premium" | "business";

export interface CategoryProfile {
  name: string;
  mcc: string;
  /** Median ticket size in USD (log-normal). */
  medianUsd: number;
  /** Log-normal spread of ticket size. */
  sigma: number;
  /** Fee we earn on a completed transaction, as a fraction of the amount. */
  feeRate: number;
  /** Probability that a non-failed transaction is later refunded. */
  refundRate: number;
  /** Relative purchase frequency per customer segment. */
  weights: Record<Segment, number>;
  merchants: readonly string[];
}

export const CATEGORIES: readonly CategoryProfile[] = [
  {
    name: "Groceries",
    mcc: "5411",
    medianUsd: 42,
    sigma: 0.55,
    feeRate: 0.012,
    refundRate: 0.02,
    weights: { retail: 22, premium: 15, business: 4 },
    merchants: ["FreshCart Market", "Anatolia Grocers", "GreenBasket", "Corner Pantry", "Harvest Lane Foods"],
  },
  {
    name: "Restaurants",
    mcc: "5812",
    medianUsd: 34,
    sigma: 0.5,
    feeRate: 0.018,
    refundRate: 0.02,
    weights: { retail: 18, premium: 18, business: 12 },
    merchants: ["Bosphorus Grill", "Olive & Thyme", "Noodle Theory", "The Copper Pot", "Saffron House"],
  },
  {
    name: "Airlines",
    mcc: "4511",
    medianUsd: 420,
    sigma: 0.75,
    feeRate: 0.015,
    refundRate: 0.05,
    weights: { retail: 3, premium: 8, business: 14 },
    merchants: ["SkyBridge Airways", "Meridian Air", "BlueJet", "Atlas Wings", "Crescent Airlines"],
  },
  {
    name: "Hotels & Lodging",
    mcc: "7011",
    medianUsd: 260,
    sigma: 0.7,
    feeRate: 0.02,
    refundRate: 0.04,
    weights: { retail: 3, premium: 8, business: 12 },
    merchants: ["Harbor View Hotels", "Nomad Stays", "Grand Galata Hotel", "Alpine Lodge Group", "CityNest Suites"],
  },
  {
    name: "Fuel",
    mcc: "5541",
    medianUsd: 55,
    sigma: 0.35,
    feeRate: 0.01,
    refundRate: 0.01,
    weights: { retail: 10, premium: 8, business: 8 },
    merchants: ["PetroLine", "QuickFuel", "Northway Energy", "RoadStar Fuel", "Delta Petrol"],
  },
  {
    name: "Electronics",
    mcc: "5732",
    medianUsd: 320,
    sigma: 0.9,
    feeRate: 0.016,
    refundRate: 0.06,
    weights: { retail: 4, premium: 7, business: 10 },
    merchants: ["VoltHub", "PixelPoint", "Circuit Corner", "NovaTech Store", "GadgetBay"],
  },
  {
    name: "Clothing & Apparel",
    mcc: "5651",
    medianUsd: 75,
    sigma: 0.6,
    feeRate: 0.02,
    refundRate: 0.07,
    weights: { retail: 9, premium: 10, business: 2 },
    merchants: ["Thread & Needle", "UrbanWeave", "Kaftan Co.", "Denim District", "Mode Avenue"],
  },
  {
    name: "Utilities",
    mcc: "4900",
    medianUsd: 95,
    sigma: 0.4,
    feeRate: 0.008,
    refundRate: 0.01,
    weights: { retail: 8, premium: 6, business: 10 },
    merchants: ["CityPower", "AquaFlow Water", "NetStream Broadband", "GasNet Utilities", "Lumen Telecom"],
  },
  {
    name: "Streaming & Entertainment",
    mcc: "4899",
    medianUsd: 14,
    sigma: 0.4,
    feeRate: 0.022,
    refundRate: 0.02,
    weights: { retail: 9, premium: 6, business: 2 },
    merchants: ["StreamBox", "SoundWave Music", "CinemaPass", "GameVault", "Podverse"],
  },
  {
    name: "Healthcare",
    mcc: "8062",
    medianUsd: 120,
    sigma: 0.7,
    feeRate: 0.012,
    refundRate: 0.02,
    weights: { retail: 5, premium: 5, business: 2 },
    merchants: ["CarePoint Clinic", "MedPlus Pharmacy", "Bright Smile Dental", "VitalLabs", "Wellness Hub"],
  },
  {
    name: "Software & SaaS",
    mcc: "5734",
    medianUsd: 65,
    sigma: 0.7,
    feeRate: 0.025,
    refundRate: 0.03,
    weights: { retail: 2, premium: 3, business: 20 },
    merchants: ["CloudDesk", "Ledgerly", "Shipfast Hosting", "DataPilot", "Formsmith"],
  },
  {
    name: "Transport & Rideshare",
    mcc: "4121",
    medianUsd: 18,
    sigma: 0.5,
    feeRate: 0.015,
    refundRate: 0.02,
    weights: { retail: 12, premium: 8, business: 6 },
    merchants: ["RideNow", "MetroCard Transit", "CityCab", "ScootGo", "RailLink"],
  },
];

export const FIRST_NAMES = [
  "Ayşe", "Mehmet", "Elif", "Can", "Zeynep", "Emre", "Selin", "Burak",
  "Layla", "Omar", "Yara", "Khaled", "Nour", "Rami", "Huda", "Tariq",
  "Sophie", "Lukas", "Emma", "Jonas", "Clara", "Felix", "Léa", "Hugo",
  "Olivia", "James", "Amelia", "Noah", "Isla", "Ethan", "Grace", "Daniel",
  "Sara", "Mateo", "Lucía", "Pablo", "Anna", "Daan", "Fatima", "Yusuf",
] as const;

export const LAST_NAMES = [
  "Yılmaz", "Kaya", "Demir", "Şahin", "Çelik", "Aydın", "Öztürk", "Arslan",
  "Haddad", "Mansour", "Khalil", "Nasser", "Saleh", "Darwish", "Hamdan", "Barakat",
  "Müller", "Schmidt", "Fischer", "Weber", "Martin", "Bernard", "Dubois", "Laurent",
  "Smith", "Johnson", "Brown", "Taylor", "Walker", "Clarke", "Evans", "Hughes",
  "García", "Romero", "de Vries", "Jansen", "Bakker", "Visser", "Rossi", "Novak",
] as const;

export interface CountryProfile {
  code: string;
  weight: number;
  /** Currency of the customer's primary account. */
  homeCurrency: "USD" | "EUR" | "GBP" | "TRY";
}

export const COUNTRIES: readonly CountryProfile[] = [
  { code: "TR", weight: 30, homeCurrency: "TRY" },
  { code: "DE", weight: 15, homeCurrency: "EUR" },
  { code: "GB", weight: 15, homeCurrency: "GBP" },
  { code: "US", weight: 14, homeCurrency: "USD" },
  { code: "AE", weight: 10, homeCurrency: "USD" },
  { code: "FR", weight: 9, homeCurrency: "EUR" },
  { code: "NL", weight: 7, homeCurrency: "EUR" },
];

export const FAILURE_REASONS = [
  "insufficient_funds",
  "card_declined",
  "fraud_suspected",
  "limit_exceeded",
] as const;

/** FX random-walk parameters: USD value of one unit of the currency. */
export const FX_PROFILES = {
  EUR: { start: 1.035, end: 1.17, dailyVol: 0.004 },
  GBP: { start: 1.24, end: 1.35, dailyVol: 0.004 },
  TRY: { start: 0.02825, end: 0.02469, dailyVol: 0.003 },
} as const;

/** Relative transaction volume by calendar month (Jan..Dec). */
export const MONTH_SEASONALITY = [0.92, 0.9, 1.0, 1.0, 1.02, 1.05, 1.1, 1.08, 1.0, 1.02, 1.12, 1.3] as const;
