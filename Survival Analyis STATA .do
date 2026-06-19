****Nowi project


cd "/Users/stephenkerr/Downloads" // cd means change directory, and you want to change this to be the directory (folder) on the hard drive where you have your data

use nowi.dta, replace

/*

*these are commands we used to clean up the data
import excel "/Users/stephenkerr/Downloads/March 4  2025 Data Analysis .xlsx", sheet("HCC") firstrow case(lower) clear
gen newdx_date = date(firstdiagnosis, "DMY")
format newdx_date %td
gen survival_yrs = (lastvisit-newdx_date)/365.25
format survival_yrs %9.1f
save nowi.dta, replace
*/

stset survival_yrs, id(id) failure(hsdstatus==1)
list id newdx_date lastvisit survival_yrs if survival_yrs == . | survival_yrs <= 0 // check these people's data

sts graph, risktable ytitle("Survival probability") xtitle("Years since diagnosis") // overall survival curve

sts graph, by(hcctype) risktable tmax (10) ytitle("Survival probability") xtitle("Years since diagnosis")(, labels("CC+CT" "TT"))

 (, labels("Factors" "Control" "Treatment"))tmax(12) ytitle("Survival probability") xtitle("Months since diagnosis") xlabel(0(1)12) legend(order(1 "Viral HCC" 2 "MASLD")) saving(bytype, replace)
sts graph, risktable(, labels("Months" "Control" "Treatment"))


risktable tmax (10)(, title("Number at Risk"))(, labels("CC+CG" "GG"))
stsum, by(hcctype) // summarise the survival time data

sts graph, by(hcctype) risktable(,order(1 "Viral HCC" 2 "MASLD")) tmax(10) ///
legend(order(1 "Viral HCC" 2 "MASLD")) ///
addplot((pci 0.5 0 0.5 4.98 0.5 4.98 0 4.98, lcolor(stc2%80) lpattern(dash) mcolor(stc2%80))) ///
ytitle("Survival probability") ///
xtitle("years since diagnosis") xlabel(0(1)10) 
 
 
stcox i.hcctype

stcox i.hcctype i.sex i.extrahepatic i.childpughscore pnpla1ggvscccg tm6sf2ttvsccct hsdaaagvsgg
coefplot, keep(pnpla1ggvscccg tm6sf2ttvsccct hsdaaagvsgg ) xline(1, lpatt(dash) lcol(red%50)) eform xscale(log) saving(plot1, replace)

Find Missing Data
list if _t <= _t0
replace _t = 0.1 if _t <= _t0

coefplot pnpla1ggvscccg tm6sf2ttvsccct hsdaaagvsgg

stset survivalmonths, failure(hccstatus)
en survival_yrs = (lagen survival_yrs = (lastvisit-firstdiagnosis)/365.25
(1 missing value generated)

. format survival_yrs %9.1f

. stset survival_yrs, id(id) failure(hsdstatus==1)

stvisit-firstdiagnosis)/365.25

. format survival_yrs %9.1f

. stset survival_yrs,failure(hsdstatus)
 stset survival_yrs,failure(hsdstatus==1)
 replace _t = 0.1 if _t <= _t0
 gen survival_yrs = (lagen survival_yrs = (lastvisit-firstdiagnosis)/365.25
(1 missing value generated)
