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
* Global estimates
****************************************

egen worldpopulation=sum(indiv_pop)
format %12.0g worldpopulation

********** Poverty
gen scountry=.
replace scountry=m4_stat if m4_stat!=.
*
gen share=scountry*indiv_shareworld
egen s_share=sum(share) if share!=.
egen s_pop=sum(indiv_shareworld) if share!=.
gen POVERTY=s_share/s_pop
rename s_pop POVERTY_SHAREPOP
drop scountry share s_share


********** Social protection
gen scountry=.
replace scountry=m5_stat if m5_stat!=. & m4_stat!=.
*
gen share=scountry*indiv_shareworld
egen s_share=sum(share) if share!=.
egen s_pop=sum(indiv_shareworld) if share!=.
gen SOCPROT=s_share/s_pop
rename s_pop SOCPROT_SHAREPOP
drop scountry share s_share


********** Debt
gen scountry=.
replace scountry=m2_statHH if m2_statHH!=. & scountry==. & m4_stat!=.
replace scountry=m2_stat if m2_stat!=. & m2_level=="individual" & scountry==. & m4_stat!=.
replace scountry=m1_stat if m1_stat!=. & scountry==. & m4_stat!=.
*
gen share=scountry*indiv_shareworld
egen s_share=sum(share) if share!=.
egen s_pop=sum(indiv_shareworld) if share!=.
gen INFDEBT=s_share/s_pop
rename s_pop INFDEBT_SHAREPOP
drop scountry share s_share


********** Save
preserve
keep INFDEBT INFDEBT_SHAREPOP POVERTY POVERTY_SHAREPOP SOCPROT SOCPROT_SHAREPOP
foreach x in INFDEBT INFDEBT_SHAREPOP POVERTY POVERTY_SHAREPOP SOCPROT SOCPROT_SHAREPOP {
egen `x'2=max(`x')
drop `x'
rename `x'2 `x'
}
duplicates drop
gen cat="Global"
order cat, first
save"_tempglobal", replace
restore
drop INFDEBT POVERTY INFDEBT_SHAREPOP POVERTY_SHAREPOP SOCPROT SOCPROT_SHAREPOP
****************************************
* END








****************************************
* Global North
****************************************

preserve
keep if area=="North"
egen poparea=sum(indiv_pop)
gen share_poparea=indiv_pop/poparea


********** Poverty
gen scountry=.
replace scountry=m4_stat if m4_stat!=.
*
gen share=scountry*share_poparea
egen s_share=sum(share) if share!=.
egen s_pop=sum(share_poparea) if share!=.
gen POVERTY=s_share/s_pop
rename s_pop POVERTY_SHAREPOP
drop scountry share s_share


********** Social protection
gen scountry=.
replace scountry=m5_stat if m5_stat!=. & m4_stat!=.
*
gen share=scountry*share_poparea
egen s_share=sum(share) if share!=.
egen s_pop=sum(share_poparea) if share!=.
gen SOCPROT=s_share/s_pop
rename s_pop SOCPROT_SHAREPOP
drop scountry share s_share


********** Debt
*order country share_poparea m1_stat m2_stat m2_statHH
*sort m2_stat
gen scountry=.
*
replace scountry=m2_statHH if m2_statHH!=. & scountry==. & m4_stat!=.
replace scountry=m2_stat if m2_stat!=. & m2_level=="individual" & scountry==. & m4_stat!=.
replace scountry=m1_stat if m1_stat!=. & scountry==. & m4_stat!=.
*
gen share=scountry*share_poparea
egen s_share=sum(share) if share!=.
egen s_pop=sum(share_poparea) if share!=.
gen INFDEBT=s_share/s_pop
rename s_pop INFDEBT_SHAREPOP
drop scountry share s_share


********** Save
keep INFDEBT INFDEBT_SHAREPOP POVERTY POVERTY_SHAREPOP SOCPROT SOCPROT_SHAREPOP
foreach x in INFDEBT INFDEBT_SHAREPOP POVERTY POVERTY_SHAREPOP SOCPROT SOCPROT_SHAREPOP {
egen `x'2=max(`x')
drop `x'
rename `x'2 `x'
}
replace INFDEBT_SHAREPOP=INFDEBT_SHAREPOP*100
replace POVERTY_SHAREPOP=POVERTY_SHAREPOP*100
replace SOCPROT_SHAREPOP=SOCPROT_SHAREPOP*100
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


********** Poverty
gen scountry=.
replace scountry=m4_stat if m4_stat!=.
*
gen share=scountry*share_poparea
egen s_share=sum(share) if share!=.
egen s_pop=sum(share_poparea) if share!=.
gen POVERTY=s_share/s_pop
rename s_pop POVERTY_SHAREPOP
drop scountry share s_share


********** Social protection
gen scountry=.
replace scountry=m5_stat if m5_stat!=. & m4_stat!=.
*
gen share=scountry*share_poparea
egen s_share=sum(share) if share!=.
egen s_pop=sum(share_poparea) if share!=.
gen SOCPROT=s_share/s_pop
rename s_pop SOCPROT_SHAREPOP
drop scountry share s_share


********** Debt
gen scountry=.
*
replace scountry=m2_statHH if m2_statHH!=. & scountry==. & m4_stat!=.
replace scountry=m2_stat if m2_stat!=. & m2_level=="individual" & scountry==. & m4_stat!=.
replace scountry=m1_stat if m1_stat!=. & scountry==. & m4_stat!=.
*
gen share=scountry*share_poparea
egen s_share=sum(share) if share!=.
egen s_pop=sum(share_poparea) if share!=.
gen INFDEBT=s_share/s_pop
rename s_pop INFDEBT_SHAREPOP
drop scountry share s_share


********** Save
keep INFDEBT INFDEBT_SHAREPOP POVERTY POVERTY_SHAREPOP SOCPROT SOCPROT_SHAREPOP
foreach x in INFDEBT INFDEBT_SHAREPOP POVERTY POVERTY_SHAREPOP SOCPROT SOCPROT_SHAREPOP {
egen `x'2=max(`x')
drop `x'
rename `x'2 `x'
}
replace INFDEBT_SHAREPOP=INFDEBT_SHAREPOP*100
replace POVERTY_SHAREPOP=POVERTY_SHAREPOP*100
replace SOCPROT_SHAREPOP=SOCPROT_SHAREPOP*100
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

foreach x in INFDEBT INFDEBT_SHAREPOP POVERTY POVERTY_SHAREPOP SOCPROT SOCPROT_SHAREPOP {
replace `x'=round(`x',0.01)
}
*
foreach x in INFDEBT POVERTY SOCPROT {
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
POVERTY_SHAREPOP POVERTY POVERTY_POP ///
SOCPROT_SHAREPOP SOCPROT SOCPROT_POP ///
INFDEBT_SHAREPOP INFDEBT INFDEBT_POP
*
export excel using "Estimates.xlsx", firstrow(variables) replace
erase "_tempglobal.dta"
erase "_tempnorth.dta"
erase "_tempsouth.dta"
erase "_temppop.dta"

****************************************
* END
