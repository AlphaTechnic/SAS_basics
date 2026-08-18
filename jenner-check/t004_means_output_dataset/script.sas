data score;
input dept$ gender$ age score @@;
cards;
Stat M 11 94 Stat F 10 96 Stat M 15 91 Stat M 15 86
Stat F 10 76 Stat M 20 88 Math M 20 71 Math F 20 66
Math M 15 81 Math F 10 77 Math F 15 55 Math F 20 78
;
run;

proc means data=score maxdec=2;
class dept;
var age;
run;

/* class 혹은 var에 tuple을 맥일 수도 있다. */
proc means data=score maxdec=2;
class dept gender;
var age score;

output out = scoreout
	mean (age score) = m_age m_score
	std (age score) = s_age s_score;
run;

proc print data=scoreout;
run;
