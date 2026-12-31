




library("tidyverse")


aa <- 3
bb <- 11

x <- seq(0,1,length.out=1000)
y <- dbeta( x, aa, bb )

# png( "beta.png", width = 600 , height = 600  )
# 
# par( mar=c(0,0,0,0) )
# 
# plot( 
#   y ~ x , type="l" ,
#   xaxt='n', yaxt='n',
#   xlab="", ylab="",
#   col="steelblue3",
#   lwd=6,
#   frame=FALSE,
#   xlim=c(0,0.75)
# )
# 
# points(
#   x = rep( qbeta(0.9, aa, bb), 2 ),
#   y = c(0,dbeta(qbeta(0.9, aa, bb),aa, bb)),
#   type="l", col="indianred3",
#   lwd=6
# )
# 
# points(
#   x=c(0,0.75),
#   y=c(0,0),
#   type="l", col="black", lwd=4
# )
# 
# # export size:
# 
# dev.off()



dat00 <- tibble( x = x, y=y )
dat01 <- dat00 |> filter( x <= qbeta(0.9, aa, bb) )
dat02 <- dat00 |> filter( x >= qbeta(0.9, aa, bb) )



ggplot( dat01, aes(x=x, y=y) ) + 
  theme_void() + 
  geom_area( fill="steelblue3" ) + 
  geom_area( data=dat02, fill="indianred3" )


ggsave( filename="images/general/beta.png", 
        width = 1, height = 1, 
        dpi = 300, bg = "transparent")









