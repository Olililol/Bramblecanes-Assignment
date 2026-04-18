library(spatstat)

# Load and prepare data
data(bramblecanes)

# Extract point pattern
if(is.ppp(bramblecanes)) {
  bram <- bramblecanes
} else if(is.hyperframe(bramblecanes)) {
  bram <- bramblecanes$points[[1]]
} else {
  stop("Unrecognized dataset structure")
}

# Bandwidth selection
h_values <- seq(0.05, 0.5, length.out = 20)

compute_criterion <- function(h, pp) {
  dens <- density(pp, sigma = h, edge = FALSE)
  lambda <- dens[pp]
  lambda[lambda <= 0] <- min(lambda[lambda > 0], na.rm = TRUE)
  (sum(1/lambda, na.rm = TRUE) - area(Window(pp)))^2
}

criteria <- sapply(h_values, compute_criterion, bram)
optimal_h <- h_values[which.min(criteria)]

# Compute KDEs
kde_simple <- density(bram, sigma = optimal_h, edge = FALSE)
kde_weighted <- density(bram, sigma = optimal_h, 
                        weights = rep(1/npoints(bram), npoints(bram)), 
                        edge = TRUE)

# Set up plot layout with larger margins for labels
par(mfrow = c(1,3), mar = c(5,4,4,2))

# 1. Original Data Plot
plot(bram, main = "Bramble Canes Point Pattern",
     xlab = "X Coordinate (meters)", 
     ylab = "Y Coordinate (meters)",
     pch = 20, cex = 0.8, cols = "darkblue")

# 2. Simple KDE Plot
plot(kde_simple, main = paste("Simple Kernel Density Estimate\nBandwidth h =", round(optimal_h,3)),
     xlab = "X Coordinate (meters)",
     ylab = "Y Coordinate (meters)",
     ribbon = TRUE, riblab = "Intensity",
     col = terrain.colors(128))

# 3. Weighted KDE Plot
plot(kde_weighted, main = paste("Edge-Corrected KDE\nBandwidth h =", round(optimal_h,3)),
     xlab = "X Coordinate (meters)",
     ylab = "Y Coordinate (meters)", 
     ribbon = TRUE, riblab = "Intensity",
     col = heat.colors(128))

# Bandwidth Selection Plot (new window)
dev.new()
plot(h_values, criteria, type = "b", pch = 19, col = "blue",
     xlab = "Bandwidth h (meters)", 
     ylab = "Criterion Value",
     main = "Optimal Bandwidth Selection")
abline(v = optimal_h, col = "red", lty = 2)
legend("topright", legend = paste("Optimal h =", round(optimal_h,3)), 
       col = "red", lty = 2)
grid()
