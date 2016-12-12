########################READ###############################

args = commandArgs(trailingOnly=TRUE)

mydata <- read.table("READ_output_ordered", sep="\t", header = T)

means_2AlleleDifference_percentage<-aggregate(P0~PairIndividuals, mydata, mean)

if (length(args)<1){
	print("No standardization method specified!")
} else if (args[1] =='median'){
	normalization_val = median(means_2AlleleDifference_percentage$P0, na.rm = TRUE)
} else if (args[1] =='mean'){
	normalization_val = mean(means_2AlleleDifference_percentage$P0, na.rm = TRUE)
} else if (args[1] =='max'){
	normalization_val = max(means_2AlleleDifference_percentage$P0, na.rm = TRUE)
} else if (args[1] == 'value'){
	if (length(args)<2){
	print("Value standardization selected, but no valid standardization value specified!")}
	normalization_val = as.numeric(args[2])
}else{
	print("No valid standardization method specified!")}


mydata[,"Normalized2AlleleDifference"] <- mydata[,"P0"]/normalization_val

means_2AlleleDifferenceNormalized<-aggregate(Normalized2AlleleDifference~PairIndividuals, mydata, mean)
serr_2AlleleDifferenceNormalized<-aggregate(Normalized2AlleleDifference~PairIndividuals, mydata, function(x){return(sd(x)/sqrt(length(x)))})
unnorm_2AlleleDifferenceNormalized<-aggregate(P0~PairIndividuals, mydata, mean)
means_2AlleleDifferenceNormalized$StandardError<-serr_2AlleleDifferenceNormalized$Normalized2AlleleDifference
means_2AlleleDifferenceNormalized$NonNormalizedP0<-unnorm_2AlleleDifferenceNormalized$P0

write.table(means_2AlleleDifferenceNormalized,"meansP0_AncientDNA_normalized",row.names=F,quote=FALSE)


