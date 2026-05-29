annotate_hic <- function(){
  hic_file <- system.file("extdata", "Seitan2013_WT_100kb_interactions.txt", 
                        package="GenomicInteractions")

  hic_data <- makeGenomicInteractionsFromFile(hic_file, type="homer")
  seqlengths(hic_data) <- c(chr15 = 103494974, chr14 = 125194864)
  
  data("mm9_refseq_promoters")
  data("thymus_enhancers")
  
  annotation_features <- list(promoter = mm9_refseq_promoters, enhancer = thymus_enh)
  annotateInteractions(hic_data, annotation_features)
  
  table(regions(hic_data_subset)$node.class)
}


