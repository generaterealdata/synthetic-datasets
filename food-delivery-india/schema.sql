-- Food Delivery Orders and Delivery Times in Indian Cities
-- Schema used to generate this dataset with GenerateRealData (https://www.generaterealdata.com).
-- PostgreSQL syntax; structure only.

CREATE TABLE deliveries (
    order_id              VARCHAR(12)  PRIMARY KEY,
    order_date            DATE         NOT NULL,
    order_hour            INTEGER      NOT NULL,
    day_of_week           VARCHAR(10)  NOT NULL,
    is_weekend            BOOLEAN      NOT NULL,
    is_festival           BOOLEAN      NOT NULL,
    city                  VARCHAR(12)  NOT NULL,
    city_tier             VARCHAR(8)   NOT NULL,
    zone                  VARCHAR(10)  NOT NULL,
    weather               VARCHAR(8)   NOT NULL,
    traffic_level         VARCHAR(8)   NOT NULL,
    restaurant_id         INTEGER      NOT NULL,
    cuisine               VARCHAR(16)  NOT NULL,
    restaurant_rating     NUMERIC(2,1) NOT NULL,
    items_count           INTEGER      NOT NULL,
    order_value_inr       INTEGER      NOT NULL,
    delivery_fee_inr      INTEGER      NOT NULL,
    payment_mode          VARCHAR(18)  NOT NULL,
    prep_time_min         INTEGER      NOT NULL,
    distance_km           NUMERIC(4,1) NOT NULL,
    rider_id              INTEGER      NOT NULL,
    rider_age             INTEGER      NOT NULL,
    rider_rating          NUMERIC(2,1) NOT NULL,
    vehicle_type          VARCHAR(18)  NOT NULL,
    multiple_deliveries   INTEGER      NOT NULL,
    promised_minutes      INTEGER      NOT NULL,
    delivery_minutes      INTEGER      NOT NULL,
    is_late               BOOLEAN      NOT NULL,
    customer_rating       INTEGER
);
