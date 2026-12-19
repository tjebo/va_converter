## Mixed entries
Mixed entries are challenging, but unfortunately seem to occur in
real life data. It will be fairly individual what you have in yours, but
it should hopefully not happen that you have *all* possible notations.

Checking the "mixed entries" box allows mixed notations in your data. You can 
pick which notations are allowed and their order of precedence. Snellen fraction 
are usually not challenging because they contain "/". They also do not have overlap with other notations, thus are easy to handle. 

**Most problematic are values between 0 and 3**,
in particular full integers - this can be EDTRS, snellen decimal notation
or logmar. It can also be challenging (impossible) to distinguish between 
logMAR and Snellen decimal entries. 

It is likely that you only have certain notations, and you can specify this with 
the dropdown which opens when clicking the mixed notations box. 

### Examples
Imagine your data looks like this: 

`NLP, 0.8, 1, 34, 3/60, 2/200, 20/50, -, NULL`

1) If your data doesn't have snellen decimal notation, but does have all the 
other notations, select "Snellen", "ETDRS", "logMAR" and "none". 

Converting to Snellen will result in 

`20/20000, 20/125, 20/2000, 20/200, 20/400, 20/50, NA, NA`

The third value, "1", is interpreted as ETDRS rather than logMAR. 
 

2) If you know that you don't have any ETDRS value less than 4, you can safely give precedence to logmar, like this: "Snellen", "logMAR", "ETDRS" and "none".

Converting to Snellen will result in 

`20/20000, 20/125, 20/200, 20/200, 20/400, 20/50, NA, NA`

The third value, "1", is interpreted as logMAR rather than ETDRS. 
