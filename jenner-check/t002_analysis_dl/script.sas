*******************************************************************************;
**************** 80-character banner for column width reference ***************;
* (set window width to banner width to calibrate line length to 80 characters *;
*******************************************************************************;

*
This file uses the following analytic dataset to address several research
questions regarding
Dataset Name: Baseball_Salaries_analytic_file created in external file
STAT6250-02_s17-team-3_project1_data_preparation.sas, which is assumed to be
in the same directory as this file
See included file for dataset properties
;

* Adapted from STAT6250-02_s17-team-3_project1_data_analysis_by_DL.sas for the
Jenner compatibility bundle. The original uses a relative-path INCLUDE to
pull in the data-preparation file, which is not portable to a single-file
bundle, so the same analytic dataset is built inline below from fabricated
DATALINES using the same 16-column schema as the source file. Every PROC
SORT, PROC PRINT, TITLE, and FOOTNOTE statement below is copied unchanged
from the source file.
;

data Baseball_Salaries_analytic_file;
    infile datalines dlm=' ' dsd truncover;
    input
        Player_ID
        Player_Name : $20.
        Salary
        Batting_Average
        OnBase_Percentage
        Slugging_Percentage
        Runs
        Hits
        Doubles
        Triples
        Home_Runs
        RBIs
        Walks
        Strike_Outs
        Stolen_Bases
        Errors
    ;
    datalines;
1 J.Marsh 3300 0.272 0.302 0.672 69 153 21 4 31 104 22 80 4 3
2 T.Whitfield 2600 0.269 0.335 0.578 58 111 17 2 18 66 39 69 0 3
3 R.Colton 2500 0.249 0.337 0.453 54 115 15 1 17 73 63 116 6 5
4 D.Kessler 2475 0.260 0.292 0.660 59 128 22 7 12 50 23 64 21 21
5 M.Ostrander 2313 0.273 0.346 0.631 87 169 28 5 8 58 70 53 3 8
6 P.Argyle 1980 0.241 0.298 0.401 44 98 14 2 9 41 27 71 12 6
7 L.Ferrante 980 0.301 0.365 0.512 61 122 19 3 14 55 44 60 5 4
8 K.Boudreau 4100 0.288 0.352 0.520 92 175 30 6 22 98 61 82 2 2
9 A.Feathering 3750 0.255 0.318 0.489 71 140 25 3 16 70 48 90 8 7
10 S.Vandergrift 620 0.223 0.271 0.355 28 62 9 1 4 22 15 55 3 9
11 N.Kowalczyk 5900 0.310 0.398 0.588 105 190 33 8 26 112 82 74 4 1
12 W.Hollinger 1560 0.244 0.301 0.410 39 88 12 2 7 33 25 68 6 11
13 B.Castellano 2890 0.267 0.329 0.545 63 130 20 4 15 62 41 77 7 5
14 E.Thackeray 810 0.238 0.284 0.378 33 71 10 1 5 27 18 63 2 8
15 G.Pemberton 3420 0.279 0.340 0.610 76 148 26 5 19 84 55 66 5 4
16 H.Sundstrom 1120 0.252 0.303 0.430 42 92 13 2 8 35 22 70 4 10
17 C.Beaumont 4600 0.295 0.371 0.560 98 182 29 6 21 101 68 58 3 2
18 F.Larrabee 740 0.219 0.266 0.340 25 55 7 1 3 19 12 61 2 12
19 V.Okonkwo 2150 0.258 0.312 0.470 55 118 18 3 13 60 35 75 6 6
20 Y.Trentham 3980 0.284 0.356 0.590 84 160 27 5 20 92 58 62 3 3
;
run;

proc sort
        data=Baseball_Salaries_analytic_file
		out=Home_Runs_temp
    ;
    by
        descending Home_Runs
    ;
run;

proc sort
        data=Baseball_Salaries_analytic_file
		out=Batting_Average_temp
    ;
    by
        descending Batting_Average
    ;
run;

proc sort
        data=Baseball_Salaries_analytic_file
		out=RBIs_temp
    ;
    by
        descending RBIs
    ;
run;

title1
'Average Salary for Baseball Players for the 1991-1992 Baseball Season'
;

footnote1
'This number will be used to help answer the following three research questions regarding important baseball stats and salary amount.'
;

proc means
		mean
		data=Baseball_Salaries_analytic_file
	;
	var
		Salary
	;
run;
title;
footnote;



title1
'Research Question: Who are the top 20 baseball players with the highest number of home runs?'
;

title2
'Rationale: A home run is the flashiest and most impressive thing one can do in baseball, so more of these should increase your salary.'
;

footnote1
'The average salary for this dataset is 1248.53. While there are a couple outliers, most of the salaries are above 2000 with some even reaching 4000 and 5000. The top twenty players by home run numbers definitely have larger salaries. '
;

footnote2
'This shows that if a baseball player can be skilled enough to hit many home runs, he has a great chance of increasing his salary.'
;

*
Methodology: Use PROC PRINT to print out the first twenty observations
from the sorted home runs temporary dataset created in the data prep file.
Then compare the salaries.

Limitations: None

Possible Follow-up Steps: Use PROC MEANS to compute the home run average
for the data set and see just how far above this average the best players
are.
;

proc print
        noobs
        data=Home_Runs_temp(obs=20)
    ;
    id
        Player_ID
    ;
    var
        Player_Name Salary Home_Runs
    ;
run;
title;
footnote;




title1
'Research Question: Who are the top 20 baseball players with the highest batting average?'
;

title2
'Rationale: Batting average is generally considered the premier stat for hitters, so the batters with the highest averages should have higher salaries.'
;

footnote1
'Surprisingly, there are a good amount of players with Salaries under 1000 with high batting averages.'
;

footnote2
'However, I think that these are outliers and do not represent the best hitters since all but one of the players shown with salaries above 1000 are significantly above 1000, and thus, the average of 1248.53.'
;

footnote3
'I would say that the players shown with low salaries did not get many at bats which means less chances to lower their averages. Further analysis, such as removing players below a certain total base number might be necessary.'
;

footnote4
'Overall, I think there is a correlation between batting average and salary, but it is not as strong as the relationship with home runs'
;

*
Methodolody: Use PROC PRINT to print out the first twenty observations
from the batting average temporary dataset created in the data prep
file. Then compare the salaries.

Limitations: None

Possible Follow-up Steps: Possibly find a correlation between batting average
and slugging percentage by comparing the top twenty players for each
category using PROC SORT.
;

proc print
        noobs
        data=Batting_Average_temp(obs=20)
    ;
    id
        Player_ID
    ;
    var
        Player_Name Salary Batting_Average
    ;
run;
title;
footnote;




title1
'Research Question: Who are the top 20 baseball players with the most RBIs?'
;

title2
'Rationale: RBIs are how you score in baseball, so the players with more of these should have high salaries.'
;

footnote1
'Sorting by this statistic shows a better correlation than between salary and batting average.'
;

footnote2
'Very few players among the top 20 players by RBI numbers have salaries below 2000. On the contrary, a lot of them have salaries above 4000 and even one reaching 6000. These salaries are way above the average of 1248.53'
;

footnote3
'Home Runs and RBI numbers have a better correlation to higher salaries than batting average.'
;

*
Methodology: Use PROC PRINT to print out the first twenty observations
from the RBI temporary dataset created in the data prep file.
Then compare the salaries.

Limitations: None

Possible Follow-up Steps: Compare the top twenty players by home runs to the top
twenty players by RBIs to see if there is a correlation between home runs
and RBIs.
;

proc print
        noobs
        data=RBIs_temp(obs=20)
    ;
    id
        Player_ID
    ;
    var
        Player_Name Salary RBIs
    ;
run;
title;
footnote;
