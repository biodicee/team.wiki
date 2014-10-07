#color tools

colprint <- function(x) {
par(mar = c(0,0,0,0), mfrow = c(1,1), oma = c(0,0,0,0))
plot(NA, NA , xlim = c(0,1), ylim = c(0,1), xlab = "", ylab = "", bty = "n" , xaxs = "i", yaxs = "i")
text(0.4,0.5, labels = x)
rect(0,0,1,1, col = x)
text(0.5,0.5, labels = x)

}


colprint("#FBF2BF")
#
colpick 