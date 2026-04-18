# Bramblecanes-Assignment
A spatial data science assignment based on the bramblecanes dataset
Based on the Bramblecanes dataset from Kaggle (https://www.kaggle.com/datasets/ukveteran/spatial-location-of-bramble-canes), my code aims to find the optimal h > 0 such that it minimizes the error of the squared difference of the sum of the different points and the actual area of the dataset. 

I extracted the point pattern of the dataset so that I can compute the original data plot later on.

In order to find the optimal bandwidth (h > 0), I computer the criterion for each h and ask R to choose a h that minimizes it the most. 

My first plot is the original data plot to help us see if there are any specific patterns/trends we could identify. From the plot, the points are spreaded out, so there is no specific trend that we could detect. 

Next, I plotted a simple KDE plot which represents the dataset without any edge correction. From the plot, we see that intensity decreases as we move from the inside towards the boundaries. 

Lastly, I plotted an edge-corrected KDE graph, which includes edge correction that reduces my boundary bias seen in my simple KDE plot. 

To help us see how the criterion changes with the h-value, I plotted an abline that represents the optimal bandwidth that we are looking for. 
