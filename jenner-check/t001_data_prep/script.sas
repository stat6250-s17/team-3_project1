*******************************************************************************;
**************** 80-character banner for column width reference ***************;
* (set window width to banner width to calibrate line length to 80 characters *;
*******************************************************************************;

* Adapted from STAT6250-02_s17-team-3_project1_data_preparation.sas for the
Jenner compatibility bundle.

Original: fetched Baseball_Salaries.xlsx over the wire with PROC HTTP, then
PROC IMPORT'd it with dbms=xlsx.

Substitution: PROC HTTP/PROC IMPORT replaced with an inline DATALINES step
(Baseball_raw) carrying the same 20 columns as the original workbook
(Player_ID Player_Name Salary Batting_Average OnBase_Percentage
Slugging_Percentage Runs Hits Doubles Triples Home_Runs RBIs Walks
Strike_Outs Stolen_Bases Errors Free_Agency_Eligibility
Free_Agent_1991_1992 Arbitration_Elegibility Arbitration_1991_1992), with
fabricated player names/stats in place of the real workbook rows. Everything
from the duplicate check onward -- PROC SORT NODUPKEY, the RETAIN/KEEP
analytic-file build, and the four descending PROC SORTs -- is unchanged from
the original file.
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
        Free_Agency_Eligibility
        Free_Agent_1991_1992
        Arbitration_Elegibility
        Arbitration_1991_1992
    ;
    datalines;
1 J.Marsh 3300 0.272 0.302 0.672 69 153 21 4 31 104 22 80 4 3 1 0 0 0
2 T.Whitfield 2600 0.269 0.335 0.578 58 111 17 2 18 66 39 69 0 3 1 1 0 0
3 R.Colton 2500 0.249 0.337 0.453 54 115 15 1 17 73 63 116 6 5 1 0 0 0
4 D.Kessler 2475 0.260 0.292 0.660 59 128 22 7 12 50 23 64 21 21 0 0 1 0
5 M.Ostrander 2313 0.273 0.346 0.631 87 169 28 5 8 58 70 53 3 8 0 0 1 0
6 P.Argyle 1980 0.241 0.298 0.401 44 98 14 2 9 41 27 71 12 6 1 0 0 0
7 L.Ferrante 980 0.301 0.365 0.512 61 122 19 3 14 55 44 60 5 4 1 0 0 0
8 K.Boudreau 4100 0.288 0.352 0.520 92 175 30 6 22 98 61 82 2 2 0 0 1 1
9 A.Feathering 3750 0.255 0.318 0.489 71 140 25 3 16 70 48 90 8 7 1 0 0 0
10 S.Vandergrift 620 0.223 0.271 0.355 28 62 9 1 4 22 15 55 3 9 1 0 0 0
11 N.Kowalczyk 5900 0.310 0.398 0.588 105 190 33 8 26 112 82 74 4 1 0 0 1 1
12 W.Hollinger 1560 0.244 0.301 0.410 39 88 12 2 7 33 25 68 6 11 1 0 0 0
13 B.Castellano 2890 0.267 0.329 0.545 63 130 20 4 15 62 41 77 7 5 1 0 0 0
14 E.Thackeray 810 0.238 0.284 0.378 33 71 10 1 5 27 18 63 2 8 1 0 0 0
15 G.Pemberton 3420 0.279 0.340 0.610 76 148 26 5 19 84 55 66 5 4 0 0 1 0
16 H.Sundstrom 1120 0.252 0.303 0.430 42 92 13 2 8 35 22 70 4 10 1 0 0 0
17 C.Beaumont 4600 0.295 0.371 0.560 98 182 29 6 21 101 68 58 3 2 0 0 1 1
18 F.Larrabee 740 0.219 0.266 0.340 25 55 7 1 3 19 12 61 2 12 1 0 0 0
19 V.Okonkwo 2150 0.258 0.312 0.470 55 118 18 3 13 60 35 75 6 6 1 0 0 0
20 Y.Trentham 3980 0.284 0.356 0.590 84 160 27 5 20 92 58 62 3 3 0 0 1 0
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

*
Use PROC SORT to extract and sort the home run numbers for each player
from the original dataset, and output the results to a temporary
dataset which will be used as part of data analysis by DL.
;

proc sort
        data=Baseball_Salaries_analytic_file
		out=Home_Runs_temp
    ;
    by
        descending Home_Runs
    ;
run;

*
Use PROC SORT to extract and sort the batting averages for each player
from the original dataset, and output the results to a temporary
dataset which will be used as part of data analysis by DL.
;

proc sort
        data=Baseball_Salaries_analytic_file
		out=Batting_Average_temp
    ;
    by
        descending Batting_Average
    ;
run;

*
Use PROC SORT to extract and sort the RBI numbers for each player
from the original dataset, and output the results to a temporary
dataset which will be used as part of data analysis by DL.
;

proc sort
        data=Baseball_Salaries_analytic_file
		out=RBIs_temp
    ;
    by
        descending RBIs
    ;
run;

* confirm the analytic file built cleanly -- print row/column counts so the
captured run has visible output tying back to the source dataset;
proc print data=Baseball_Salaries_analytic_file(obs=10) noobs;
    id Player_ID;
    var Player_Name Salary Home_Runs Batting_Average RBIs;
run;
