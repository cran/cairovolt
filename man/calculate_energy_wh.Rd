\name{calculate_energy_wh}
\alias{calculate_energy_wh}
\title{Calculate Battery Energy Capacity in Watt-hours (Wh)}
\usage{
calculate_energy_wh(capacity_mah, voltage = 3.7)
}
\arguments{
\item{capacity_mah}{Numeric. The battery capacity in milliampere-hours (mAh).}
\item{voltage}{Numeric. The nominal cell voltage in Volts (V). Default is 3.7V.}
}
\value{
Numeric. The battery energy capacity in Watt-hours (Wh).
}
\description{
Converts battery capacity from milliampere-hours (mAh) to Watt-hours (Wh) using the nominal cell voltage.
}
\examples{
calculate_energy_wh(20000, 3.7)
}
