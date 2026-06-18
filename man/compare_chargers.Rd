\name{compare_chargers}
\alias{compare_chargers}
\title{Compare Charger Times}
\usage{
compare_chargers(capacity_mah, charger_wattage, cell_voltage = 3.7, efficiency = 0.85)
}
\arguments{
\item{capacity_mah}{Numeric. The battery capacity in milliampere-hours (mAh).}
\item{charger_wattage}{Numeric vector. The power output of the chargers in Watts (W).}
\item{cell_voltage}{Numeric. The cell voltage in Volts (V). Default is 3.7V.}
\item{efficiency}{Numeric. The charging efficiency factor (between 0 and 1). Default is 0.85 (85\%).}
}
\value{
A data frame containing the charger wattage and estimated charging time in hours.
}
\description{
Estimates the charging time in hours for different charger wattages.
}
\examples{
compare_chargers(20000, c(15, 20, 30))
}
