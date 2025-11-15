#####STEP 1
#!/bin/bash

regenie \
  --step 1 \
  --bed ukb_cal_allChrs_hg38 \
  --extract qc_pass.snplist \
  --phenoFile bloodcell_residuals.txt \
  --qt \
  --apply-rint \
  --bsize 1000 \
  --lowmem \
  --lowmem-prefix tmp_preds \
  --out step1_pheno
  
  
#####STEP2-single variant level
#!/bin/bash
regenie \
  --step 2 \
  --chr ${chrom} \
  --bed Q0_unre_Caucasian_c${chrom} \
  --phenoFile bloodcell_residuals.txt \
  --pred step1_pheno_pred.list \
  --apply-rint \
  --qt \
  --minMAC 20 \
  --bsize 1000 \
  --threads 150 \
  --write-samples \
  --print-pheno \
  --out step2_chr${chrom}


#####STEP2-gene-based level
#!/bin/bash
chrom=$1  # 1-22
genebased=$2 # 'Missense','PTV','Splice','UTR_3','UTR_5','Upstream','Downstream','RNA','Intron','Intergenic','Pseudo','Inframe','Synonymous'
subset=$3
regenie \
  --step 2 \
  --chr ${chrom} \
  --bed Q0_unre_Caucasian_c${chrom} \
  --phenoFile bloodcell_residuals.txt \
  --pred step1_pheno_pred.list \
  --anno-file ${genebased}_chr${chrom}.txt \
  --set-list chr${chrom}_${genebased}.setlist \
  --mask-def Mask_${genebased}.txt \
  # when calculating subset of masks, add the following command:
  --extract chr${chrom}_${subset}.txt \
  --aaf-bins 0.01 \
  --vc-maxAAF 0.01 \
  --vc-tests skato,acato-full \
  --joint minp,acat,sbat \
  --rgc-gene-p \
  --check-burden-files \
  --write-mask \
  --qt \
  --apply-rint \
  --bsize 200 \
  --threads 150 \
  --write-samples \
  --write-mask-snplist \
  --print-pheno \
  --out s2_chr${chrom}_${genebased}
