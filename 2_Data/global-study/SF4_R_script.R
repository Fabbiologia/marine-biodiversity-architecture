library(openxlsx)
library(meta)
library(tidyverse)
library(metafor)
library(grid)
library(RColorBrewer)
library(patchwork)
library(ggplot2)
library(ggpubr)
library(dmetar)
library(orchaRd)
library(dplyr)
library(flextable)
library(emmeans)
library(multcomp)
library(gridExtra)


dat = read.xlsx("C:/Users/alemasson/Documents/Post-Doc DREAMS/WP2/WP2 analyses/Database used for analyses.xlsx")
dat$MMSType = as.factor(dat$MMSType)
dat$MMSType1 = as.factor(dat$MMSType1)
dat$SeabedType = as.factor(dat$SeabedType)
dat$Taxa = as.factor(dat$Taxa)
dat$Outcome = as.factor(dat$Outcome)
dat$SeabedType = factor(dat$SeabedType, levels=c("Benthos", "Reef"))
dat$MMSType = factor(dat$MMSType, levels = c("Artificial reef", "Shipwreck","Oil and gas", "Offshore wind farm"))
dat$MMSType1 = factor(dat$MMSType1, levels = c("Artificial reef", "Shipwreck","Oil and gas", "Offshore wind farm", "Shipwreckmixedunspecified"))
dat$Outcome= factor(dat$Outcome, levels = c("Abundance", "Diversity", "Biomass", "Reproduction", "Behaviour", "Survivorship"))
dat$Taxa = factor(dat$Taxa, levels = c("Fish", "Invertebrate", "Combined"))
myColorsSeabed <- c("#F5A821", "#ff3db7")
myColorsMMS <- c("#893BED","#7A4541", "#EED81B","#7BE616")
myColorsTaxa <- c("#37C8F6", "#F6B637")
myColorsOutcome<- c("#DAF7A6", "#FFC300", "#FF5733", "#C70039", "#D34FAB", "#894FDC")

-------------------------------------------
  
#Transforms the Standard Error of Hedges' g to the sampling variance of Hedges' g (needed for rma.mv function)
dat$HedgesVar = (dat$HedgesSE)^2
  
# Initial overall model selection 
  # Overall  model
mod0 = rma.mv(Hedgesg,
              HedgesVar,
              random = ~ 1 | StudyID/ESID,
              data = dat,
              test = "t",
              method = "REML")
summary.rma(mod0)
r2_ml(mod0) 
i2_mod0 <- orchaRd::i2_ml(mod0)
resmod0 <- mod_results(mod0, data=dat, group="StudyID")
orchard_plot(resmod0, data = dat, xlab = "Hedge's g", trunk.size = 6, branch.size = 2,transfm = "none") +
  scale_fill_manual(values="lightgrey")
orchaRd::caterpillars(resmod0, mod="Int", xlab = "Hedge's g")

#Identifying outliers
dat$upperci<-dat$Hedgesg + 1.96*dat$HedgesSE
dat$lowerci<-dat$Hedgesg - 1.96*dat$HedgesSE
dat$outlier<-dat$upperci<mod0$ci.lb | dat$lowerci>mod0$ci.ub
sum(dat$outlier) #215 potential ES outliers!
dat[dat$outlier, c("StudyID", "Hedgesg", "upperci", "lowerci")]
ggplot(data = dat, aes(x = Hedgesg, colour = outlier, fill = outlier)) +
  geom_histogram(alpha = .2) +
  geom_vline(xintercept = mod0$b[1]) +
  theme_bw()
##outliers mostly uniformly distributed from about -10 to +10. But some remaining asymmetrical >+10.
##Likely that true outliers g>10. This only applies to one study: ID IG1295 "Higgins et al. 2019"

#Sensitivity analysis, if we remove all outliers
datnooutliers= dat %>%
  filter(dat$outlier==F)

modnooutliers=rma.mv(Hedgesg, 
                     HedgesVar,
                     random = ~1|StudyID/ESID,
                     data = datnooutliers,
                     test = "t",
                     method = "REML",
                     sparse=TRUE)
summary(modnooutliers)
cat("G = ", round(modnooutliers$b[1], 2),
    ", 95% CI [", round(modnooutliers$ci.lb, 2),
    ", ", round(modnooutliers$ci.ub, 2), "] (no outliers)", sep = "")
#if outliers included
cat("G = ", round(mod0$b[1], 2),
    ", 95% CI [", round(mod0$ci.lb, 2),
    ", ", round(mod0$ci.ub, 2), "] (all data)", sep = "")

#repeating the outliers identification
datnoHiggins = dat %>%
  filter(Reference_short!="Higgins et al. 2019")
modnoHiggins=rma.mv(Hedgesg, 
                    HedgesVar,
                    random = ~1|StudyID/ESID,
                    data = datnoHiggins,
                    test = "t",
                    method = "REML",
                    sparse=TRUE)
summary(modnoHiggins)

#Sensitivity analysis, if we remove study: ID IG1295 "Higgins et al. 2019"
datnoHiggins$upperci<-datnoHiggins$Hedgesg + 1.96*datnoHiggins$HedgesSE
datnoHiggins$lowerci<-datnoHiggins$Hedgesg - 1.96*datnoHiggins$HedgesSE
datnoHiggins$outlier<-datnoHiggins$upperci<modnoHiggins$ci.lb | datnoHiggins$lowerci>modnoHiggins$ci.ub
sum(datnoHiggins$outlier) #still 208 potential effect size outliers
datnoHiggins[datnoHiggins$outlier, c("StudyID", "Hedgesg", "upperci", "lowerci")]
ggplot(data = datnoHiggins, aes(x = Hedgesg, colour = outlier, fill = outlier)) +
  geom_histogram(alpha = .2) +
  geom_vline(xintercept = modnoHiggins$b[1]) +
  theme_bw()
#pretty symmetrical. 

cat("G = ", round(modnoHiggins$b[1], 2),
    ", 95% CI [", round(modnoHiggins$ci.lb, 2),
    ", ", round(modnoHiggins$ci.ub, 2), "] (no Higgins)", sep = "")
#G = 0.47, 95% CI [0.22, 0.72] (no Higgins) vs G = 0.49, 95% CI [0.24, 0.74] (all data) vs G = 0.51, 95% CI [0.41, 0.6] (no outliers)
#Does not significantly change the outcome (still significant positive overall effect).No evidence that these outliers bias the pooled effect. AIC (1927) better than overall model with all outliers included. Removing all outliers likely too radical.



#Resume meta-analysis with the dataset without Higgins et al. 
  
# Overall Model -----------------------------------------------------------

dat = dat %>%
  filter(Reference_short!="Higgins et al. 2019")

mod0 = rma.mv(Hedgesg, 
              HedgesVar,
              random = ~1|StudyID/ESID,
              data = dat,
              test = "t",
              method = "REML",
              control=list(optimizer="optim"),
              dfs="contain",
              sparse=TRUE)
summary.rma(mod0)
r2_ml(mod0)
i2_mod0 <- orchaRd::i2_ml(mod0)
resmod0 <- mod_results(mod0, data=dat, group="StudyID")
orchard_plot(resmod0, data = dat, xlab = "Hedge's g", trunk.size = 6, branch.size = 2,transfm = "none")  + 
  scale_fill_manual(values="lightgrey") +
  scale_colour_manual(values="darkgrey")
orchaRd::caterpillars(resmod0, mod="Int", xlab = "Hedge's g") 

#publication bias analysis using contour enhanced funnel plot
funnel(mod0, level=c(90, 95, 99), shade=c("white", "gray55", "gray75"), refline=0)
legend(x = 4.5, y = 0.01, 
       legend = c("p < 0.1", "p < 0.05", "p < 0.01"),
       fill = c("white", "gray55", "gray75"))
title("Contour-Enhanced Funnel Plot (Overall (no moderator) model)")



# Single moderator models -------------------------------------------------------
#running separate single moderator analyses

#Seabed
#How do MMS sites ecologically compare to natural habitats?
#Hypothesis: Sites where MMS are presents will perform better than natural benthos without MMS, but not better than natural reefs. 
#Natural reefs>MMS sites>natural benthos
#all responses included, all MMS included, all taxa included. Only grouping is by natural seabed type.
#documentation: https://bookdown.org/MathiasHarrer/Doing_Meta_Analysis_in_R/multilevel-ma.html#three-level-subgroup
modSeabed = rma.mv(Hedgesg, 
                   HedgesVar,
                   mod = ~ SeabedType-1,
                   random = ~1|StudyID/ESID,
                   data = dat,
                   test = "t",
                   method = "REML", 
                   control=list(optimizer="optim"),
                   dfs="contain",
                   sparse=TRUE)
summary.rma(modSeabed)
flextable(mod_results(modSeabed, data = dat, group = "StudyID", mod = "SeabedType")$mod_table)#plots table of estimates and CI
i2_modSeabed <- orchaRd::i2_ml(modSeabed)
orchard_plot(modSeabed, group = "StudyID", mod = "SeabedType", xlab = "Hedge's g", transfm = "none", data=dat, trunk.size = 6, branch.size = 2, angle = 45) + 
  scale_fill_manual(values= myColorsSeabed)
anova(modSeabed,btt = c(1:2))

#publication bias analysis using contour enhanced funnel plot
funnel(modSeabed, level=c(90, 95, 99), shade=c("white", "gray55", "gray75"), refline=0)
legend(x = 4.5, y = 0.01, 
       legend = c("p < 0.1", "p < 0.05", "p < 0.01"),
       fill = c("white", "gray55", "gray75"))
title("Contour-Enhanced Funnel Plot (Single moderator model - Seabed type)")


#MMSType
#Do these effects vary with MMS type?
#Hypothesis: Every MMS types have similar effects (all act as AR)
#all responses included, all taxa included. Only grouping is by natural seabed type and by MMS type.
dat1 = dat %>%
  filter(MMSType1!="Shipwreckmixedunspecified") #removing mixed or unspecified shipwrecks

modMMS1 = rma.mv(Hedgesg, 
                 HedgesVar,
                 mod = ~ MMSType1,
                 random = ~1|StudyID/ESID,
                 data = dat1,
                 test = "t",
                 method = "REML", 
                 control=list(optimizer="optim"),
                 dfs="contain",
                 sparse=TRUE)
summary.rma(modMMS1)
orchard_plot(modMMS1, group = "StudyID", mod = "MMSType1", xlab = "Hedge's g", transfm = "none", data=dat1, trunk.size = 6, branch.size = 2, angle = 45) + 
  scale_fill_manual(values= myColorsMMS)
flextable(mod_results(modMMS1, data = dat1, group = "StudyID", mod = "MMSType1")$mod_table)#plots table of estimates and CI
anova(modMMS1,btt = c(1:4)) #All compared F(df1 = 4, df2 = 520) = 4.5362, p-val = 0.0013
anova(modMMS1,btt = c(1,2)) #AR vs shipwreck F(df1 = 2, df2 = 520) = 8.2371, p-val = 0.0003
anova(modMMS1,btt = c(1,3)) #AR vs OG F(df1 = 2, df2 = 520) = 4.9911, p-val = 0.0071
anova(modMMS1,btt = c(1,4)) #AR vs OWF F(df1 = 2, df2 = 520) = 3.8963, p-val = 0.0209
anova(modMMS1,btt = c(2,3)) #Shipwreck vs OG F(df1 = 2, df2 = 520) = 1.8474, p-val = 0.1587
anova(modMMS1,btt = c(2,4)) #Shipwreck vs OWF F(df1 = 2, df2 = 520) = 2.7596, p-val = 0.0642
anova(modMMS1,btt = c(3,4)) #OG vs OWF F(df1 = 2, df2 = 520) = 0.6048, p-val = 0.5466

#publication bias analysis using contour enhanced funnel plot
funnel(modMMS1, level=c(90, 95, 99), shade=c("white", "gray55", "gray75"), refline=0)
legend(x = 4.5, y = 0.01, 
       legend = c("p < 0.1", "p < 0.05", "p < 0.01"),
       fill = c("white", "gray55", "gray75"))
title("Contour-Enhanced Funnel Plot (Single moderator model - MMS type)")

#Taxa
#Do the effects detected in the overall model vary with fish and invertebrates?
#all responses included, all structures included, all seabed types inclued. Only grouping is by taxa
datTaxafiltered = dat %>%
  filter(Taxa!='Combined') #Remove all studies where data on fish and invertebrates were not differenciated

modTaxa = rma.mv(Hedgesg, 
                 HedgesVar,
                 mod = ~ Taxa,
                 random = ~1|StudyID/ESID,
                 data = datTaxafiltered,
                 test = "t",
                 method = "REML", 
                 control=list(optimizer="optim"),
                 dfs="contain",
                 sparse=TRUE)
summary.rma(modTaxa)
anova(modTaxa,btt = c(1:2))

orchard_plot(modTaxa, group = "StudyID", mod = "Taxa", xlab = "Hedge's g", transfm = "none", data=datTaxafiltered, trunk.size = 6, branch.size = 2, angle = 45) + 
  scale_fill_manual(values= myColorsTaxa)
flextable(mod_results(modTaxa, data = datTaxafiltered, group = "StudyID", mod = "Taxa")$mod_table)#plots table of estimates and CI

#publication bias analysis using contour enhanced funnel plot
funnel(modTaxa, level=c(90, 95, 99), shade=c("white", "gray55", "gray75"), refline=0)
legend(x = 4.5, y = 0.01, 
       legend = c("p < 0.1", "p < 0.05", "p < 0.01"),
       fill = c("white", "gray55", "gray75"))
title("Contour-Enhanced Funnel Plot (Single moderator model - Taxa type)")

#Outcome
#Do the effects detected in the overall model vary wbetween ecologicl outcomes (metrics)?
#all taxa included, all structures included, all seabed types inclued. Only grouping is by outcome
modOutcome = rma.mv(Hedgesg, 
                    HedgesVar,
                    mod = ~ Outcome,
                    random = ~1|StudyID/ESID,
                    data = dat,
                    test = "t",
                    method = "REML", 
                    control=list(optimizer="optim"),
                    dfs="contain",
                    sparse=TRUE)
summary.rma(modOutcome)

flextable(mod_results(modOutcome, data = dat, group = "StudyID", mod = "Outcome")$mod_table)#plots table of estimates and CI
anova(modOutcome,btt = c(1:6)) #overall contrasts F(df1 = 6, df2 = 525) = 3.6681, p-val = 0.0014
anova(modOutcome,btt = c(1,3)) #abundance vs biomass F(df1 = 2, df2 = 525) = 9.4796, p-val < .0001
anova(modOutcome,btt = c(1,2)) #abundance vs diversity F(df1 = 2, df2 = 525) = 11.1638, p-val < .0001
anova(modOutcome,btt = c(2,3)) #biomass vs diversity F(df1 = 2, df2 = 525) = 5.3168, p-val = 0.0052
pOutcome <- orchard_plot(modOutcome, group = "StudyID", mod = "Outcome", xlab = "Hedge's g", transfm = "none", data=dat, trunk.size = 6, branch.size = 2, angle = 45)  +  scale_fill_manual(values= myColorsOutcome)

#publication bias analysis using contour enhanced funnel plot
funnel(modOutcome, level=c(90, 95, 99), shade=c("white", "gray55", "gray75"), refline=0)
legend(x = 4.5, y = 0.01, 
       legend = c("p < 0.1", "p < 0.05", "p < 0.01"),
       fill = c("white", "gray55", "gray75"))
title("Contour-Enhanced Funnel Plot (Single moderator model - Outcome type)")


# MMS by Seabed type ------------------------------------------------------
#plotting separately Reef and Benthos
dat1 = dat %>%
  filter(MMSType1!="Shipwreckmixedunspecified")
datBenthos1 = dat1 %>%
  filter(SeabedType!='Reef')
datReef1 = dat1 %>%
  filter(SeabedType!='Benthos')

modMMSBenthos = rma.mv(Hedgesg, 
                       HedgesVar,
                       mod = ~ MMSType1,
                       random = ~1|StudyID/ESID,
                       data = datBenthos1,
                       test = "t",
                       method = "REML", 
                       control=list(optimizer="optim"),
                       dfs="contain",
                       sparse=TRUE)
summary.rma(modMMSBenthos)
plotMMSBenthos <- orchard_plot(modMMSBenthos, group = "StudyID", mod = "MMSType1", xlab = "Hedge's g", transfm = "none", data=datBenthos1, trunk.size = 6, branch.size = 2, angle = 90, legend.pos = "bottom.left", k=FALSE) + theme(legend.direction = "horizontal") + scale_fill_manual(values= myColorsMMS) + scale_y_continuous(limits = c(-10, 10))
plotMMSBenthos
flextable(mod_results(modMMSBenthos, data = datBenthos1, group = "StudyID", mod = "MMSType1")$mod_table)#plots table of estimates and CI
anova(modMMSBenthos,btt = c(1:4)) #All compared F(df1 = 4, df2 = 190) = 6.4049, p-val < .0001
anova(modMMSBenthos,btt = c(1,2)) #AR vs shipwreck F(df1 = 2, df2 = 190) = 11.1924, p-val < .0001
anova(modMMSBenthos,btt = c(1,3)) #AR vs OG F(df1 = 2, df2 = 190) = 9.3690, p-val = 0.0001
anova(modMMSBenthos,btt = c(1,4)) #AR vs OWF F(df1 = 2, df2 = 190) = 7.4447, p-val = 0.0008
anova(modMMSBenthos,btt = c(2,3)) #Shipwreck vs OG F(df1 = 2, df2 = 190) = 0.7222, p-val = 0.4870
anova(modMMSBenthos,btt = c(2,4)) #Shipwreck vs OWF F(df1 = 2, df2 = 190) = 2.5557, p-val = 0.0803
anova(modMMSBenthos,btt = c(3,4)) #OG vs OWF F(df1 = 2, df2 = 190) = 1.8996, p-val = 0.1525

#publication bias analysis using contour enhanced funnel plot
funnel(modMMSBenthos, level=c(90, 95, 99), shade=c("white", "gray55", "gray75"), refline=0)
legend(x = 4.5, y = 0.01, 
       legend = c("p < 0.1", "p < 0.05", "p < 0.01"),
       fill = c("white", "gray55", "gray75"))
title("Contour-Enhanced Funnel Plot (Single moderator model - MMS type - sedimentary habitat)")

modMMSReef = rma.mv(Hedgesg, 
                    HedgesVar,
                    mod = ~ MMSType1,
                    random = ~1|StudyID/ESID,
                    data = datReef1,
                    test = "t",
                    method = "REML", 
                    control=list(optimizer="optim"),
                    dfs="contain",
                    sparse=TRUE)
summary.rma(modMMSReef)
plotMMSReef <- orchard_plot(modMMSReef, group = "StudyID", mod = "MMSType1", xlab = "Hedge's g", transfm = "none", data=datReef1, trunk.size = 6, branch.size = 2, angle = 90, legend.pos = "bottom.left", k=FALSE) + theme(legend.direction = "horizontal") + scale_fill_manual(values= myColorsMMS) + scale_y_continuous(limits = c(-10, 10)) # +annotate(geom="text", x= 0.7, y= 10, label= paste0("italic(I)^{2} == ", round(i2_modMMS[1])), color="black", parse = TRUE, size = 5) +
plotMMSReef
flextable(mod_results(modMMSReef, data = datReef1, group = "StudyID", mod = "MMSType1")$mod_table)#plots table of estimates and CI
anova(modMMSReef,btt = c(1:4)) #All compared F(df1 = 4, df2 = 55) = 2.1192, p-val = 0.0907
anova(modMMSReef,btt = c(1,2)) #AR vs shipwreck F(df1 = 2, df2 = 55) = 4.1172, p-val = 0.0216
anova(modMMSReef,btt = c(1,3)) #AR vs OG F(df1 = 2, df2 = 55) = 1.1578, p-val = 0.3217
anova(modMMSReef,btt = c(1,4)) #AR vs OWF F(df1 = 2, df2 = 55) = 1.0445, p-val = 0.3587
anova(modMMSReef,btt = c(2,3)) #Shipwreck vs OG F(df1 = 2, df2 = 55) = 2.3490, p-val = 0.1050
anova(modMMSReef,btt = c(2,4)) #Shipwreck vs OWF F(df1 = 2, df2 = 55) = 2.4576, p-val = 0.0950
anova(modMMSReef,btt = c(3,4)) #OG vs OWF F(df1 = 2, df2 = 55) = 0.1100, p-val = 0.8961

#publication bias analysis using contour enhanced funnel plot
funnel(modMMSReef, level=c(90, 95, 99), shade=c("white", "gray55", "gray75"), refline=0)
legend(x = 4.5, y = 0.01, 
       legend = c("p < 0.1", "p < 0.05", "p < 0.01"),
       fill = c("white", "gray55", "gray75"))
title("Contour-Enhanced Funnel Plot (Single moderator model - MMS type - natural reef )")

grid.arrange(plotMMSBenthos,plotMMSReef)

# Most complex model (multi-moderator) ----------------------------------------------------------------
#testing interaction model and additive model
#interaction model
mod1 = rma.mv(Hedgesg, 
              HedgesSE, 
              mod = ~ (SeabedType * MMSType * Taxa * Outcome), 
              random = ~ 1 | StudyID/ESID, #random can equally be StudyID or Reference_short. We are specifying here that we need a three-level meta-analysis, with effect sizes nested within study ID.
              data = datTaxafiltered,
              test = "t",
              method = "REML",
              control=list(optimizer="optim"),
              dfs="contain",
              sparse=TRUE)
summary.rma(mod1)

#additive model
mod11 = rma.mv(Hedgesg, 
               HedgesSE, 
               mod = ~ SeabedType + MMSType + Taxa + Outcome, 
               random = ~ 1 | StudyID/ESID,
               data = datTaxafiltered,
               test = "t",
               method = "REML",
               control=list(optimizer="optim"),
               dfs="contain",
               sparse=TRUE)
summary.rma(mod11)
anova(mod11,btt = c(1:12))
anova(mod1, mod11, refit=TRUE)#additive has a better AIC value.

#Retaining the additive model
# model 1. 
#three-level additive model
  datTaxafiltered1 = dat1 %>%
  filter(Taxa!='Combined')

mod1 = rma.mv(Hedgesg, 
               HedgesVar, 
               mod = ~ SeabedType + MMSType1 + Taxa + Outcome, 
               random = ~ 1 | StudyID/ESID,
               data = datTaxafiltered1,
               test = "t",
               method = "REML",
               control=list(optimizer="optim"),
               dfs="contain",
               sparse=TRUE)
summary.rma(mod1)
anova(mod1,btt = c(1:12))

#publication bias analysis using contour enhanced funnel plot
funnel(mod1, level=c(90, 95, 99), shade=c("white", "gray55", "gray75"), refline=0)
legend(x = 4.5, y = 0.01, 
       legend = c("p < 0.1", "p < 0.05", "p < 0.01"),
       fill = c("white", "gray55", "gray75"))
title("Contour-Enhanced Funnel Plot (Complex (full) Multi-moderator model)")

  


#plotting separately Reef and Benthos
datBenthos = datTaxafiltered1 %>%
  filter(SeabedType!='Reef')
datReef = datTaxafiltered1 %>%
  filter(SeabedType!='Benthos')

#Abundance
datBenthosAbundance = datBenthos %>%
  filter(Outcome=="Abundance")
modBenthosAbund = rma.mv(Hedgesg, 
                          HedgesVar, 
                          mods = ~ MMSType1 + Taxa,
                          random = list(~1|StudyID/ESID),
                          data = datBenthosAbundance,
                          method = "REML",
                          sparse=TRUE)
summary.rma(modBenthosAbund)
mod_results(modBenthosAbund, data = datBenthosAbundance, group = "StudyID", mod = "MMSType1", by = "Taxa")
flextable(mod_results(modBenthosAbund, data = datBenthosAbundance, group = "StudyID", mod = "MMSType1", by = "Taxa")$mod_table)
plotBenthosAbund <- orchard_plot(modBenthosAbund, mod = "MMSType1",  by = "Taxa", group = "StudyID", xlab = "Hedge's g", transfm = "none", data=datBenthosAbundance, trunk.size = 6, branch.size = 2, angle = 45, legend.pos = "bottom.left", k=TRUE) + theme(legend.direction = "horizontal") + 
  scale_fill_manual(values= myColorsMMS)+ scale_y_continuous(limits = c(-10, 10)) 
plotBenthosAbund 


datReefAbundance = datReef %>%
  filter(Outcome=="Abundance")
modReefAbund = rma.mv(Hedgesg, 
                       HedgesVar, 
                       mods = ~ MMSType1 + Taxa,
                       random = list(~1|StudyID/ESID),
                       data = datReefAbundance,
                       method = "REML",
                       sparse=TRUE)
summary.rma(modReefAbund)
mod_results(modReefAbund, data = datReefAbundance, group = "StudyID", mod = "MMSType1", by = "Taxa")
flextable(mod_results(modReefAbund, data = datReefAbundance, group = "StudyID", mod = "MMSType1", by = "Taxa")$mod_table)
plotReefAbund <- orchard_plot(modReefAbund, mod = "MMSType1",  by = "Taxa", group = "StudyID", xlab = "Hedge's g", transfm = "none", data=datReefAbundance, trunk.size = 6, branch.size = 2, angle = 45, legend.pos = "bottom.left", k=TRUE) + theme(legend.direction = "horizontal") + scale_fill_manual(values= myColorsMMS) + scale_y_continuous(limits = c(-10, 10)) 
plotReefAbund 

grid.arrange(plotBenthosAbund,plotReefAbund) 

#Biomass
datBenthosBiomass = datBenthos %>%
  filter(Outcome=="Biomass")
modBenthosBio = rma.mv(Hedgesg, 
                        HedgesVar, 
                        mods = ~ MMSType1 + Taxa,
                        random = list(~1|StudyID/ESID),
                        data = datBenthosBiomass,
                        method = "REML",
                        sparse=TRUE)
summary.rma(modBenthosBio)
mod_results(modBenthosBio, data = datBenthosBiomass, group = "StudyID", mod = "MMSType1", by = "Taxa")
flextable(mod_results(modBenthosBio, data = datBenthosBiomass, group = "StudyID", mod = "MMSType1", by = "Taxa")$mod_table)
plotBenthosBio <- orchard_plot(modBenthosBio, mod = "MMSType1",  by = "Taxa", group = "StudyID", xlab = "Hedge's g", transfm = "none", data=datBenthosBiomass, trunk.size = 6, branch.size = 2, angle = 45, legend = "none", k=TRUE) + theme(legend.direction = "horizontal")  + scale_x_discrete(drop = FALSE) + scale_fill_manual(values= myColorsMMS2)+ scale_y_continuous(limits = c(-10, 10)) 
plotBenthosBio 
myColorsMMS2 <- c("#893BED","#EED81B","#7BE616")

datReefBiomass = datReef %>%
  filter(Outcome=="Biomass")
modReefBio = rma.mv(Hedgesg, 
                    HedgesVar, 
                     mods = ~ MMSType1 + Taxa,
                     random = list(~1|StudyID/ESID),
                     data = datReefBiomass,
                     method = "REML",
                     sparse=TRUE)
summary.rma(modReefBio)
mod_results(modReefBio, data = datReefBiomass, group = "StudyID", mod = "MMSType1", by = "Taxa")
flextable(mod_results(modReefBio, data = datReefBiomass, group = "StudyID", mod = "MMSType1", by = "Taxa")$mod_table)
plotReefBio <- orchard_plot(modReefBio, mod = "MMSType1",  by = "Taxa", group = "StudyID", xlab = "Hedge's g", transfm = "none", data=datReefBiomass, trunk.size = 6, branch.size = 2, angle = 45, legend.pos = "bottom.left", k=TRUE) + theme(legend.direction = "horizontal") + scale_fill_manual(values= myColorsMMS) + scale_y_continuous(limits = c(-10, 10)) 
plotReefBio 

grid.arrange(plotBenthosBio,plotReefBio)

#Diversity
datBenthosDiversity = datBenthos %>%
  filter(Outcome=="Diversity")
modBenthosBDiv = rma.mv(Hedgesg, 
                         HedgesVar, 
                         mods = ~ MMSType1 + Taxa,
                         random = list(~1|StudyID/ESID),
                         data = datBenthosDiversity,
                         method = "REML",
                         sparse=TRUE)
summary.rma(modBenthosBDiv)
mod_results(modBenthosBDiv, data = datBenthosDiversity, group = "StudyID", mod = "MMSType1", by = "Taxa")
flextable(mod_results(modBenthosBDiv, data = datBenthosDiversity, group = "StudyID", mod = "MMSType1", by = "Taxa")$mod_table)
plotBenthosDiv <- orchard_plot(modBenthosBDiv, mod = "MMSType1",  by = "Taxa", group = "StudyID", xlab = "Hedge's g", transfm = "none", data=datBenthosDiversity, trunk.size = 6, branch.size = 2, angle = 45, legend.pos = "bottom.left", k=TRUE) + theme(legend.direction = "horizontal")  + scale_x_discrete(drop = FALSE) + scale_fill_manual(values= myColorsMMS)+ scale_y_continuous(limits = c(-10, 10)) 
plotBenthosDiv 


datReefDiversity = datReef %>%
  filter(Outcome=="Diversity")
modReefDiv = rma.mv(Hedgesg, 
                     HedgesVar, 
                     mods = ~ MMSType1 + Taxa,
                     random = list(~1|StudyID/ESID),
                     data = datReefDiversity,
                     method = "REML",
                     sparse=TRUE)
summary.rma(modReefDiv)
mod_results(modReefDiv, data = datReefDiversity, group = "StudyID", mod = "MMSType1", by = "Taxa")
flextable(mod_results(modReefDiv, data = datReefDiversity, group = "StudyID", mod = "MMSType1", by = "Taxa")$mod_table)
plotReefDiv <- orchard_plot(modReefDiv, mod = "MMSType1",  by = "Taxa", group = "StudyID", xlab = "Hedge's g", transfm = "none", data=datReefDiversity, trunk.size = 6, branch.size = 2, angle = 45, legend.pos = "none", k=TRUE) + theme(legend.direction = "horizontal") + scale_fill_manual(values= myColorsMMS3) + scale_y_continuous(limits = c(-10, 10)) 
plotReefDiv 
myColorsMMS3 <- c("#893BED", "#7A4541","#7BE616") #purple brown green


grid.arrange(plotBenthosDiv,plotReefDiv)

#publication bias analysis
funnel(modBenthosAbund, level=c(90, 95, 99), shade=c("white", "gray55", "gray75"), refline=0)
legend(x = 2.5, y = 0.01, 
       legend = c("p < 0.1", "p < 0.05", "p < 0.01"),
       fill = c("white", "gray55", "gray75"))
title("Contour-Enhanced Funnel Plot (Complex model - abundance sedimentary)")
funnel(modReefAbund, level=c(90, 95, 99), shade=c("white", "gray55", "gray75"), refline=0)
legend(x = 3.5, y = 0.01, 
       legend = c("p < 0.1", "p < 0.05", "p < 0.01"),
       fill = c("white", "gray55", "gray75"))
title("Contour-Enhanced Funnel Plot (Complex model - abundance reef)")
funnel(modBenthosBio, level=c(90, 95, 99), shade=c("white", "gray55", "gray75"), refline=0)
legend(x = 2.5, y = 0.01, 
       legend = c("p < 0.1", "p < 0.05", "p < 0.01"),
       fill = c("white", "gray55", "gray75"))
title("Contour-Enhanced Funnel Plot (Complex model - biomass sedimentary)")
funnel(modReefBio, level=c(90, 95, 99), shade=c("white", "gray55", "gray75"), refline=0)
legend(x = 3.5, y = 0.01, 
       legend = c("p < 0.1", "p < 0.05", "p < 0.01"),
       fill = c("white", "gray55", "gray75"))
title("Contour-Enhanced Funnel Plot (Complex model - biomass reef)")
funnel(modBenthosBDiv, level=c(90, 95, 99), shade=c("white", "gray55", "gray75"), refline=0)
legend(x = 2.5, y = 0.01, 
       legend = c("p < 0.1", "p < 0.05", "p < 0.01"),
       fill = c("white", "gray55", "gray75"))
title("Contour-Enhanced Funnel Plot (Complex model - diversity sedimentary)")
funnel(modReefDiv, level=c(90, 95, 99), shade=c("white", "gray55", "gray75"), refline=0)
legend(x = 3.5, y = 0.01, 
       legend = c("p < 0.1", "p < 0.05", "p < 0.01"),
       fill = c("white", "gray55", "gray75"))
title("Contour-Enhanced Funnel Plot (Complex model - diversity reef)")
