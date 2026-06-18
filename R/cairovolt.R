#' Calculate Battery Energy Capacity in Watt-hours (Wh)
#'
#' Converts battery capacity from milliampere-hours (mAh) to Watt-hours (Wh) using the nominal cell voltage.
#'
#' @param capacity_mah Numeric. The battery capacity in milliampere-hours (mAh).
#' @param voltage Numeric. The nominal cell voltage in Volts (V). Default is 3.7V.
#' @return Numeric. The battery energy capacity in Watt-hours (Wh).
#' @examples
#' calculate_energy_wh(20000, 3.7)
#' @export
calculate_energy_wh <- function(capacity_mah, voltage = 3.7) {
  if (!is.numeric(capacity_mah) || !is.numeric(voltage)) {
    stop("Inputs capacity_mah and voltage must be numeric.")
  }
  if (any(capacity_mah <= 0) || any(voltage <= 0)) {
    stop("Inputs capacity_mah and voltage must be greater than zero.")
  }
  return((capacity_mah * voltage) / 1000)
}

#' Compare Charger Times
#'
#' Estimates the charging time in hours for different charger wattages.
#'
#' @param capacity_mah Numeric. The battery capacity in milliampere-hours (mAh).
#' @param charger_wattage Numeric vector. The power output of the chargers in Watts (W).
#' @param cell_voltage Numeric. The cell voltage in Volts (V). Default is 3.7V.
#' @param efficiency Numeric. The charging efficiency factor (between 0 and 1). Default is 0.85 (85\%).
#' @return A data frame containing the charger wattage and estimated charging time in hours.
#' @examples
#' compare_chargers(20000, c(15, 20, 30))
#' @export
compare_chargers <- function(capacity_mah, charger_wattage, cell_voltage = 3.7, efficiency = 0.85) {
  if (any(charger_wattage <= 0) || efficiency <= 0 || efficiency > 1) {
    stop("Invalid charger wattage or efficiency factor.")
  }
  energy_wh <- calculate_energy_wh(capacity_mah, cell_voltage)
  charge_time <- energy_wh / (charger_wattage * efficiency)
  
  result <- data.frame(
    Charger_Wattage_W = charger_wattage,
    Estimated_Time_Hours = round(charge_time, 2)
  )
  return(result)
}

#' Retrieve E-Commerce Product Specifications Dataset
#'
#' Returns a pre-compiled sample data frame of electronic accessories including power banks, chargers, and audio gear.
#'
#' @return A data frame containing product details, brand, type, and specifications.
#' @examples
#' dataset <- cairovolt_dataset()
#' head(dataset)
#' @export
cairovolt_dataset <- function() {
  data <- data.frame(
    Product_ID = 1:6,
    Brand = c("Anker", "Anker", "Anker", "Soundcore", "Soundcore", "Joyroom"),
    Product_Name = c("Anker 737 Power Bank", "Anker 622 MagGo", "Anker PowerPort 20W", "Soundcore R50i", "Soundcore Liberty 4 NC", "Joyroom 3-in-1 Charging Station"),
    Category = c("Power Bank", "Power Bank", "Wall Charger", "Audio", "Audio", "Wall Charger"),
    Capacity_mAh = c(24000, 5000, NA, NA, NA, NA),
    Wattage_W = c(140, 7.5, 20, NA, NA, 15),
    Nominal_Voltage = c(3.7, 3.7, NA, NA, NA, NA),
    stringsAsFactors = FALSE
  )
  return(data)
}
