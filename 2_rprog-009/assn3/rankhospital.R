rankhospital <- function(state, outcome, num = "best") {
  # Arguments:
  #   state: the two character state abbreviation
  #   outcome: the outcome name to use, one of “heart attack”,
  #   “heart failure”, or “pneumonia”.
  #   num: the ranking of a hospital in that state for that outcome. It can take
  #   values “best”, “worst”, or an integer indicating the ranking (smaller
  #   numbers are better).

  if (nchar(state) != 2){
    stop("invalid state")
  }
  if (is.numeric(num) && num < 0 ||
        !is.numeric(num) && !(num %in% c("best", "worst"))){
    stop("invalid rank")
  }
  col <- 0
  if (outcome == "heart attack"){
    col <- 11
  }
  else if (outcome == "heart failure"){
    col <- 17
  }
  else if (outcome == "pneumonia"){
    col <- 23
  }
  else{
    stop("invalid outcome")
  }

  outcomes <- read.csv("outcome-of-care-measures.csv", colClasses = "character")

  if (sum(outcomes[,7] == state) == 0){
    stop ("invalid state")
  }

  outcomes[,col] <- as.numeric(outcomes[,col])
  outcomesFiltered <- outcomes[!is.na(outcomes[,col]) & outcomes[,7]==state,]
  ii <- order(outcomesFiltered[,col], outcomesFiltered[,2])
  rank <- num
  if (is.numeric(num) && num > nrow(outcomesFiltered)){
    return(NA)
  }
  else if (num == "best"){
    rank <- 1
  }
  else if (num == "worst"){
    rank <- nrow(outcomesFiltered)
  }
  outcomesFiltered[ii,2][rank]
}
