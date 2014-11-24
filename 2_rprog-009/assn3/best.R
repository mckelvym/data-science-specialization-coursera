best <- function(state, outcome){
  # Arguments:
  #   state: the two character state abbreviation
  #   outcome: the outcome name to use, one of “heart attack”,
  #   “heart failure”, or “pneumonia”.
  # Returns: a character vector with the name of the hospital that has the best
  # (i.e. lowest) 30-day mortality for the specified outcome in that state.

  if (nchar(state) != 2){
    stop("invalid state")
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
  outcomesFiltered[ii,2][1]
}
