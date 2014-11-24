source("rankhospital.R")
rankall <- function(outcome, num = "best") {
  ## For each state, find the hospital of the given rank
  # Arguments:
  #   outcome: the outcome name to use, one of “heart attack”,
  #   “heart failure”, or “pneumonia”.
  #   num: the ranking of a hospital in a state for that outcome. It can take
  #   values “best”, “worst”, or an integer indicating the ranking (smaller
  #   numbers are better).
  # Returns: a data frame with the hospital names and the (abbreviated) state name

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

  outcomes[,col] <- as.numeric(outcomes[,col])
  outcomesFiltered <- outcomes[!is.na(outcomes[,col]),]
  states <- unique(outcomes[order(outcomes[,7]),7])
  hospital <- c()
  for (state in states){
    outcomesFilteredS <- outcomesFiltered[outcomesFiltered[,7]==state,]
    ii <- order(outcomesFilteredS[,col], outcomesFilteredS[,2])
    rank <- num
    if (is.numeric(num) && num > nrow(outcomesFilteredS)){
      hospital <- c(hospital, NA)
      next
    }
    else if (num == "best"){
      rank <- 1
    }
    else if (num == "worst"){
      rank <- nrow(outcomesFilteredS)
    }
    hospital <- c(hospital, outcomesFilteredS[ii,2][rank])
  }
  data.frame(hospital=hospital, state=states)
}
