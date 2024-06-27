# Python script to count alleles in three BSF population pools
# missing sites are not coded very nicely

import gzip

# make GTs, a function to deal with missing data
# takes a list of three (fields of the GT columns)
#gtcols=[9,10,11]
#ploidies=[100,100,48]

gt1mis = ["0" for i in range(100)]
gt2mis = ["0" for i in range(100)]
gt3mis = ["0" for i in range(48)]


# counter
ct = 0

ofi = open("AllThreeGoodReg.counts", "w")

ofi.write("CHR POS GTS C1 C2 C3\n")

# loop over lines of vcf
with gzip.open("AllThreeGoodReg.vcf.gz", "rt") as f:
    
    for line in f:
        if line[0] != "#": # check it's not a header line
            if ct % 1000000 == 0: print("%d variants processed... " % ct)
            ct += 1
            # split line into TAB segments
            a = line[:-1].split("\t")
            chr = a[0]
            pos = a[1]
            gts = a[9:12]
            gt1 = gts[0].split(":")[0].split("/")
            gt2 = gts[1].split(":")[0].split("/")
            gt3 = gts[2].split(":")[0].split("/")

            if gt1[0]==".": gt1 = gt1mis 
            if gt2[0]==".": gt2 = gt2mis
            if gt3[0]==".": gt3 = gt3mis

            #print(gt1)
            #print(gt2)
            #print(gt3)

            alls = sorted(list(set(gt1+gt2+gt3)))
            
            count1 = ":".join([str(sum([i==j for j in gt1])) for i in alls])
            count2 = ":".join([str(sum([i==j for j in gt2])) for i in alls])
            count3 = ":".join([str(sum([i==j for j in gt3])) for i in alls])

#            print(alls)
#            print(count1)
            ln = [chr, pos, ":".join(alls), count1, count2, count3]

            ofi.write(" ".join(ln) + "\n")

ofi.close()

print("Done.")

