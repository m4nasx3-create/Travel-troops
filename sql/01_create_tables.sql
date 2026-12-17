CREATE TABLE leads (
    lead_id TEXT PRIMARY KEY,
    lead_date DATE,
    departure_city TEXT,
    destination TEXT,
    occasion TEXT,
    travellers INT,
    num_days INT,
    itinerary_picked TEXT,
    departure_date DATE,
    days_to_departure INT,
    budget_total_inr NUMERIC,
    budget_fit_ratio NUMERIC,
    hotel_star_pref TEXT,
    food_pref TEXT,
    passport_status TEXT,
    vacation_type TEXT,
    booking_timeline TEXT,
    client_stated_booking_in_days INT,
    package_type TEXT,
    consultant_id TEXT,
    first_response_minutes NUMERIC,
    missed_15min_call TEXT,
    lead_reassigned TEXT,
    star_budget_mismatch TEXT,
    went_boomerang TEXT,
    boomerang_parked_days INT,
    mql_attempts INT,
    mql_no_answer_attempts INT,
    mql_deferrals INT,
    competitor_quote_mentioned TEXT,
    quotes_sent INT,
    follow_ups INT,
    days_to_close NUMERIC,
    final_status TEXT,
    last_stage_reached TEXT,
    drop_detail TEXT,
    total_booking_amount_inr NUMERIC,
    flight_itinerary_amount_inr NUMERIC,
    land_itinerary_amount_inr NUMERIC,
    booking_date DATE,
    gross_margin_pct NUMERIC,
    gross_margin_inr NUMERIC
);

CREATE TABLE stage_history (
    lead_id TEXT,
    stage TEXT,
    entered_date DATE,
    days_in_stage NUMERIC,
    outcome TEXT,
    next_stage TEXT
);

SET datestyle = 'DMY';
COPY leads FROM '/tmp/leads.csv' WITH (FORMAT csv, HEADER true);
COPY stage_history FROM '/tmp/stage_history.csv' WITH (FORMAT csv, HEADER true);

