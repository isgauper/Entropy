To Run:

Install the Entropy package within R using Install > Install Package
Make sure devtools, testthat and StatOrdPattHxC are all installed beforehand
It may be necessary to run devtools::install_github("arey1911/StatOrdPattHxC")


To run the tests, submit the following to R:

> test_entropy()

Note: There should be 5 passes and 1 failure
------------------------------------------------------------------------------------

Discription of Files:

Entopy.R
The Entropy function calculates the Shannon Entropy and Fisher Information on probabilities of Ordinal Patterns. 

(Note: Normally this would be included in a vignette)

For Example:

> z <- rnorm(1000)
> op.wn.z <- OPprob(z, emb=4)
> entropy(op.wn.z, method="Shannon")
> entropy(op.wn.z, method="Fisher")


entropy_test.R

Includes the tests for the Entropy() function

test_entropy.R

Contains the test_entropy() function which calls entropy_test.R


--------------------------------------------------------------------------------------------

Justify Choice: 

This was an okay candidate for OO programming. It only takes one type of input and could have been written in 
standard R with If/Then statements to choose between the two desired outputs, but writing it in OOP
will make it easier to extend the function to new entropy types and allows for adding
additional functionality. 


Eventually the Renyi and Tsallis entropies will be added to the function.
ChatGPT provided a template for the Entropy function using the following request: 
"Show me how to write a basic function in s3 OOP. Have the function be called something 
like "averages" and have it calculate the mean or median or mode as specified"
ChatGPT was also used for occasional error troubleshooting 






