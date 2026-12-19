## Detection

### Accepted VA formats
- Snellen fractions (meter/ feet) need to format "xx/yy".
- **converting Snellen to ETDRS or logMAR**: any fraction is allowed ,
e.g. 3/60 and 2/200 will also be recognized.
- ETDRS must be a full number between 0 and 100 
- logMAR must be between -0.3 and 3.0
- Snellen decimals must be between 0 < x <= 2 
- Qualitative must be either of PL, LP, NLP, NPL, HM, CF (any case allowed)
- Any element which is not recognized will be converted to NA

### Rules for automatic detection
 - Automatic VA notation detection is based on the following rules:
 - x is a full number between 3 and 100: `etdrs`
 - x is a full number between 0 and 3: This can be `logmar` or `etdrs`. 
   logMAR will be selected by default. If you want to convert from ETDRS, change the
   notation in "more options". Also, if this is part of further full numbers that are larger than 3, EDTRS will be assigned.
 - x is any number between -0.3 and 3: `logmar`
 - for certain numbers in this range, Snellen decimals are possible values.
   **If you want to convert from Snellen decimal**, you need to pick this notation in "more options", and pick "Snellen" rather than logMAR. 
 - if format x/y: `snellen` (fraction)
 - if one of "CF", "HM", "LP", "PL", "NLP", or "NPL": `qualitative`

### Implausible values
For the automatically manually picked notation, there will be plausibility 
checks and implausible values are replaced with NA ! 
 

