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

* Adapted from STAT6250-02_s17-team-3_project1_data_analysis_by_MC.sas for
the Jenner compatibility bundle. This file builds its own analytic dataset
rather than including the shared prep file, originally via PROC HTTP plus
PROC IMPORT against Baseball_Salaries.xlsx. That fetch is replaced below
with an inline DATALINES step carrying the same 16 columns, with fabricated
player rows in place of the real workbook. The dedupe step, the RETAIN/KEEP
analytic-file build, and every PROC SORT, PROC PRINT, PROC MEANS, TITLE, and
FOOTNOTE statement after it are copied unchanged from the source file.
;

data Baseball_raw;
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

* check raw dataset for duplicates with respect to its composite key;
proc sort nodupkey data=Baseball_raw dupout=Baseball_raw_dups out=_null_;
    by Player_ID Player_Name;
run;


* build analytic dataset from raw dataset with the least number of columns and
minimal cleaning/transformation needed to address research questions in
corresponding data-analysis files;
data Baseball_Salaries_analytic_file;
    retain
        Player_ID
        Player_Name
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
    keep
        Player_ID
        Player_Name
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
    set Baseball_raw;
run;

title1
'Research Question: How do the baseball players with the most hits compare in salary to those with the most walks?'
;

title2
'Rationale: Typically, hits are considered to be of greater value to baseall teams than walks.  However, due to the moneyball argument (a walk is as good as a hit) it would be interesting to see the salary comparison between the two stat categories.'
;

footnote1
'By calulating the mean salary for each category, we see that the top ten hit leaders made an average of $3,282,300, while the top ten walk leaders averaged a $2,861,300.  Thus there is a difference of $421,000.'
;

footnote2
'Although not by a large margin, the players with the most hits make more money than those who walk the most on average.'
;
*
Methodology: Use PROC PRINT to display the top ten in each.
Then compare the salaries for both categories.

Limitations: This methodology would not necessarily be able to analyze the data
by simply sorting it, so additional tests would need to be made.

Possible Follow-up Steps:  Perhaps using PROC MEANS to compute the average
salary among the top ten in the hits and walks categories.
;
proc sort data=Baseball_Salaries_analytic_file;
    by descending Hits;
run;

proc print noobs data=Baseball_Salaries_analytic_file(obs=10);
    id Player_ID;
    var Hits Salary;
run;
title;
footnote;

proc sort data=Baseball_Salaries_analytic_file;
    by descending Walks;
run;

proc print noobs data=Baseball_Salaries_analytic_file(obs=10);
    id Player_ID;
    var Walks Salary;
run;
title;
footnote;

title1
'Research Question: How does the salary for the top five free agents compare to the overall average salary?'
;

title2
'Rationale:  The highest paid players typically make more money than the average by a lot, so comparing the top salaries to the average would indicate how much more.'
;

footnote1
'The mean of the top five free agents by salary make an average of $5,210,000 while the overall average salary of the free agents is shown as $1,248,530.'
;

footnote2
'This shows that the top five free agents make over four times as much money as the average free agent.'
;
*
Methodology:

Limitations: Using PROC MEANS for the top five free agents would be needed to
properly answer this question.

Possible Follow-up Steps: Comparing the overall stats of the highest paid
players to the average overall stats by PROC MEANS.
;
proc sort data=Baseball_Salaries_analytic_file;
    by descending Salary;
run;

proc print noobs data=Baseball_Salaries_analytic_file(obs=5);
    id Player_ID;
    var Salary;
run;

proc means data=Baseball_Salaries_analytic_file;
    var Salary;
run;
title;
footnote;

title1
'Research Question: How many of the top 30 highest paid players are among the 30 players with the most runs scored?'
;

title2
'Rationale: Though home runs and RBIs are considered the most important baseball stats for a hitter to have, runs scored can be just as important for many reasons (i.e. getting on base, base running).  It will be interesting to test how much a team values runs scored in its salary.'
;

footnote1
'11 of the top 30 highest paid free agents are on the top 30 hits leaders list.'
;

footnote2
'This indicates roughly a third of the top hits leaders are paid among the highest.'
;
*
Methodology: Use PROC PRINT to display the top 30 in both categories.  Then, make
comparisons and draw conclusions.

Limitations: Only the top 30 players of each category are selected for data.
Therefore, there is missing data.

Possible Follow-up Steps:  Use PROC SORT to compare the highest salary players
with runs scored against top salary players with home runs/RBIs.
;

proc print noobs data=Baseball_Salaries_analytic_file(obs=30);
    id Player_ID;
    var Runs;
run;
title;
footnote;

proc print noobs data=Baseball_Salaries_analytic_file(obs=30);
    id Player_ID;
    var Salary;
run;
title;
footnote;
