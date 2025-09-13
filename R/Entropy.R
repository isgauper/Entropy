#' Entropy Tests of Ordinal Patterns
#'
#' Calculates Fisher Information or Shannon Entropy from Ordinal Pattern probabilities
#' @param p a sequence of ordinal pattern probabilities
#' @param method string; The type of entropy or information to calculate
#' @keywords Ordinal Patterns
#' @export
#' @examples
#' z <- rnorm(1000)
#' op.wn.z <- OPprob(z, emb=4)
#' entropy(op.wn.z, method="Shannon")



entropy <- function(p, ...){

  UseMethod("entropy")

}


#' @export
entropy.numeric <- function(p, method = c("Fisher", "Shannon"), ...){

      method <- match.arg(method)


      if(!(length(p) >= 2 & min(p) >= 0 & sum(p) <= (1+.Machine$double.eps))) stop("ERROR: Not a valid probability function")


      H <- switch(
        method,

        Shannon = {

          prob <- p[p > 0]
          N <- length(p)

          # Calculate H
          -sum(prob * log(prob)) / log(N)

          },

        Fisher = {

          p1 <- p[-1]
          p2 <- p[-length(p)]

          # Calculate H
          H <- 4 * sum((sqrt(p1) - sqrt(p2))^2)

        }


          )





structure(H, class="my_entropy", method=method)


}

#---------Should probably change this so it returns "Fisher Information", not Entropy.---------
# Print method

#' @export
print.my_entropy <- function(x, ...) {
  cat("Entropy (", attr(x, "method"), "): ", unclass(x), "\n", sep = "")
}

