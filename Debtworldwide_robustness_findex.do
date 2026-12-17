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
import excel "Debtworldwide.xlsx", sheet("Pop") firstrow clear
drop if country==""
save"_temppop", replace
*
import excel "Debtworldwide.xlsx", sheet("Data") firstrow clear
drop if country==""
merge 1:1 country using "_temppop"
keep if _merge==3
drop _merge
order country area indiv_pop indiv_date indiv_shareworld hh_pop hh_size hh_nb hh_year
*

********** Pop ?
bys area: egen _temp=sum(indiv_pop)
* N/A			2,367,841
* North		1,093,504,256
* South		6,960,046,592
* Total		8,055,918,689
drop _temp
drop if area==""


save"data.dta", replace
use"data.dta", clear

********** HH to indiv
* Certaines stats sont à l'échelle des ménages, donc je fais l'hyp qu'il y a deux adultes endettés par ménage
gen v1=(m2_stat/100)*hh_nb if m2_level=="household"
gen v2=v1*2
format %12.0g v2
gen v3=(v2/indiv_pop)*100
rename v3 m2_statHH
order m2_statHH, after(m2_stat)
drop v1 v2

********** Data are already underestimated, especially in dvping countries where informal debt is under reported. We choose to select the highest estimation between m1 and m2
*br country indiv_shareworld m1_stat m2_stat m2_statHH m2_level if m2_stat!=.
replace m2_statHH=. if m2_statHH!=. & m2_statHH<m1_stat
replace m2_statHH=. if m2_stat!=. & m2_stat<m1_stat
* Only impact China and Turkey

****************************************
* END






****************************************
* Share estimated 
****************************************
***** Findex 2021
* Global
preserve
keep if m1_stat!=.
egen ss=sum(indiv_shareworld)
ta ss
restore
* North South
preserve
keep if m1_stat!=.
bys area: egen pp=sum(indiv_pop)
gen sp=.
replace sp=pp*100/1093504256 if area=="North"
replace sp=pp*100/6960046592 if area=="South"
ta sp area
restore

***** Findex 2024
* Global
preserve
keep if m1b_stat!=.
egen ss=sum(indiv_shareworld)
ta ss
restore
* North South
preserve
keep if m1_stat!=.
bys area: egen pp=sum(indiv_pop)
gen sp=.
replace sp=pp*100/1093504256 if area=="North"
replace sp=pp*100/6960046592 if area=="South"
ta sp area
restore

***** Both
* Global
preserve
gen scountry=.
replace scountry=m1b_stat if m1b_stat!=. & m1b_stat!=0 & scountry==.
replace scountry=m1_stat if m1_stat!=. & scountry==.
keep if scountry!=.
egen ss=sum(indiv_shareworld)
ta ss
restore
* North South
preserve
keep if m1_stat!=.
bys area: egen pp=sum(indiv_pop)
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


********** Both
gen scountry=.
replace scountry=m1b_stat if m1b_stat!=. & m1b_stat!=0 & scountry==.
replace scountry=m1_stat if m1_stat!=. & scountry==.
*
gen share=scountry*indiv_shareworld
egen s_share=sum(share) if share!=.
egen s_pop=sum(indiv_shareworld) if share!=.
gen BOTH=s_share/s_pop
rename s_pop BOTH_SHAREPOP
drop scountry share s_share


********** Findex 2021
gen scountry=.
replace scountry=m1_stat if m1_stat!=. & scountry==.
*
gen share=scountry*indiv_shareworld
egen s_share=sum(share) if share!=.
egen s_pop=sum(indiv_shareworld) if share!=.
gen FINDEX2021=s_share/s_pop
rename s_pop FINDEX2021_SHAREPOP
drop scountry share s_share


********** Findex 2024
gen scountry=.
replace scountry=m1b_stat if m1b_stat!=. & scountry==.
*
gen share=scountry*indiv_shareworld
egen s_share=sum(share) if share!=.
egen s_pop=sum(indiv_shareworld) if share!=.
gen FINDEX2024=s_share/s_pop
rename s_pop FINDEX2024_SHAREPOP
drop scountry share s_share




********** Save
preserve
keep BOTH BOTH_SHAREPOP FINDEX2021 FINDEX2021_SHAREPOP FINDEX2024 FINDEX2024_SHAREPOP
foreach x in BOTH BOTH_SHAREPOP FINDEX2021 FINDEX2021_SHAREPOP FINDEX2024 FINDEX2024_SHAREPOP {
egen `x'2=max(`x')
drop `x'
rename `x'2 `x'
}
duplicates drop
gen cat="Global"
order cat, first
save"_tempglobal", replace
restore
drop BOTH BOTH_SHAREPOP FINDEX2021 FINDEX2021_SHAREPOP FINDEX2024 FINDEX2024_SHAREPOP
****************************************
* END





****************************************
* Global North
****************************************

preserve
keep if area=="North"
egen poparea=sum(indiv_pop)
gen share_poparea=indiv_pop/poparea


********** Both
gen scountry=.
replace scountry=m1b_stat if m1b_stat!=. & m1b_stat!=0 & scountry==.
replace scountry=m1_stat if m1_stat!=. & scountry==.
*
gen share=scountry*indiv_shareworld
egen s_share=sum(share) if share!=.
egen s_pop=sum(indiv_shareworld) if share!=.
gen BOTH=s_share/s_pop
rename s_pop BOTH_SHAREPOP
drop scountry share s_share


********** Findex 2021
gen scountry=.
replace scountry=m1_stat if m1_stat!=. & scountry==.
*
gen share=scountry*indiv_shareworld
egen s_share=sum(share) if share!=.
egen s_pop=sum(indiv_shareworld) if share!=.
gen FINDEX2021=s_share/s_pop
rename s_pop FINDEX2021_SHAREPOP
drop scountry share s_share


********** Findex 2024
gen scountry=.
replace scountry=m1b_stat if m1b_stat!=. & scountry==.
*
gen share=scountry*indiv_shareworld
egen s_share=sum(share) if share!=.
egen s_pop=sum(indiv_shareworld) if share!=.
gen FINDEX2024=s_share/s_pop
rename s_pop FINDEX2024_SHAREPOP
drop scountry share s_share




********** Save
keep BOTH BOTH_SHAREPOP FINDEX2021 FINDEX2021_SHAREPOP FINDEX2024 FINDEX2024_SHAREPOP
foreach x in BOTH BOTH_SHAREPOP FINDEX2021 FINDEX2021_SHAREPOP FINDEX2024 FINDEX2024_SHAREPOP {
egen `x'2=max(`x')
drop `x'
rename `x'2 `x'
}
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


********** Both
gen scountry=.
replace scountry=m1b_stat if m1b_stat!=. & m1b_stat!=0 & scountry==.
replace scountry=m1_stat if m1_stat!=. & scountry==.
*
gen share=scountry*indiv_shareworld
egen s_share=sum(share) if share!=.
egen s_pop=sum(indiv_shareworld) if share!=.
gen BOTH=s_share/s_pop
rename s_pop BOTH_SHAREPOP
drop scountry share s_share


********** Findex 2021
gen scountry=.
replace scountry=m1_stat if m1_stat!=. & scountry==.
*
gen share=scountry*indiv_shareworld
egen s_share=sum(share) if share!=.
egen s_pop=sum(indiv_shareworld) if share!=.
gen FINDEX2021=s_share/s_pop
rename s_pop FINDEX2021_SHAREPOP
drop scountry share s_share


********** Findex 2024
gen scountry=.
replace scountry=m1b_stat if m1b_stat!=. & scountry==.
*
gen share=scountry*indiv_shareworld
egen s_share=sum(share) if share!=.
egen s_pop=sum(indiv_shareworld) if share!=.
gen FINDEX2024=s_share/s_pop
rename s_pop FINDEX2024_SHAREPOP
drop scountry share s_share




********** Save
keep BOTH BOTH_SHAREPOP FINDEX2021 FINDEX2021_SHAREPOP FINDEX2024 FINDEX2024_SHAREPOP
foreach x in BOTH BOTH_SHAREPOP FINDEX2021 FINDEX2021_SHAREPOP FINDEX2024 FINDEX2024_SHAREPOP {
egen `x'2=max(`x')
drop `x'
rename `x'2 `x'
}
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

foreach x in BOTH BOTH_SHAREPOP FINDEX2021 FINDEX2021_SHAREPOP FINDEX2024 FINDEX2024_SHAREPOP {
replace `x'=round(`x',0.01)
}
*
foreach x in BOTH FINDEX2021 FINDEX2024 {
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
BOTH_SHAREPOP BOTH BOTH_POP ///
FINDEX2021_SHAREPOP FINDEX2021 FINDEX2021_POP ///
FINDEX2024_SHAREPOP FINDEX2024 FINDEX2024_POP

*
export excel using "Estimates.xlsx", firstrow(variables) replace
erase "_tempglobal.dta"
erase "_tempnorth.dta"
erase "_tempsouth.dta"
erase "_temppop.dta"

****************************************
* END
