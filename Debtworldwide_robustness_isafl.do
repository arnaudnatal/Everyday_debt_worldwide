*-------------------------
cls
*Arnaud NATAL
*arnaud.natal@ifpindia.org
*September 12, 2025
*-----
* Global estimate of household debt to make ends meet
*-----
cd"C:\Users\Arnaud\Documents\MEGA\Research\Ongoing_Debtworldwide\Analysis"
*-------------------------





****************************************
* Import & world pop
****************************************

********** Import
import excel "Debtworldwide.xlsx", sheet("ISAFL") firstrow clear
drop if country==""

********** Pop ?
* N/A			2,367,841
* North		1,093,504,256
* South		6,960,046,592
* Total		8,055,918,689

* 
drop notborrowtomakeendmeet
rename borrowtomakeendmeet shareendmeed


****************************************
* END







****************************************
* Share estimated
****************************************
* Global
preserve
egen ss=sum(indiv_shareworld)
egen pp=sum(indiv_pop)
ta ss

gen sp=.
replace sp=pp*100/8055918689
ta sp
restore


* North South
preserve
bys area: egen ss=sum(indiv_shareworld)
bys area: egen pp=sum(indiv_pop)
ta ss area
 
gen sp=.
replace sp=pp*100/1093504256 if area=="North"
replace sp=pp*100/6960046592 if area=="South"
ta sp area
restore
****************************************
* END








****************************************
* Global estimates
****************************************

egen worldpopulation=sum(indiv_pop)
format %12.0g worldpopulation

********** ISAFL
gen scountry=shareendmeed
*
gen share=scountry*indiv_shareworld
egen s_share=sum(share) if share!=.
egen s_pop=sum(indiv_shareworld) if share!=.
gen ISAFL=s_share/s_pop
rename s_pop ISAFL_SHAREPOP
drop scountry share s_share




********** Save
preserve
keep ISAFL_SHAREPOP ISAFL
foreach x in ISAFL_SHAREPOP ISAFL {
egen `x'2=max(`x')
drop `x'
rename `x'2 `x'
}
duplicates drop
gen cat="Global"
order cat, first
save"_tempglobal", replace
restore
drop ISAFL_SHAREPOP ISAFL

****************************************
* END








****************************************
* Global North
****************************************

preserve
keep if area=="North"
egen poparea=sum(indiv_pop)
gen share_poparea=indiv_pop/poparea


********** ISAFL
gen scountry=shareendmeed
*
gen share=scountry*indiv_shareworld
egen s_share=sum(share) if share!=.
egen s_pop=sum(indiv_shareworld) if share!=.
gen ISAFL=s_share/s_pop
rename s_pop ISAFL_SHAREPOP
drop scountry share s_share

********** Save
keep ISAFL_SHAREPOP ISAFL
foreach x in ISAFL_SHAREPOP ISAFL {
egen `x'2=max(`x')
drop `x'
rename `x'2 `x'
}
*replace ISAFL_SHAREPOP=ISAFL_SHAREPOP*100
duplicates drop
gen cat="North"
order cat, first
save"_tempnorth", replace
restore
****************************************
* END





****************************************
* Global South
****************************************

preserve
keep if area=="South"
egen poparea=sum(indiv_pop)
gen share_poparea=indiv_pop/poparea


********** ISAFL
gen scountry=shareendmeed
*
gen share=scountry*indiv_shareworld
egen s_share=sum(share) if share!=.
egen s_pop=sum(indiv_shareworld) if share!=.
gen ISAFL=s_share/s_pop
rename s_pop ISAFL_SHAREPOP
drop scountry share s_share


********** Save
keep ISAFL_SHAREPOP ISAFL
foreach x in ISAFL_SHAREPOP ISAFL {
egen `x'2=max(`x')
drop `x'
rename `x'2 `x'
}
*replace ISAFL_SHAREPOP=ISAFL_SHAREPOP*100
duplicates drop
gen cat="South"
order cat, first
save"_tempsouth", replace
restore
****************************************
* END







****************************************
* Exports
****************************************
use"_tempglobal", clear

append using "_tempnorth"
append using "_tempsouth"

foreach x in ISAFL ISAFL_SHAREPOP  {
replace `x'=round(`x',0.01)
}
*
foreach x in ISAFL {
gen `x'_POP=.
replace `x'_POP=(`x'_SHAREPOP/100)*(`x'/100)*8055918689 if cat=="Global"
replace `x'_POP=(`x'_SHAREPOP/100)*(`x'/100)*1093504256 if cat=="North"
replace `x'_POP=(`x'_SHAREPOP/100)*(`x'/100)*6960046592 if cat=="South"
format %12.0g `x'_POP
}

*
*North	1093504256
*South	6960046592
*Total	8055918689


order cat ///
ISAFL_SHAREPOP ISAFL ISAFL_POP ///
*
export excel using "Estimates.xlsx", firstrow(variables) replace
erase "_tempglobal.dta"
erase "_tempnorth.dta"
erase "_tempsouth.dta"

****************************************
* END
