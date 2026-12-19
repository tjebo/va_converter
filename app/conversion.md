## Conversion

- **logMAR to ETDRS**:  logMAR rounded to the first digit and converted with
the chart.
- **Snellen to logMAR**:  logMAR = -1 * log10(Snellen fraction)
- **Snellen to ETDRS**:  ETDRS = 85 + 50 * log10(Snellen fraction)  
<https://doi.org/10.1097/iae.0b013e3181d87e04>).
- **ETDRS to logMAR**:  logMAR = -0.02 * etdrs + 1.7  
<https://doi.org/10.1016/s0002-9394(02)01825-1>
- **Hand movements and counting fingers**  
<https://doi.org/10.1167/iovs.05-0981>
- **(No) light perception**  following Michael Bach: <https://michaelbach.de/sci/acuity.html>
- **To Snellen**: Snellen lines matching the nearest ETDRS and logMAR values

Although there is no good statistical reason to convert
back to Snellen, it seems a very natural thing to eye specialists to think
in Snellen. Any "more granular" back-conversion would result in weird Snellen values that have no correspondence to common charts.

**Snellen "+/-" entries**: 

Transforming "+/-" notation to actual results is problematic because those entries are violating the design of the methods to assign one unambiguous value to visual acuity, but they are common practice. I leave the decision how to handle those values to the user. Both options consider typical Snellen charts with 4 to 5 optotypes in a row. 

**Change between both options with "more options"**

1. Option "**as Snellen steps**" 
    - if entry -2 to +2 : take same Snellen value
    - if < -2 : take Snellen value one line below
    - if > +2:  
      Snellen value one line above
1. Option "**as logMAR value**": Values will be converted to logmar values (0.02 logmar for each optotype). This is based on the assumption of 5 optotypes in a row. 

