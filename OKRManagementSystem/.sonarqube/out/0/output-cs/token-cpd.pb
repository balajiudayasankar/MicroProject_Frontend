åV
XD:\Training\Micro Project\MicroProject\OKRManagementSystem\Utils\ValidationAttributes.cs
	namespace 	
OKRManagementSystem
 
. 
Utils #
.# $ 
ValidationAttributes$ 8
{ 
public 

class "
PercentageSumAttribute '
:( )
ValidationAttribute* =
{ 
public		 
override		 
bool		 
IsValid		 $
(		$ %
object		% +
value		, 1
)		1 2
{

 	
if 
( 
value 
is 
IEnumerable $
<$ %
decimal% ,
>, -
percentages. 9
)9 :
{ 
var 
sum 
= 
percentages %
.% &
Sum& )
() *
)* +
;+ ,
return 
Math 
. 
Abs 
(  
sum  #
-$ %
$num& *
)* +
<, -
$num. 3
;3 4
} 
return 
false 
; 
} 	
public 
override 
string 
FormatErrorMessage 1
(1 2
string2 8
name9 =
)= >
{ 	
return 
$" 
$str  
{  !
name! %
}% &
$str& ?
"? @
;@ A
} 	
} 
public 

class 
FutureDateAttribute $
:% &
ValidationAttribute' :
{ 
public 
override 
bool 
IsValid $
($ %
object% +
value, 1
)1 2
{ 	
if 
( 
value 
is 
DateTime !
dateTime" *
)* +
{ 
return   
dateTime   
.    
Date    $
>=  % '
DateTime  ( 0
.  0 1
UtcNow  1 7
.  7 8
Date  8 <
;  < =
}!! 
return"" 
true"" 
;"" 
}## 	
public%% 
override%% 
string%% 
FormatErrorMessage%% 1
(%%1 2
string%%2 8
name%%9 =
)%%= >
{&& 	
return'' 
$"'' 
{'' 
name'' 
}'' 
$str'' ;
"''; <
;''< =
}(( 	
})) 
public,, 

class,, 
DateRangeAttribute,, #
:,,$ %
ValidationAttribute,,& 9
{-- 
private.. 
readonly.. 
string.. 
_startDateProperty..  2
;..2 3
public00 
DateRangeAttribute00 !
(00! "
string00" (
startDateProperty00) :
)00: ;
{11 	
_startDateProperty22 
=22  
startDateProperty22! 2
;222 3
}33 	
	protected55 
override55 
ValidationResult55 +
IsValid55, 3
(553 4
object554 :
value55; @
,55@ A
ValidationContext55B S
validationContext55T e
)55e f
{66 	
var77 
endDate77 
=77 
(77 
DateTime77 #
)77# $
value77$ )
;77) *
var88 
startDateProperty88 !
=88" #
validationContext88$ 5
.885 6

ObjectType886 @
.88@ A
GetProperty88A L
(88L M
_startDateProperty88M _
)88_ `
;88` a
var99 
	startDate99 
=99 
(99 
DateTime99 %
)99% &
startDateProperty99& 7
.997 8
GetValue998 @
(99@ A
validationContext99A R
.99R S
ObjectInstance99S a
)99a b
;99b c
if;; 
(;; 
endDate;; 
<;; 
	startDate;; #
);;# $
{<< 
return== 
new== 
ValidationResult== +
(==+ ,
$"==, .
$str==. Z
"==Z [
)==[ \
;==\ ]
}>> 
return@@ 
ValidationResult@@ #
.@@# $
Success@@$ +
;@@+ ,
}AA 	
}BB 
publicEE 

classEE #
PositiveNumberAttributeEE (
:EE) *
ValidationAttributeEE+ >
{FF 
privateGG 
readonlyGG 
boolGG 

_allowZeroGG (
;GG( )
publicII #
PositiveNumberAttributeII &
(II& '
boolII' +
	allowZeroII, 5
=II6 7
trueII8 <
)II< =
{JJ 	

_allowZeroKK 
=KK 
	allowZeroKK "
;KK" #
}LL 	
publicNN 
overrideNN 
boolNN 
IsValidNN $
(NN$ %
objectNN% +
valueNN, 1
)NN1 2
{OO 	
ifPP 
(PP 
valuePP 
isPP 
decimalPP  
decimalValuePP! -
)PP- .
{QQ 
returnRR 

_allowZeroRR !
?RR" #
decimalValueRR$ 0
>=RR1 3
$numRR4 5
:RR6 7
decimalValueRR8 D
>RRE F
$numRRG H
;RRH I
}SS 
ifTT 
(TT 
valueTT 
isTT 
intTT 
intValueTT %
)TT% &
{UU 
returnVV 

_allowZeroVV !
?VV" #
intValueVV$ ,
>=VV- /
$numVV0 1
:VV2 3
intValueVV4 <
>VV= >
$numVV? @
;VV@ A
}WW 
returnXX 
falseXX 
;XX 
}YY 	
public[[ 
override[[ 
string[[ 
FormatErrorMessage[[ 1
([[1 2
string[[2 8
name[[9 =
)[[= >
{\\ 	
return]] 

_allowZero]] 
?]] 
$"]]  "
{]]" #
name]]# '
}]]' (
$str]]( B
"]]B C
:]]D E
$"]]F H
{]]H I
name]]I M
}]]M N
$str]]N `
"]]` a
;]]a b
}^^ 	
}__ 
publicbb 

classbb  
EmailDomainAttributebb %
:bb& '
ValidationAttributebb( ;
{cc 
privatedd 
readonlydd 
stringdd 
[dd  
]dd  !
_allowedDomainsdd" 1
;dd1 2
publicff  
EmailDomainAttributeff #
(ff# $
paramsff$ *
stringff+ 1
[ff1 2
]ff2 3
allowedDomainsff4 B
)ffB C
{gg 	
_allowedDomainshh 
=hh 
allowedDomainshh ,
;hh, -
}ii 	
publickk 
overridekk 
boolkk 
IsValidkk $
(kk$ %
objectkk% +
valuekk, 1
)kk1 2
{ll 	
ifmm 
(mm 
valuemm 
ismm 
stringmm 
emailmm  %
&&mm& (
!mm) *
stringmm* 0
.mm0 1
IsNullOrEmptymm1 >
(mm> ?
emailmm? D
)mmD E
)mmE F
{nn 
varoo 
domainoo 
=oo 
emailoo "
.oo" #
Splitoo# (
(oo( )
$charoo) ,
)oo, -
.oo- .
LastOrDefaultoo. ;
(oo; <
)oo< =
?oo= >
.oo> ?
ToLoweroo? F
(ooF G
)ooG H
;ooH I
returnpp 
_allowedDomainspp &
.pp& '
Lengthpp' -
==pp. 0
$numpp1 2
||pp3 5
_allowedDomainspp6 E
.ppE F
ContainsppF N
(ppN O
domainppO U
)ppU V
;ppV W
}qq 
returnrr 
truerr 
;rr 
}ss 	
publicuu 
overrideuu 
stringuu 
FormatErrorMessageuu 1
(uu1 2
stringuu2 8
nameuu9 =
)uu= >
{vv 	
returnww 
$"ww 
{ww 
nameww 
}ww 
$strww <
{ww< =
stringww= C
.wwC D
JoinwwD H
(wwH I
$strwwI M
,wwM N
_allowedDomainswwO ^
)ww^ _
}ww_ `
$strww` a
"wwa b
;wwb c
}xx 	
}yy 
public|| 

class|| $
PercentageRangeAttribute|| )
:||* +
ValidationAttribute||, ?
{}} 
public~~ 
override~~ 
bool~~ 
IsValid~~ $
(~~$ %
object~~% +
value~~, 1
)~~1 2
{ 	
if
ÄÄ 
(
ÄÄ 
value
ÄÄ 
is
ÄÄ 
decimal
ÄÄ  

percentage
ÄÄ! +
)
ÄÄ+ ,
{
ÅÅ 
return
ÇÇ 

percentage
ÇÇ !
>=
ÇÇ" $
$num
ÇÇ% &
&&
ÇÇ' )

percentage
ÇÇ* 4
<=
ÇÇ5 7
$num
ÇÇ8 ;
;
ÇÇ; <
}
ÉÉ 
return
ÑÑ 
false
ÑÑ 
;
ÑÑ 
}
ÖÖ 	
public
áá 
override
áá 
string
áá  
FormatErrorMessage
áá 1
(
áá1 2
string
áá2 8
name
áá9 =
)
áá= >
{
àà 	
return
ââ 
$"
ââ 
{
ââ 
name
ââ 
}
ââ 
$str
ââ >
"
ââ> ?
;
ââ? @
}
ää 	
}
ãã 
public
éé 

class
éé 
NoHtmlAttribute
éé  
:
éé! "!
ValidationAttribute
éé# 6
{
èè 
public
êê 
override
êê 
bool
êê 
IsValid
êê $
(
êê$ %
object
êê% +
value
êê, 1
)
êê1 2
{
ëë 	
if
íí 
(
íí 
value
íí 
is
íí 
string
íí 
text
íí  $
)
íí$ %
{
ìì 
return
îî 
!
îî 
text
îî 
.
îî 
Contains
îî %
(
îî% &
$char
îî& )
)
îî) *
&&
îî+ -
!
îî. /
text
îî/ 3
.
îî3 4
Contains
îî4 <
(
îî< =
$char
îî= @
)
îî@ A
;
îîA B
}
ïï 
return
ññ 
true
ññ 
;
ññ 
}
óó 	
public
ôô 
override
ôô 
string
ôô  
FormatErrorMessage
ôô 1
(
ôô1 2
string
ôô2 8
name
ôô9 =
)
ôô= >
{
öö 	
return
õõ 
$"
õõ 
{
õõ 
name
õõ 
}
õõ 
$str
õõ 5
"
õõ5 6
;
õõ6 7
}
úú 	
}
ùù 
}ûû √9
MD:\Training\Micro Project\MicroProject\OKRManagementSystem\Utils\JwtHelper.cs
	namespace 	
OKRManagementSystem
 
. 
Utils #
{ 
public		 

static		 
class		 
	JwtHelper		 !
{

 
public 
static 
string 
GenerateToken *
(* +
UserDTO+ 2
user3 7
,7 8
IConfiguration9 G
configurationH U
)U V
{ 	
var 
jwtSettings 
= 
configuration +
.+ ,

GetSection, 6
(6 7
$str7 D
)D E
;E F
var 
	secretKey 
= 
jwtSettings '
[' (
$str( 3
]3 4
;4 5
var 
issuer 
= 
jwtSettings $
[$ %
$str% -
]- .
;. /
var 
audience 
= 
jwtSettings &
[& '
$str' 1
]1 2
;2 3
var 
expireMinutes 
= 
int  #
.# $
Parse$ )
() *
jwtSettings* 5
[5 6
$str6 E
]E F
??G I
$strJ N
)N O
;O P
var 
key 
= 
Encoding 
. 
ASCII $
.$ %
GetBytes% -
(- .
	secretKey. 7
!7 8
)8 9
;9 :
var 
tokenDescriptor 
=  !
new" %#
SecurityTokenDescriptor& =
{ 
Subject 
= 
new 
ClaimsIdentity ,
(, -
new- 0
[0 1
]1 2
{ 
new 
Claim 
( 

ClaimTypes (
.( )
NameIdentifier) 7
,7 8
user9 =
.= >
UserId> D
.D E
ToStringE M
(M N
)N O
)O P
,P Q
new 
Claim 
( 

ClaimTypes (
.( )
Email) .
,. /
user0 4
.4 5
Email5 :
): ;
,; <
new 
Claim 
( 

ClaimTypes (
.( )
Name) -
,- .
user/ 3
.3 4
FullName4 <
)< =
,= >
new 
Claim 
( 

ClaimTypes (
.( )
Role) -
,- .
user/ 3
.3 4
Role4 8
)8 9
,9 :
new 
Claim 
( 
$str &
,& '
user( ,
., -
UserId- 3
.3 4
ToString4 <
(< =
)= >
)> ?
,? @
new 
Claim 
( 
$str $
,$ %
user& *
.* +
Role+ /
)/ 0
} 
) 
, 
Expires 
= 
DateTime "
." #
UtcNow# )
.) *
AddHours* 2
(2 3
expireMinutes3 @
)@ A
,A B
Issuer   
=   
issuer   
,    
Audience!! 
=!! 
audience!! #
,!!# $
SigningCredentials"" "
=""# $
new""% (
SigningCredentials"") ;
(""; <
new""< ? 
SymmetricSecurityKey""@ T
(""T U
key""U X
)""X Y
,""Y Z
SecurityAlgorithms""[ m
.""m n 
HmacSha256Signature	""n Å
)
""Å Ç
}## 
;## 
var%% 
tokenHandler%% 
=%% 
new%% "#
JwtSecurityTokenHandler%%# :
(%%: ;
)%%; <
;%%< =
var&& 
token&& 
=&& 
tokenHandler&& $
.&&$ %
CreateToken&&% 0
(&&0 1
tokenDescriptor&&1 @
)&&@ A
;&&A B
return'' 
tokenHandler'' 
.''  

WriteToken''  *
(''* +
token''+ 0
)''0 1
;''1 2
}(( 	
public** 
static** 
ClaimsPrincipal** %
?**% &
ValidateToken**' 4
(**4 5
string**5 ;
token**< A
,**A B
IConfiguration**C Q
configuration**R _
)**_ `
{++ 	
try,, 
{-- 
var.. 
jwtSettings.. 
=..  !
configuration.." /
.../ 0

GetSection..0 :
(..: ;
$str..; H
)..H I
;..I J
var// 
	secretKey// 
=// 
jwtSettings//  +
[//+ ,
$str//, 7
]//7 8
;//8 9
var00 
issuer00 
=00 
jwtSettings00 (
[00( )
$str00) 1
]001 2
;002 3
var11 
audience11 
=11 
jwtSettings11 *
[11* +
$str11+ 5
]115 6
;116 7
var33 
key33 
=33 
Encoding33 "
.33" #
ASCII33# (
.33( )
GetBytes33) 1
(331 2
	secretKey332 ;
!33; <
)33< =
;33= >
var44 
tokenHandler44  
=44! "
new44# &#
JwtSecurityTokenHandler44' >
(44> ?
)44? @
;44@ A
var66  
validationParameters66 (
=66) *
new66+ .%
TokenValidationParameters66/ H
{77 $
ValidateIssuerSigningKey88 ,
=88- .
true88/ 3
,883 4
IssuerSigningKey99 $
=99% &
new99' * 
SymmetricSecurityKey99+ ?
(99? @
key99@ C
)99C D
,99D E
ValidateIssuer:: "
=::# $
true::% )
,::) *
ValidIssuer;; 
=;;  !
issuer;;" (
,;;( )
ValidateAudience<< $
=<<% &
true<<' +
,<<+ ,
ValidAudience== !
===" #
audience==$ ,
,==, -
ValidateLifetime>> $
=>>% &
true>>' +
,>>+ ,
	ClockSkew?? 
=?? 
TimeSpan??  (
.??( )
Zero??) -
,??- .
RoleClaimType@@ !
=@@" #

ClaimTypes@@$ .
.@@. /
Role@@/ 3
,@@3 4
NameClaimTypeAA !
=AA" #

ClaimTypesAA$ .
.AA. /
NameIdentifierAA/ =
}BB 
;BB 
varDD 
	principalDD 
=DD 
tokenHandlerDD  ,
.DD, -
ValidateTokenDD- :
(DD: ;
tokenDD; @
,DD@ A 
validationParametersDDB V
,DDV W
outDDX [
_DD\ ]
)DD] ^
;DD^ _
returnEE 
	principalEE  
;EE  !
}FF 
catchGG 
{HH 
returnII 
nullII 
;II 
}JJ 
}KK 	
}LL 
}MM ï'
[D:\Training\Micro Project\MicroProject\OKRManagementSystem\Utils\ErrorHandlingMiddleware.cs
	namespace 	
OKRManagementSystem
 
. 
Utils #
{ 
public 

class #
ErrorHandlingMiddleware (
{ 
private 
readonly 
RequestDelegate (
_next) .
;. /
private		 
readonly		 
ILogger		  
<		  !#
ErrorHandlingMiddleware		! 8
>		8 9
_logger		: A
;		A B
public #
ErrorHandlingMiddleware &
(& '
RequestDelegate' 6
next7 ;
,; <
ILogger= D
<D E#
ErrorHandlingMiddlewareE \
>\ ]
logger^ d
)d e
{ 	
_next 
= 
next 
; 
_logger 
= 
logger 
; 
} 	
public 
async 
Task 
InvokeAsync %
(% &
HttpContext& 1
context2 9
)9 :
{ 	
try 
{ 
await 
_next 
( 
context #
)# $
;$ %
} 
catch 
( 
	Exception 
ex 
)  
{ 
_logger 
. 
LogError  
(  !
ex! #
,# $
$str% F
)F G
;G H
await  
HandleExceptionAsync *
(* +
context+ 2
,2 3
ex4 6
)6 7
;7 8
} 
} 	
private 
static 
async 
Task ! 
HandleExceptionAsync" 6
(6 7
HttpContext7 B
contextC J
,J K
	ExceptionL U
	exceptionV _
)_ `
{ 	
context   
.   
Response   
.   
ContentType   (
=  ) *
$str  + =
;  = >
var"" 
response"" 
="" 
new"" 
{## 
message$$ 
=$$ 
$str$$ L
,$$L M
details%% 
=%% 
	exception%% #
.%%# $
Message%%$ +
}&& 
;&& 
switch(( 
((( 
	exception(( 
)(( 
{)) 
case** '
UnauthorizedAccessException** 0
:**0 1
context++ 
.++ 
Response++ $
.++$ %

StatusCode++% /
=++0 1
(++2 3
int++3 6
)++6 7
HttpStatusCode++7 E
.++E F
Unauthorized++F R
;++R S
response,, 
=,, 
new,, "
{,,# $
message,,% ,
=,,- .
$str,,/ E
,,,E F
details,,G N
=,,O P
$str,,Q S
},,T U
;,,U V
break-- 
;-- 
case.. 
ArgumentException.. &
:..& '
context// 
.// 
Response// $
.//$ %

StatusCode//% /
=//0 1
(//2 3
int//3 6
)//6 7
HttpStatusCode//7 E
.//E F

BadRequest//F P
;//P Q
response00 
=00 
new00 "
{00# $
message00% ,
=00- .
	exception00/ 8
.008 9
Message009 @
,00@ A
details00B I
=00J K
$str00L N
}00O P
;00P Q
break11 
;11 
case22  
KeyNotFoundException22 )
:22) *
context33 
.33 
Response33 $
.33$ %

StatusCode33% /
=330 1
(332 3
int333 6
)336 7
HttpStatusCode337 E
.33E F
NotFound33F N
;33N O
response44 
=44 
new44 "
{44# $
message44% ,
=44- .
$str44/ D
,44D E
details44F M
=44N O
$str44P R
}44S T
;44T U
break55 
;55 
default66 
:66 
context77 
.77 
Response77 $
.77$ %

StatusCode77% /
=770 1
(772 3
int773 6
)776 7
HttpStatusCode777 E
.77E F
InternalServerError77F Y
;77Y Z
break88 
;88 
}99 
var<< 
jsonResponse<< 
=<< 
JsonSerializer<< -
.<<- .
	Serialize<<. 7
(<<7 8
response<<8 @
)<<@ A
;<<A B
await== 
context== 
.== 
Response== "
.==" #

WriteAsync==# -
(==- .
jsonResponse==. :
)==: ;
;==; <
}>> 	
}?? 
}@@ ‚)
OD:\Training\Micro Project\MicroProject\OKRManagementSystem\Utils\EmailHelper.cs
	namespace 	
OKRManagementSystem
 
. 
Utils #
{ 
public 

static 
class 
EmailHelper #
{ 
public 
static 
async 
Task  
SendEmailAsync! /
(/ 0
string0 6
toEmail7 >
,> ?
string@ F
subjectG N
,N O
stringP V
messageW ^
,^ _
IConfiguration` n
configurationo |
)| }
{ 	
try 
{ 
Console		 
.		 
	WriteLine		 !
(		! "
$"		" $
$str		$ <
{		< =
toEmail		= D
}		D E
"		E F
)		F G
;		G H
Console

 
.

 
	WriteLine

 !
(

! "
$"

" $
$str

$ -
{

- .
subject

. 5
}

5 6
"

6 7
)

7 8
;

8 9
Console 
. 
	WriteLine !
(! "
$"" $
$str$ -
{- .
message. 5
}5 6
"6 7
)7 8
;8 9
await 
Task 
. 
Delay  
(  !
$num! $
)$ %
;% &
} 
catch 
( 
	Exception 
ex 
)  
{ 
Console 
. 
	WriteLine !
(! "
$"" $
$str$ 9
{9 :
ex: <
.< =
Message= D
}D E
"E F
)F G
;G H
} 
} 	
public 
static 
string ,
 GenerateObjectiveAssignmentEmail =
(= >
string> D
managerNameE P
,P Q
stringR X
objectiveTitleY g
)g h
{ 	
return 
$@" 
$str 
{ 
managerName %
}% &
$str& C
{C D
objectiveTitleD R
}R S
$strS 
" 
; 
} 	
public   
static   
string   ,
 GenerateKeyResultAssignmentEmail   =
(  = >
string  > D
employeeName  E Q
,  Q R
string  S Y
keyResultTitle  Z h
,  h i
string  j p
objectiveTitle  q 
)	   Ä
{!! 	
return"" 
$@""" 
$str"$ 
{$$ 
employeeName$$ &
}$$& '
$str$%' D
{%%D E
keyResultTitle%%E S
}%%S T
$str%&T :
{&&: ;
objectiveTitle&&; I
}&&I J
$str&)J 
")) 
;)) 
}** 	
public,, 
static,, 
string,, 3
'GenerateProgressUpdateNotificationEmail,, D
(,,D E
string,,E K
managerName,,L W
,,,W X
string,,Y _
employeeName,,` l
,,,l m
string,,n t
keyResultTitle	,,u É
)
,,É Ñ
{-- 	
return.. 
$@".. 
$str.0 
{00 
managerName00 %
}00% &
$str01& 
{11 
employeeName11  
}11  !
$str11! O
{11O P
keyResultTitle11P ^
}11^ _
$str14_ 
"44 
;44 
}55 	
public77 
static77 
string77 -
!GenerateApprovalNotificationEmail77 >
(77> ?
string77? E
employeeName77F R
,77R S
string77T Z
keyResultTitle77[ i
,77i j
bool77k o

isApproved77p z
,77z {
string	77| Ç
?
77Ç É
comments
77Ñ å
=
77ç é
null
77è ì
)
77ì î
{88 	
var99 
status99 
=99 

isApproved99 #
?99$ %
$str99& 0
:991 2
$str993 =
;99= >
var:: 
commentSection:: 
=::  
!::! "
string::" (
.::( )
IsNullOrEmpty::) 6
(::6 7
comments::7 ?
)::? @
?::A B
$"::C E
$str::E c
{::c d
comments::d l
}::l m
$str::m q
"::q r
:::s t
$str::u w
;::w x
return<< 
$@"<< 
$str<= $
{==$ %
char==% )
.==) *
ToUpper==* 1
(==1 2
status==2 8
[==8 9
$num==9 :
]==: ;
)==; <
}==< =
{=== >
status==> D
.==D E
	Substring==E N
(==N O
$num==O P
)==P Q
}==Q R
$str=>R 
{>> 
employeeName>> &
}>>& '
$str>?' 4
{??4 5
keyResultTitle??5 C
}??C D
$str??D W
{??W X
status??X ^
}??^ _
$str?@_ 
{@@ 
commentSection@@ 
}@@  
$str@C  
"CC 
;CC 
}DD 	
}EE 
}FF ∏
\D:\Training\Micro Project\MicroProject\OKRManagementSystem\Utils\AuthenticationMiddleware.cs
	namespace 	
OKRManagementSystem
 
. 
Utils #
{ 
public 

class $
AuthenticationMiddleware )
{ 
private 
readonly 
RequestDelegate (
_next) .
;. /
public		 $
AuthenticationMiddleware		 '
(		' (
RequestDelegate		( 7
next		8 <
)		< =
{

 	
_next 
= 
next 
; 
} 	
public 
async 
Task 
InvokeAsync %
(% &
HttpContext& 1
context2 9
)9 :
{ 	
var 
path 
= 
context 
. 
Request &
.& '
Path' +
.+ ,
Value, 1
?1 2
.2 3
ToLower3 :
(: ;
); <
;< =
if 
( 
path 
!= 
null 
&& 
(  !
path! %
.% &
Contains& .
(. /
$str/ <
)< =
||> @
pathA E
.E F
ContainsF N
(N O
$strO Y
)Y Z
||[ ]
path^ b
.b c
Containsc k
(k l
$strl u
)u v
)v w
)w x
{ 
await 
_next 
( 
context #
)# $
;$ %
return 
; 
} 
if 
( 
! 
context 
. 
User 
. 
Identity &
?& '
.' (
IsAuthenticated( 7
==8 :
true; ?
)? @
{ 
var 
userIdClaim 
=  !
context" )
.) *
User* .
.. /
	FindFirst/ 8
(8 9

ClaimTypes9 C
.C D
NameIdentifierD R
)R S
;S T
var 
	roleClaim 
= 
context  '
.' (
User( ,
., -
	FindFirst- 6
(6 7

ClaimTypes7 A
.A B
RoleB F
)F G
;G H
if 
( 
userIdClaim 
!=  "
null# '
&&( *
	roleClaim+ 4
!=5 7
null8 <
)< =
{ 
context 
. 
Request #
.# $
Headers$ +
.+ ,
Add, /
(/ 0
$str0 ;
,; <
userIdClaim= H
.H I
ValueI N
)N O
;O P
context 
. 
Request #
.# $
Headers$ +
.+ ,
Add, /
(/ 0
$str0 =
,= >
	roleClaim? H
.H I
ValueI N
)N O
;O P
}   
}!! 
await## 
_next## 
(## 
context## 
)##  
;##  !
}$$ 	
}%% 
}&& åø
\D:\Training\Micro Project\MicroProject\OKRManagementSystem\Services\TeamManagamentService.cs
	namespace 	
OKRManagementSystem
 
. 
Services &
{ 
public		 

class		 !
TeamManagementService		 &
:		' ("
ITeamManagementService		) ?
{

 
private 
readonly 
IUserRepository (
_userRepository) 8
;8 9
private 
readonly "
IManagerTeamRepository /"
_managerTeamRepository0 F
;F G
private 
readonly 
IEmailService &
_emailService' 4
;4 5
public !
TeamManagementService $
($ %
IUserRepository 
userRepository *
,* +"
IManagerTeamRepository "!
managerTeamRepository# 8
,8 9
IEmailService 
emailService &
)& '
{ 	
_userRepository 
= 
userRepository ,
;, -"
_managerTeamRepository "
=# $!
managerTeamRepository% :
;: ;
_emailService 
= 
emailService (
;( )
} 	
public 
async 
Task 
< 
UserDTO !
>! ")
PromoteEmployeeToManagerAsync# @
(@ A
intA D

employeeIdE O
,O P
intQ T
adminIdU \
,\ ]
string^ d
?d e
notesf k
)k l
{ 	
if 
( 

employeeId 
<= 
$num 
)  
throw 
new 
ArgumentException +
(+ ,
$str, L
)L M
;M N
if 
( 
adminId 
<= 
$num 
) 
throw   
new   
ArgumentException   +
(  + ,
$str  , I
)  I J
;  J K
var"" 
employee"" 
="" 
await""  
_userRepository""! 0
.""0 1
GetUserByIdAsync""1 A
(""A B

employeeId""B L
)""L M
;""M N
if## 
(## 
employee## 
==## 
null##  
)##  !
throw$$ 
new$$ 
ArgumentException$$ +
($$+ ,
$str$$, A
)$$A B
;$$B C
if&& 
(&& 
employee&& 
.&& 
Role&& 
!=&&  
Role&&! %
.&&% &
Employee&&& .
)&&. /
throw'' 
new'' 
ArgumentException'' +
(''+ ,
$str'', a
)''a b
;''b c
if)) 
()) 
!)) 
employee)) 
.)) 
IsActive)) "
)))" #
throw** 
new** 
ArgumentException** +
(**+ ,
$str**, O
)**O P
;**P Q
employee-- 
.-- 
Role-- 
=-- 
Role--  
.--  !
Manager--! (
;--( )
employee.. 
... 
	UpdatedAt.. 
=..  
DateTime..! )
...) *
UtcNow..* 0
;..0 1
var00 
updatedUser00 
=00 
await00 #
_userRepository00$ 3
.003 4
UpdateUserAsync004 C
(00C D
employee00D L
)00L M
;00M N
try33 
{44 
await55 
_emailService55 #
.55# $#
SendPromotionEmailAsync55$ ;
(55; <
updatedUser66 
.66  
Email66  %
,66% &
updatedUser77 
.77  
FullName77  (
,77( )
$str88 
)99 
;99 
}:: 
catch;; 
(;; 
	Exception;; 
ex;; 
);;  
{<< 
Console== 
.== 
	WriteLine== !
(==! "
$"==" $
$str==$ D
{==D E
ex==E G
.==G H
Message==H O
}==O P
"==P Q
)==Q R
;==R S
}>> 
return@@ 
MapToUserDTO@@ 
(@@  
updatedUser@@  +
)@@+ ,
;@@, -
}AA 	
publicCC 
asyncCC 
TaskCC 
<CC 
UserDTOCC !
>CC! "(
DemoteManagerToEmployeeAsyncCC# ?
(CC? @
intCC@ C
	managerIdCCD M
,CCM N
intCCO R
adminIdCCS Z
,CCZ [
stringCC\ b
?CCb c
reasonCCd j
)CCj k
{DD 	
ifFF 
(FF 
	managerIdFF 
<=FF 
$numFF 
)FF 
throwGG 
newGG 
ArgumentExceptionGG +
(GG+ ,
$strGG, K
)GGK L
;GGL M
varII 
managerII 
=II 
awaitII 
_userRepositoryII  /
.II/ 0
GetUserByIdAsyncII0 @
(II@ A
	managerIdIIA J
)IIJ K
;IIK L
ifJJ 
(JJ 
managerJJ 
==JJ 
nullJJ 
)JJ  
throwKK 
newKK 
ArgumentExceptionKK +
(KK+ ,
$strKK, @
)KK@ A
;KKA B
ifMM 
(MM 
managerMM 
.MM 
RoleMM 
!=MM 
RoleMM  $
.MM$ %
ManagerMM% ,
)MM, -
throwNN 
newNN 
ArgumentExceptionNN +
(NN+ ,
$strNN, S
)NNS T
;NNT U
varQQ 
activeAssignmentsQQ !
=QQ" #
awaitQQ$ )"
_managerTeamRepositoryQQ* @
.QQ@ A#
GetTeamByManagerIdAsyncQQA X
(QQX Y
	managerIdQQY b
)QQb c
;QQc d
ifRR 
(RR 
activeAssignmentsRR !
.RR! "
AnyRR" %
(RR% &
)RR& '
)RR' (
{SS 
throwTT 
newTT 
ArgumentExceptionTT +
(TT+ ,
$"TT, .
$strTT. L
{TTL M
activeAssignmentsTTM ^
.TT^ _
CountTT_ d
(TTd e
)TTe f
}TTf g
$str	TTg ü
"
TTü †
)
TT† °
;
TT° ¢
}UU 
managerXX 
.XX 
RoleXX 
=XX 
RoleXX 
.XX  
EmployeeXX  (
;XX( )
managerYY 
.YY 
	UpdatedAtYY 
=YY 
DateTimeYY  (
.YY( )
UtcNowYY) /
;YY/ 0
var[[ 
updatedUser[[ 
=[[ 
await[[ #
_userRepository[[$ 3
.[[3 4
UpdateUserAsync[[4 C
([[C D
manager[[D K
)[[K L
;[[L M
try^^ 
{__ 
await`` 
_emailService`` #
.``# $$
SendRoleChangeEmailAsync``$ <
(``< =
updatedUseraa 
.aa  
Emailaa  %
,aa% &
updatedUserbb 
.bb  
FullNamebb  (
,bb( )
$strcc 
,cc 
reasondd 
)ee 
;ee 
}ff 
catchgg 
(gg 
	Exceptiongg 
exgg 
)gg  
{hh 
Consoleii 
.ii 
	WriteLineii !
(ii! "
$"ii" $
$strii$ C
{iiC D
exiiD F
.iiF G
MessageiiG N
}iiN O
"iiO P
)iiP Q
;iiQ R
}jj 
returnll 
MapToUserDTOll 
(ll  
updatedUserll  +
)ll+ ,
;ll, -
}mm 	
publicoo 
asyncoo 
Taskoo 
<oo 
IEnumerableoo %
<oo% &
ManagerTeamDTOoo& 4
>oo4 5
>oo5 6)
AssignEmployeesToManagerAsyncoo7 T
(ooT U&
AssignEmployeeToManagerDTOooU o
dtooop s
,oos t
intoou x
adminId	ooy Ä
)
ooÄ Å
{pp 	
ifrr 
(rr 
dtorr 
.rr 
	ManagerIdrr 
<=rr  
$numrr! "
)rr" #
throwss 
newss 
ArgumentExceptionss +
(ss+ ,
$strss, K
)ssK L
;ssL M
ifuu 
(uu 
!uu 
dtouu 
.uu 
EmployeeIdsuu  
.uu  !
Anyuu! $
(uu$ %
)uu% &
)uu& '
throwvv 
newvv 
ArgumentExceptionvv +
(vv+ ,
$strvv, U
)vvU V
;vvV W
ifxx 
(xx 
adminIdxx 
<=xx 
$numxx 
)xx 
throwyy 
newyy 
ArgumentExceptionyy +
(yy+ ,
$stryy, I
)yyI J
;yyJ K
var{{ 
manager{{ 
={{ 
await{{ 
_userRepository{{  /
.{{/ 0
GetUserByIdAsync{{0 @
({{@ A
dto{{A D
.{{D E
	ManagerId{{E N
){{N O
;{{O P
if|| 
(|| 
manager|| 
==|| 
null|| 
||||  "
manager||# *
.||* +
Role||+ /
!=||0 2
Role||3 7
.||7 8
Manager||8 ?
||||@ B
!||C D
manager||D K
.||K L
IsActive||L T
)||T U
throw}} 
new}} 
ArgumentException}} +
(}}+ ,
$str}}, H
)}}H I
;}}I J
var 
assignments 
= 
new !
List" &
<& '
ManagerTeamDTO' 5
>5 6
(6 7
)7 8
;8 9
foreach
ÅÅ 
(
ÅÅ 
var
ÅÅ 

employeeId
ÅÅ #
in
ÅÅ$ &
dto
ÅÅ' *
.
ÅÅ* +
EmployeeIds
ÅÅ+ 6
.
ÅÅ6 7
Distinct
ÅÅ7 ?
(
ÅÅ? @
)
ÅÅ@ A
)
ÅÅA B
{
ÇÇ 
var
ÑÑ 
employee
ÑÑ 
=
ÑÑ 
await
ÑÑ $
_userRepository
ÑÑ% 4
.
ÑÑ4 5
GetUserByIdAsync
ÑÑ5 E
(
ÑÑE F

employeeId
ÑÑF P
)
ÑÑP Q
;
ÑÑQ R
if
ÖÖ 
(
ÖÖ 
employee
ÖÖ 
==
ÖÖ 
null
ÖÖ  $
||
ÖÖ% '
employee
ÖÖ( 0
.
ÖÖ0 1
Role
ÖÖ1 5
!=
ÖÖ6 8
Role
ÖÖ9 =
.
ÖÖ= >
Employee
ÖÖ> F
||
ÖÖG I
!
ÖÖJ K
employee
ÖÖK S
.
ÖÖS T
IsActive
ÖÖT \
)
ÖÖ\ ]
{
ÜÜ 
throw
áá 
new
áá 
ArgumentException
áá /
(
áá/ 0
$"
áá0 2
$str
áá2 C
{
ááC D

employeeId
ááD N
}
ááN O
$str
ááO g
"
áág h
)
ááh i
;
áái j
}
àà 
var
ãã  
existingAssignment
ãã &
=
ãã' (
await
ãã) .$
_managerTeamRepository
ãã/ E
.
ããE F.
 IsEmployeeAssignedToManagerAsync
ããF f
(
ããf g
dto
ããg j
.
ããj k
	ManagerId
ããk t
,
ããt u

employeeIdããv Ä
)ããÄ Å
;ããÅ Ç
if
åå 
(
åå  
existingAssignment
åå &
)
åå& '
{
çç 
throw
éé 
new
éé 
ArgumentException
éé /
(
éé/ 0
$"
éé0 2
$str
éé2 ;
{
éé; <
employee
éé< D
.
ééD E
FullName
ééE M
}
ééM N
$str
ééN s
"
éés t
)
éét u
;
ééu v
}
èè 
var
íí 
managerTeam
íí 
=
íí  !
new
íí" %
ManagerTeam
íí& 1
{
ìì 
	ManagerId
îî 
=
îî 
dto
îî  #
.
îî# $
	ManagerId
îî$ -
,
îî- .

EmployeeId
ïï 
=
ïï  

employeeId
ïï! +
,
ïï+ ,
AssignedByAdminId
ññ %
=
ññ& '
adminId
ññ( /
,
ññ/ 0
Notes
óó 
=
óó 
dto
óó 
.
óó  
Notes
óó  %
}
òò 
;
òò 
var
öö 
created
öö 
=
öö 
await
öö #$
_managerTeamRepository
öö$ :
.
öö: ;'
CreateTeamAssignmentAsync
öö; T
(
ööT U
managerTeam
ööU `
)
öö` a
;
ööa b
assignments
õõ 
.
õõ 
Add
õõ 
(
õõ  !
MapToManagerTeamDTO
õõ  3
(
õõ3 4
created
õõ4 ;
)
õõ; <
)
õõ< =
;
õõ= >
try
ûû 
{
üü 
await
†† 
_emailService
†† '
.
††' (*
SendTeamAssignmentEmailAsync
††( D
(
††D E
employee
°°  
.
°°  !
Email
°°! &
,
°°& '
employee
¢¢  
.
¢¢  !
FullName
¢¢! )
,
¢¢) *
manager
££ 
.
££  
FullName
££  (
)
§§ 
;
§§ 
}
•• 
catch
¶¶ 
(
¶¶ 
	Exception
¶¶  
ex
¶¶! #
)
¶¶# $
{
ßß 
Console
®® 
.
®® 
	WriteLine
®® %
(
®®% &
$"
®®& (
$str
®®( I
{
®®I J
ex
®®J L
.
®®L M
Message
®®M T
}
®®T U
"
®®U V
)
®®V W
;
®®W X
}
©© 
}
™™ 
return
¨¨ 
assignments
¨¨ 
;
¨¨ 
}
≠≠ 	
public
ØØ 
async
ØØ 
Task
ØØ 
<
ØØ 
bool
ØØ 
>
ØØ .
 UnassignEmployeeFromManagerAsync
ØØ  @
(
ØØ@ A
int
ØØA D
managerTeamId
ØØE R
,
ØØR S
string
ØØT Z
?
ØØZ [
reason
ØØ\ b
)
ØØb c
{
∞∞ 	
if
±± 
(
±± 
managerTeamId
±± 
<=
±±  
$num
±±! "
)
±±" #
throw
≤≤ 
new
≤≤ 
ArgumentException
≤≤ +
(
≤≤+ ,
$str
≤≤, P
)
≤≤P Q
;
≤≤Q R
var
¥¥ 

assignment
¥¥ 
=
¥¥ 
await
¥¥ "$
_managerTeamRepository
¥¥# 9
.
¥¥9 :%
GetManagerTeamByIdAsync
¥¥: Q
(
¥¥Q R
managerTeamId
¥¥R _
)
¥¥_ `
;
¥¥` a
if
µµ 
(
µµ 

assignment
µµ 
==
µµ 
null
µµ "
)
µµ" #
throw
∂∂ 
new
∂∂ 
ArgumentException
∂∂ +
(
∂∂+ ,
$str
∂∂, H
)
∂∂H I
;
∂∂I J
if
∏∏ 
(
∏∏ 
!
∏∏ 

assignment
∏∏ 
.
∏∏ 
IsActive
∏∏ $
)
∏∏$ %
throw
ππ 
new
ππ 
ArgumentException
ππ +
(
ππ+ ,
$str
ππ, R
)
ππR S
;
ππS T
var
ªª 
result
ªª 
=
ªª 
await
ªª $
_managerTeamRepository
ªª 5
.
ªª5 6+
DeactivateTeamAssignmentAsync
ªª6 S
(
ªªS T
managerTeamId
ªªT a
,
ªªa b
reason
ªªc i
)
ªªi j
;
ªªj k
if
ΩΩ 
(
ΩΩ 
result
ΩΩ 
)
ΩΩ 
{
ææ 
try
¿¿ 
{
¡¡ 
await
¬¬ 
_emailService
¬¬ '
.
¬¬' (,
SendTeamUnassignmentEmailAsync
¬¬( F
(
¬¬F G

assignment
√√ "
.
√√" #
Employee
√√# +
.
√√+ ,
Email
√√, 1
,
√√1 2

assignment
ƒƒ "
.
ƒƒ" #
Employee
ƒƒ# +
.
ƒƒ+ ,
FullName
ƒƒ, 4
,
ƒƒ4 5

assignment
≈≈ "
.
≈≈" #
Manager
≈≈# *
.
≈≈* +
FullName
≈≈+ 3
,
≈≈3 4
reason
∆∆ 
)
«« 
;
«« 
}
»» 
catch
…… 
(
…… 
	Exception
……  
ex
……! #
)
……# $
{
   
Console
ÀÀ 
.
ÀÀ 
	WriteLine
ÀÀ %
(
ÀÀ% &
$"
ÀÀ& (
$str
ÀÀ( K
{
ÀÀK L
ex
ÀÀL N
.
ÀÀN O
Message
ÀÀO V
}
ÀÀV W
"
ÀÀW X
)
ÀÀX Y
;
ÀÀY Z
}
ÃÃ 
}
ÕÕ 
return
œœ 
result
œœ 
;
œœ 
}
–– 	
public
““ 
async
““ 
Task
““ 
<
““ 
TeamOverviewDTO
““ )
>
““) *"
GetTeamOverviewAsync
““+ ?
(
““? @
)
““@ A
{
”” 	
var
‘‘ 
managersWithTeams
‘‘ !
=
‘‘" #
await
‘‘$ )*
GetAllManagersWithTeamsAsync
‘‘* F
(
‘‘F G
)
‘‘G H
;
‘‘H I
var
’’ !
unassignedEmployees
’’ #
=
’’$ %
await
’’& +)
GetUnassignedEmployeesAsync
’’, G
(
’’G H
)
’’H I
;
’’I J
return
◊◊ 
new
◊◊ 
TeamOverviewDTO
◊◊ &
{
ÿÿ 
TotalManagers
ŸŸ 
=
ŸŸ 
managersWithTeams
ŸŸ  1
.
ŸŸ1 2
Count
ŸŸ2 7
(
ŸŸ7 8
)
ŸŸ8 9
,
ŸŸ9 :
TotalEmployees
⁄⁄ 
=
⁄⁄  
managersWithTeams
⁄⁄! 2
.
⁄⁄2 3
Sum
⁄⁄3 6
(
⁄⁄6 7
m
⁄⁄7 8
=>
⁄⁄9 ;
m
⁄⁄< =
.
⁄⁄= >
TotalEmployees
⁄⁄> L
)
⁄⁄L M
+
⁄⁄N O!
unassignedEmployees
⁄⁄P c
.
⁄⁄c d
Count
⁄⁄d i
(
⁄⁄i j
)
⁄⁄j k
,
⁄⁄k l!
UnassignedEmployees
€€ #
=
€€$ %!
unassignedEmployees
€€& 9
.
€€9 :
Count
€€: ?
(
€€? @
)
€€@ A
,
€€A B
Managers
‹‹ 
=
‹‹ 
managersWithTeams
‹‹ ,
.
‹‹, -
ToList
‹‹- 3
(
‹‹3 4
)
‹‹4 5
,
‹‹5 6%
UnassignedEmployeesList
›› '
=
››( )!
unassignedEmployees
››* =
.
››= >
ToList
››> D
(
››D E
)
››E F
}
ﬁﬁ 
;
ﬁﬁ 
}
ﬂﬂ 	
public
·· 
async
·· 
Task
·· 
<
··  
ManagerWithTeamDTO
·· ,
?
··, -
>
··- .%
GetManagerWithTeamAsync
··/ F
(
··F G
int
··G J
	managerId
··K T
)
··T U
{
‚‚ 	
if
„„ 
(
„„ 
	managerId
„„ 
<=
„„ 
$num
„„ 
)
„„ 
return
„„  &
null
„„' +
;
„„+ ,
var
ÂÂ 
manager
ÂÂ 
=
ÂÂ 
await
ÂÂ 
_userRepository
ÂÂ  /
.
ÂÂ/ 0
GetUserByIdAsync
ÂÂ0 @
(
ÂÂ@ A
	managerId
ÂÂA J
)
ÂÂJ K
;
ÂÂK L
if
ÊÊ 
(
ÊÊ 
manager
ÊÊ 
==
ÊÊ 
null
ÊÊ 
||
ÊÊ  "
manager
ÊÊ# *
.
ÊÊ* +
Role
ÊÊ+ /
!=
ÊÊ0 2
Role
ÊÊ3 7
.
ÊÊ7 8
Manager
ÊÊ8 ?
)
ÊÊ? @
return
ÊÊA G
null
ÊÊH L
;
ÊÊL M
var
ËË 
teamAssignments
ËË 
=
ËË  !
await
ËË" '$
_managerTeamRepository
ËË( >
.
ËË> ?%
GetTeamByManagerIdAsync
ËË? V
(
ËËV W
	managerId
ËËW `
)
ËË` a
;
ËËa b
var
ÈÈ 
teamMembers
ÈÈ 
=
ÈÈ 
teamAssignments
ÈÈ -
.
ÈÈ- .
Select
ÈÈ. 4
(
ÈÈ4 5
ta
ÈÈ5 7
=>
ÈÈ8 :
new
ÈÈ; >
EmployeeBasicDTO
ÈÈ? O
{
ÍÍ 
UserId
ÎÎ 
=
ÎÎ 
ta
ÎÎ 
.
ÎÎ 
Employee
ÎÎ $
.
ÎÎ$ %
UserId
ÎÎ% +
,
ÎÎ+ ,
FullName
ÏÏ 
=
ÏÏ 
ta
ÏÏ 
.
ÏÏ 
Employee
ÏÏ &
.
ÏÏ& '
FullName
ÏÏ' /
,
ÏÏ/ 0
Email
ÌÌ 
=
ÌÌ 
ta
ÌÌ 
.
ÌÌ 
Employee
ÌÌ #
.
ÌÌ# $
Email
ÌÌ$ )
,
ÌÌ) *
DepartmentName
ÓÓ 
=
ÓÓ  
ta
ÓÓ! #
.
ÓÓ# $
Employee
ÓÓ$ ,
.
ÓÓ, -

Department
ÓÓ- 7
?
ÓÓ7 8
.
ÓÓ8 9
Name
ÓÓ9 =
,
ÓÓ= >
DesignationTitle
ÔÔ  
=
ÔÔ! "
ta
ÔÔ# %
.
ÔÔ% &
Employee
ÔÔ& .
.
ÔÔ. /
Designation
ÔÔ/ :
?
ÔÔ: ;
.
ÔÔ; <
Title
ÔÔ< A
,
ÔÔA B
AssignedDate
 
=
 
ta
 !
.
! "
AssignedDate
" .
,
. /
ManagerNames
ÒÒ 
=
ÒÒ 
new
ÒÒ "
List
ÒÒ# '
<
ÒÒ' (
string
ÒÒ( .
>
ÒÒ. /
{
ÒÒ0 1
manager
ÒÒ2 9
.
ÒÒ9 :
FullName
ÒÒ: B
}
ÒÒC D
}
ÚÚ 
)
ÚÚ 
.
ÚÚ 
ToList
ÚÚ 
(
ÚÚ 
)
ÚÚ 
;
ÚÚ 
return
ÙÙ 
new
ÙÙ  
ManagerWithTeamDTO
ÙÙ )
{
ıı 
UserId
ˆˆ 
=
ˆˆ 
manager
ˆˆ  
.
ˆˆ  !
UserId
ˆˆ! '
,
ˆˆ' (
FullName
˜˜ 
=
˜˜ 
manager
˜˜ "
.
˜˜" #
FullName
˜˜# +
,
˜˜+ ,
Email
¯¯ 
=
¯¯ 
manager
¯¯ 
.
¯¯  
Email
¯¯  %
,
¯¯% &
DepartmentName
˘˘ 
=
˘˘  
manager
˘˘! (
.
˘˘( )

Department
˘˘) 3
?
˘˘3 4
.
˘˘4 5
Name
˘˘5 9
,
˘˘9 :
DesignationTitle
˙˙  
=
˙˙! "
manager
˙˙# *
.
˙˙* +
Designation
˙˙+ 6
?
˙˙6 7
.
˙˙7 8
Title
˙˙8 =
,
˙˙= >
TotalEmployees
˚˚ 
=
˚˚  
teamMembers
˚˚! ,
.
˚˚, -
Count
˚˚- 2
,
˚˚2 3
TeamMembers
¸¸ 
=
¸¸ 
teamMembers
¸¸ )
,
¸¸) *#
PromotedToManagerDate
˝˝ %
=
˝˝& '
manager
˝˝( /
.
˝˝/ 0
	UpdatedAt
˝˝0 9
}
˛˛ 
;
˛˛ 
}
ˇˇ 	
public
ÅÅ 
async
ÅÅ 
Task
ÅÅ 
<
ÅÅ 
IEnumerable
ÅÅ %
<
ÅÅ% &
EmployeeBasicDTO
ÅÅ& 6
>
ÅÅ6 7
>
ÅÅ7 8)
GetUnassignedEmployeesAsync
ÅÅ9 T
(
ÅÅT U
)
ÅÅU V
{
ÇÇ 	
var
ÉÉ 
unassignedUsers
ÉÉ 
=
ÉÉ  !
await
ÉÉ" '$
_managerTeamRepository
ÉÉ( >
.
ÉÉ> ?)
GetUnassignedEmployeesAsync
ÉÉ? Z
(
ÉÉZ [
)
ÉÉ[ \
;
ÉÉ\ ]
return
ÖÖ 
unassignedUsers
ÖÖ "
.
ÖÖ" #
Select
ÖÖ# )
(
ÖÖ) *
u
ÖÖ* +
=>
ÖÖ, .
new
ÖÖ/ 2
EmployeeBasicDTO
ÖÖ3 C
{
ÜÜ 
UserId
áá 
=
áá 
u
áá 
.
áá 
UserId
áá !
,
áá! "
FullName
àà 
=
àà 
u
àà 
.
àà 
FullName
àà %
,
àà% &
Email
ââ 
=
ââ 
u
ââ 
.
ââ 
Email
ââ 
,
ââ  
DepartmentName
ää 
=
ää  
u
ää! "
.
ää" #

Department
ää# -
?
ää- .
.
ää. /
Name
ää/ 3
,
ää3 4
DesignationTitle
ãã  
=
ãã! "
u
ãã# $
.
ãã$ %
Designation
ãã% 0
?
ãã0 1
.
ãã1 2
Title
ãã2 7
,
ãã7 8
AssignedDate
åå 
=
åå 
DateTime
åå '
.
åå' (
MinValue
åå( 0
,
åå0 1
ManagerNames
çç 
=
çç 
new
çç "
List
çç# '
<
çç' (
string
çç( .
>
çç. /
(
çç/ 0
)
çç0 1
}
éé 
)
éé 
;
éé 
}
èè 	
public
ëë 
async
ëë 
Task
ëë 
<
ëë 
IEnumerable
ëë %
<
ëë% & 
ManagerWithTeamDTO
ëë& 8
>
ëë8 9
>
ëë9 :*
GetAllManagersWithTeamsAsync
ëë; W
(
ëëW X
)
ëëX Y
{
íí 	
var
ìì 
managers
ìì 
=
ìì 
await
ìì  $
_managerTeamRepository
ìì! 7
.
ìì7 8+
GetManagersWithTeamCountAsync
ìì8 U
(
ììU V
)
ììV W
;
ììW X
var
îî 
result
îî 
=
îî 
new
îî 
List
îî !
<
îî! " 
ManagerWithTeamDTO
îî" 4
>
îî4 5
(
îî5 6
)
îî6 7
;
îî7 8
foreach
ññ 
(
ññ 
var
ññ 
manager
ññ  
in
ññ! #
managers
ññ$ ,
)
ññ, -
{
óó 
var
òò 
teamAssignments
òò #
=
òò$ %
await
òò& +$
_managerTeamRepository
òò, B
.
òòB C%
GetTeamByManagerIdAsync
òòC Z
(
òòZ [
manager
òò[ b
.
òòb c
UserId
òòc i
)
òòi j
;
òòj k
var
ôô 
teamMembers
ôô 
=
ôô  !
teamAssignments
ôô" 1
.
ôô1 2
Select
ôô2 8
(
ôô8 9
ta
ôô9 ;
=>
ôô< >
new
ôô? B
EmployeeBasicDTO
ôôC S
{
öö 
UserId
õõ 
=
õõ 
ta
õõ 
.
õõ  
Employee
õõ  (
.
õõ( )
UserId
õõ) /
,
õõ/ 0
FullName
úú 
=
úú 
ta
úú !
.
úú! "
Employee
úú" *
.
úú* +
FullName
úú+ 3
,
úú3 4
Email
ùù 
=
ùù 
ta
ùù 
.
ùù 
Employee
ùù '
.
ùù' (
Email
ùù( -
,
ùù- .
DepartmentName
ûû "
=
ûû# $
ta
ûû% '
.
ûû' (
Employee
ûû( 0
.
ûû0 1

Department
ûû1 ;
?
ûû; <
.
ûû< =
Name
ûû= A
,
ûûA B
DesignationTitle
üü $
=
üü% &
ta
üü' )
.
üü) *
Employee
üü* 2
.
üü2 3
Designation
üü3 >
?
üü> ?
.
üü? @
Title
üü@ E
,
üüE F
AssignedDate
††  
=
††! "
ta
††# %
.
††% &
AssignedDate
††& 2
,
††2 3
ManagerNames
°°  
=
°°! "
new
°°# &
List
°°' +
<
°°+ ,
string
°°, 2
>
°°2 3
{
°°4 5
manager
°°6 =
.
°°= >
FullName
°°> F
}
°°G H
}
¢¢ 
)
¢¢ 
.
¢¢ 
ToList
¢¢ 
(
¢¢ 
)
¢¢ 
;
¢¢ 
result
§§ 
.
§§ 
Add
§§ 
(
§§ 
new
§§  
ManagerWithTeamDTO
§§ 1
{
•• 
UserId
¶¶ 
=
¶¶ 
manager
¶¶ $
.
¶¶$ %
UserId
¶¶% +
,
¶¶+ ,
FullName
ßß 
=
ßß 
manager
ßß &
.
ßß& '
FullName
ßß' /
,
ßß/ 0
Email
®® 
=
®® 
manager
®® #
.
®®# $
Email
®®$ )
,
®®) *
DepartmentName
©© "
=
©©# $
manager
©©% ,
.
©©, -

Department
©©- 7
?
©©7 8
.
©©8 9
Name
©©9 =
,
©©= >
DesignationTitle
™™ $
=
™™% &
manager
™™' .
.
™™. /
Designation
™™/ :
?
™™: ;
.
™™; <
Title
™™< A
,
™™A B
TotalEmployees
´´ "
=
´´# $
teamMembers
´´% 0
.
´´0 1
Count
´´1 6
,
´´6 7
TeamMembers
¨¨ 
=
¨¨  !
teamMembers
¨¨" -
,
¨¨- .#
PromotedToManagerDate
≠≠ )
=
≠≠* +
manager
≠≠, 3
.
≠≠3 4
	UpdatedAt
≠≠4 =
}
ÆÆ 
)
ÆÆ 
;
ÆÆ 
}
ØØ 
return
±± 
result
±± 
;
±± 
}
≤≤ 	
public
¥¥ 
async
¥¥ 
Task
¥¥ 
<
¥¥ 
IEnumerable
¥¥ %
<
¥¥% &
EmployeeBasicDTO
¥¥& 6
>
¥¥6 7
>
¥¥7 8(
GetEmployeesByManagerAsync
¥¥9 S
(
¥¥S T
int
¥¥T W
	managerId
¥¥X a
)
¥¥a b
{
µµ 	
var
∂∂ 
teamAssignments
∂∂ 
=
∂∂  !
await
∂∂" '$
_managerTeamRepository
∂∂( >
.
∂∂> ?%
GetTeamByManagerIdAsync
∂∂? V
(
∂∂V W
	managerId
∂∂W `
)
∂∂` a
;
∂∂a b
var
∑∑ 
manager
∑∑ 
=
∑∑ 
await
∑∑ 
_userRepository
∑∑  /
.
∑∑/ 0
GetUserByIdAsync
∑∑0 @
(
∑∑@ A
	managerId
∑∑A J
)
∑∑J K
;
∑∑K L
return
ππ 
teamAssignments
ππ "
.
ππ" #
Select
ππ# )
(
ππ) *
ta
ππ* ,
=>
ππ- /
new
ππ0 3
EmployeeBasicDTO
ππ4 D
{
∫∫ 
UserId
ªª 
=
ªª 
ta
ªª 
.
ªª 
Employee
ªª $
.
ªª$ %
UserId
ªª% +
,
ªª+ ,
FullName
ºº 
=
ºº 
ta
ºº 
.
ºº 
Employee
ºº &
.
ºº& '
FullName
ºº' /
,
ºº/ 0
Email
ΩΩ 
=
ΩΩ 
ta
ΩΩ 
.
ΩΩ 
Employee
ΩΩ #
.
ΩΩ# $
Email
ΩΩ$ )
,
ΩΩ) *
DepartmentName
ææ 
=
ææ  
ta
ææ! #
.
ææ# $
Employee
ææ$ ,
.
ææ, -

Department
ææ- 7
?
ææ7 8
.
ææ8 9
Name
ææ9 =
,
ææ= >
DesignationTitle
øø  
=
øø! "
ta
øø# %
.
øø% &
Employee
øø& .
.
øø. /
Designation
øø/ :
?
øø: ;
.
øø; <
Title
øø< A
,
øøA B
AssignedDate
¿¿ 
=
¿¿ 
ta
¿¿ !
.
¿¿! "
AssignedDate
¿¿" .
,
¿¿. /
ManagerNames
¡¡ 
=
¡¡ 
new
¡¡ "
List
¡¡# '
<
¡¡' (
string
¡¡( .
>
¡¡. /
{
¡¡0 1
manager
¡¡2 9
?
¡¡9 :
.
¡¡: ;
FullName
¡¡; C
??
¡¡D F
$str
¡¡G P
}
¡¡Q R
}
¬¬ 
)
¬¬ 
;
¬¬ 
}
√√ 	
public
≈≈ 
async
≈≈ 
Task
≈≈ 
<
≈≈ 
IEnumerable
≈≈ %
<
≈≈% &
string
≈≈& ,
>
≈≈, -
>
≈≈- .,
GetManagerNamesByEmployeeAsync
≈≈/ M
(
≈≈M N
int
≈≈N Q

employeeId
≈≈R \
)
≈≈\ ]
{
∆∆ 	
var
««  
managerAssignments
«« "
=
««# $
await
««% *$
_managerTeamRepository
««+ A
.
««A B*
GetManagersByEmployeeIdAsync
««B ^
(
««^ _

employeeId
««_ i
)
««i j
;
««j k
return
»»  
managerAssignments
»» %
.
»»% &
Select
»»& ,
(
»», -
ma
»»- /
=>
»»0 2
ma
»»3 5
.
»»5 6
Manager
»»6 =
.
»»= >
FullName
»»> F
)
»»F G
;
»»G H
}
…… 	
public
ÀÀ 
async
ÀÀ 
Task
ÀÀ 
<
ÀÀ 
bool
ÀÀ 
>
ÀÀ #
ReassignEmployeeAsync
ÀÀ  5
(
ÀÀ5 6
int
ÀÀ6 9

employeeId
ÀÀ: D
,
ÀÀD E
int
ÀÀF I
fromManagerId
ÀÀJ W
,
ÀÀW X
int
ÀÀY \
toManagerId
ÀÀ] h
,
ÀÀh i
int
ÀÀj m
adminId
ÀÀn u
,
ÀÀu v
string
ÀÀw }
?
ÀÀ} ~
notesÀÀ Ñ
)ÀÀÑ Ö
{
ÃÃ 	
if
ŒŒ 
(
ŒŒ 

employeeId
ŒŒ 
<=
ŒŒ 
$num
ŒŒ 
||
ŒŒ  "
fromManagerId
ŒŒ# 0
<=
ŒŒ1 3
$num
ŒŒ4 5
||
ŒŒ6 8
toManagerId
ŒŒ9 D
<=
ŒŒE G
$num
ŒŒH I
||
ŒŒJ L
adminId
ŒŒM T
<=
ŒŒU W
$num
ŒŒX Y
)
ŒŒY Z
throw
œœ 
new
œœ 
ArgumentException
œœ +
(
œœ+ ,
$str
œœ, U
)
œœU V
;
œœV W
if
—— 
(
—— 
fromManagerId
—— 
==
——  
toManagerId
——! ,
)
——, -
throw
““ 
new
““ 
ArgumentException
““ +
(
““+ ,
$str
““, a
)
““a b
;
““b c
var
’’  
existingAssignment
’’ "
=
’’# $
await
’’% *$
_managerTeamRepository
’’+ A
.
’’A B%
GetTeamByManagerIdAsync
’’B Y
(
’’Y Z
fromManagerId
’’Z g
)
’’g h
;
’’h i
var
÷÷ 

assignment
÷÷ 
=
÷÷  
existingAssignment
÷÷ /
.
÷÷/ 0
FirstOrDefault
÷÷0 >
(
÷÷> ?
ea
÷÷? A
=>
÷÷B D
ea
÷÷E G
.
÷÷G H

EmployeeId
÷÷H R
==
÷÷S U

employeeId
÷÷V `
&&
÷÷a c
ea
÷÷d f
.
÷÷f g
IsActive
÷÷g o
)
÷÷o p
;
÷÷p q
if
ÿÿ 
(
ÿÿ 

assignment
ÿÿ 
==
ÿÿ 
null
ÿÿ "
)
ÿÿ" #
throw
ŸŸ 
new
ŸŸ 
ArgumentException
ŸŸ +
(
ŸŸ+ ,
$str
ŸŸ, `
)
ŸŸ` a
;
ŸŸa b
await
‹‹ $
_managerTeamRepository
‹‹ (
.
‹‹( )+
DeactivateTeamAssignmentAsync
‹‹) F
(
‹‹F G

assignment
‹‹G Q
.
‹‹Q R
ManagerTeamId
‹‹R _
,
‹‹_ `
$str‹‹a Ä
)‹‹Ä Å
;‹‹Å Ç
var
ﬂﬂ 
newAssignment
ﬂﬂ 
=
ﬂﬂ 
new
ﬂﬂ  #
ManagerTeam
ﬂﬂ$ /
{
‡‡ 
	ManagerId
·· 
=
·· 
toManagerId
·· '
,
··' (

EmployeeId
‚‚ 
=
‚‚ 

employeeId
‚‚ '
,
‚‚' (
AssignedByAdminId
„„ !
=
„„" #
adminId
„„$ +
,
„„+ ,
Notes
‰‰ 
=
‰‰ 
notes
‰‰ 
??
‰‰  
$str
‰‰! B
}
ÂÂ 
;
ÂÂ 
await
ÁÁ $
_managerTeamRepository
ÁÁ (
.
ÁÁ( )'
CreateTeamAssignmentAsync
ÁÁ) B
(
ÁÁB C
newAssignment
ÁÁC P
)
ÁÁP Q
;
ÁÁQ R
try
ÍÍ 
{
ÎÎ 
var
ÏÏ 
employee
ÏÏ 
=
ÏÏ 
await
ÏÏ $
_userRepository
ÏÏ% 4
.
ÏÏ4 5
GetUserByIdAsync
ÏÏ5 E
(
ÏÏE F

employeeId
ÏÏF P
)
ÏÏP Q
;
ÏÏQ R
var
ÌÌ 

newManager
ÌÌ 
=
ÌÌ  
await
ÌÌ! &
_userRepository
ÌÌ' 6
.
ÌÌ6 7
GetUserByIdAsync
ÌÌ7 G
(
ÌÌG H
toManagerId
ÌÌH S
)
ÌÌS T
;
ÌÌT U
if
ÔÔ 
(
ÔÔ 
employee
ÔÔ 
!=
ÔÔ 
null
ÔÔ  $
&&
ÔÔ% '

newManager
ÔÔ( 2
!=
ÔÔ3 5
null
ÔÔ6 :
)
ÔÔ: ;
{
 
await
ÒÒ 
_emailService
ÒÒ '
.
ÒÒ' (,
SendTeamReassignmentEmailAsync
ÒÒ( F
(
ÒÒF G
employee
ÚÚ  
.
ÚÚ  !
Email
ÚÚ! &
,
ÚÚ& '
employee
ÛÛ  
.
ÛÛ  !
FullName
ÛÛ! )
,
ÛÛ) *

newManager
ÙÙ "
.
ÙÙ" #
FullName
ÙÙ# +
)
ıı 
;
ıı 
}
ˆˆ 
}
˜˜ 
catch
¯¯ 
(
¯¯ 
	Exception
¯¯ 
ex
¯¯ 
)
¯¯  
{
˘˘ 
Console
˙˙ 
.
˙˙ 
	WriteLine
˙˙ !
(
˙˙! "
$"
˙˙" $
$str
˙˙$ G
{
˙˙G H
ex
˙˙H J
.
˙˙J K
Message
˙˙K R
}
˙˙R S
"
˙˙S T
)
˙˙T U
;
˙˙U V
}
˚˚ 
return
˝˝ 
true
˝˝ 
;
˝˝ 
}
˛˛ 	
private
ÅÅ 
static
ÅÅ 
UserDTO
ÅÅ 
MapToUserDTO
ÅÅ +
(
ÅÅ+ ,
User
ÅÅ, 0
user
ÅÅ1 5
)
ÅÅ5 6
{
ÇÇ 	
return
ÉÉ 
new
ÉÉ 
UserDTO
ÉÉ 
{
ÑÑ 
UserId
ÖÖ 
=
ÖÖ 
user
ÖÖ 
.
ÖÖ 
UserId
ÖÖ $
,
ÖÖ$ %
FullName
ÜÜ 
=
ÜÜ 
user
ÜÜ 
.
ÜÜ  
FullName
ÜÜ  (
,
ÜÜ( )
Email
áá 
=
áá 
user
áá 
.
áá 
Email
áá "
,
áá" #
Role
àà 
=
àà 
user
àà 
.
àà 
Role
àà  
.
àà  !
ToString
àà! )
(
àà) *
)
àà* +
,
àà+ ,
IsActive
ââ 
=
ââ 
user
ââ 
.
ââ  
IsActive
ââ  (
,
ââ( )!
IsTemporaryPassword
ää #
=
ää$ %
user
ää& *
.
ää* +!
IsTemporaryPassword
ää+ >
,
ää> ?
DepartmentName
ãã 
=
ãã  
user
ãã! %
.
ãã% &

Department
ãã& 0
?
ãã0 1
.
ãã1 2
Name
ãã2 6
,
ãã6 7
DesignationTitle
åå  
=
åå! "
user
åå# '
.
åå' (
Designation
åå( 3
?
åå3 4
.
åå4 5
Title
åå5 :
,
åå: ;
	CreatedAt
çç 
=
çç 
user
çç  
.
çç  !
	CreatedAt
çç! *
}
éé 
;
éé 
}
èè 	
private
ëë 
static
ëë 
ManagerTeamDTO
ëë %!
MapToManagerTeamDTO
ëë& 9
(
ëë9 :
ManagerTeam
ëë: E
managerTeam
ëëF Q
)
ëëQ R
{
íí 	
return
ìì 
new
ìì 
ManagerTeamDTO
ìì %
{
îî 
ManagerTeamId
ïï 
=
ïï 
managerTeam
ïï  +
.
ïï+ ,
ManagerTeamId
ïï, 9
,
ïï9 :
	ManagerId
ññ 
=
ññ 
managerTeam
ññ '
.
ññ' (
	ManagerId
ññ( 1
,
ññ1 2
ManagerName
óó 
=
óó 
managerTeam
óó )
.
óó) *
Manager
óó* 1
?
óó1 2
.
óó2 3
FullName
óó3 ;
??
óó< >
$str
óó? H
,
óóH I
ManagerEmail
òò 
=
òò 
managerTeam
òò *
.
òò* +
Manager
òò+ 2
?
òò2 3
.
òò3 4
Email
òò4 9
??
òò: <
$str
òò= F
,
òòF G

EmployeeId
ôô 
=
ôô 
managerTeam
ôô (
.
ôô( )

EmployeeId
ôô) 3
,
ôô3 4
EmployeeName
öö 
=
öö 
managerTeam
öö *
.
öö* +
Employee
öö+ 3
?
öö3 4
.
öö4 5
FullName
öö5 =
??
öö> @
$str
ööA J
,
ööJ K
EmployeeEmail
õõ 
=
õõ 
managerTeam
õõ  +
.
õõ+ ,
Employee
õõ, 4
?
õõ4 5
.
õõ5 6
Email
õõ6 ;
??
õõ< >
$str
õõ? H
,
õõH I
AssignedDate
úú 
=
úú 
managerTeam
úú *
.
úú* +
AssignedDate
úú+ 7
,
úú7 8
UnassignedDate
ùù 
=
ùù  
managerTeam
ùù! ,
.
ùù, -
UnassignedDate
ùù- ;
,
ùù; <
IsActive
ûû 
=
ûû 
managerTeam
ûû &
.
ûû& '
IsActive
ûû' /
,
ûû/ 0
Notes
üü 
=
üü 
managerTeam
üü #
.
üü# $
Notes
üü$ )
,
üü) *
AssignedByAdmin
†† 
=
††  !
managerTeam
††" -
.
††- .
AssignedByAdmin
††. =
?
††= >
.
††> ?
FullName
††? G
??
††H J
$str
††K T
}
°° 
;
°° 
}
¢¢ 	
}
££ 
}§§ ¥A
QD:\Training\Micro Project\MicroProject\OKRManagementSystem\Services\OtpService.cs
	namespace 	
OKRManagementSystem
 
. 
Services &
{ 
public 

class 

OtpService 
: 
IOtpService )
{		 
private

 
readonly

  
ApplicationDbContext

 -
_context

. 6
;

6 7
private 
readonly 
IEmailService &
_emailService' 4
;4 5
public 

OtpService 
(  
ApplicationDbContext .
context/ 6
,6 7
IEmailService8 E
emailServiceF R
)R S
{ 	
_context 
= 
context 
; 
_emailService 
= 
emailService (
;( )
} 	
public 
async 
Task 
< 
string  
>  !
GenerateOtpAsync" 2
(2 3
string3 9
email: ?
,? @
OtpTypeA H
typeI M
)M N
{ 	
var 
random 
= 
new 
Random #
(# $
)$ %
;% &
var 
otpCode 
= 
random  
.  !
Next! %
(% &
$num& ,
,, -
$num. 4
)4 5
.5 6
ToString6 >
(> ?
)? @
;@ A
var 
existingOtps 
= 
await $
_context% -
.- .
OtpVerifications. >
. 
Where 
( 
o 
=> 
o 
. 
Email #
==$ &
email' ,
&&- /
o0 1
.1 2
Type2 6
==7 9
type: >
&&? A
!B C
oC D
.D E
IsUsedE K
)K L
. 
ToListAsync 
( 
) 
; 
foreach 
( 
var 
otp 
in 
existingOtps  ,
), -
{ 
otp   
.   
IsUsed   
=   
true   !
;  ! "
}!! 
var$$ 
otpVerification$$ 
=$$  !
new$$" %
OtpVerification$$& 5
{%% 
Email&& 
=&& 
email&& 
,&& 
OtpCode'' 
='' 
otpCode'' !
,''! "
Type(( 
=(( 
type(( 
,(( 
	ExpiresAt)) 
=)) 
DateTime)) $
.))$ %
UtcNow))% +
.))+ ,

AddMinutes)), 6
())6 7
$num))7 9
)))9 :
}** 
;** 
_context,, 
.,, 
OtpVerifications,, %
.,,% &
Add,,& )
(,,) *
otpVerification,,* 9
),,9 :
;,,: ;
await-- 
_context-- 
.-- 
SaveChangesAsync-- +
(--+ ,
)--, -
;--- .
await00 
SendOtpEmail00 
(00 
email00 $
,00$ %
otpCode00& -
,00- .
type00/ 3
)003 4
;004 5
return22 
otpCode22 
;22 
}33 	
public55 
async55 
Task55 
<55 
bool55 
>55 
VerifyOtpAsync55  .
(55. /
string55/ 5
email556 ;
,55; <
string55= C
otpCode55D K
,55K L
OtpType55M T
type55U Y
)55Y Z
{66 	
var77 
otp77 
=77 
await77 
_context77 $
.77$ %
OtpVerifications77% 5
.88 
FirstOrDefaultAsync88 $
(88$ %
o88% &
=>88' )
o88* +
.88+ ,
Email88, 1
==882 4
email885 :
&&88; =
o88> ?
.88? @
OtpCode88@ G
==88H J
otpCode88K R
&&88S U
o99) *
.99* +
Type99+ /
==990 2
type993 7
&&998 :
!99; <
o99< =
.99= >
IsUsed99> D
&&99E G
o99H I
.99I J
	ExpiresAt99J S
>99T U
DateTime99V ^
.99^ _
UtcNow99_ e
)99e f
;99f g
return;; 
otp;; 
!=;; 
null;; 
;;; 
}<< 	
public>> 
async>> 
Task>> 
<>> 
bool>> 
>>> %
ResetPasswordWithOtpAsync>>  9
(>>9 :
string>>: @
email>>A F
,>>F G
string>>H N
otpCode>>O V
,>>V W
string>>X ^
newPassword>>_ j
)>>j k
{?? 	
var@@ 
otp@@ 
=@@ 
await@@ 
_context@@ $
.@@$ %
OtpVerifications@@% 5
.AA 
FirstOrDefaultAsyncAA $
(AA$ %
oAA% &
=>AA' )
oAA* +
.AA+ ,
EmailAA, 1
==AA2 4
emailAA5 :
&&AA; =
oAA> ?
.AA? @
OtpCodeAA@ G
==AAH J
otpCodeAAK R
&&AAS U
oBB) *
.BB* +
TypeBB+ /
==BB0 2
OtpTypeBB3 :
.BB: ;
PasswordResetBB; H
&&BBI K
!BBL M
oBBM N
.BBN O
IsUsedBBO U
&&BBV X
oBBY Z
.BBZ [
	ExpiresAtBB[ d
>BBe f
DateTimeBBg o
.BBo p
UtcNowBBp v
)BBv w
;BBw x
ifDD 
(DD 
otpDD 
==DD 
nullDD 
)DD 
returnDD #
falseDD$ )
;DD) *
varFF 
userFF 
=FF 
awaitFF 
_contextFF %
.FF% &
UsersFF& +
.FF+ ,
FirstOrDefaultAsyncFF, ?
(FF? @
uFF@ A
=>FFB D
uFFE F
.FFF G
EmailFFG L
==FFM O
emailFFP U
)FFU V
;FFV W
ifGG 
(GG 
userGG 
==GG 
nullGG 
)GG 
returnGG $
falseGG% *
;GG* +
userJJ 
.JJ 
PasswordHashJJ 
=JJ 
BCryptJJ  &
.JJ& '
NetJJ' *
.JJ* +
BCryptJJ+ 1
.JJ1 2
HashPasswordJJ2 >
(JJ> ?
newPasswordJJ? J
)JJJ K
;JJK L
userKK 
.KK 
IsTemporaryPasswordKK $
=KK% &
falseKK' ,
;KK, -
userLL 
.LL 
	UpdatedAtLL 
=LL 
DateTimeLL %
.LL% &
UtcNowLL& ,
;LL, -
otpOO 
.OO 
IsUsedOO 
=OO 
trueOO 
;OO 
awaitQQ 
_contextQQ 
.QQ 
SaveChangesAsyncQQ +
(QQ+ ,
)QQ, -
;QQ- .
returnRR 
trueRR 
;RR 
}SS 	
privateUU 
asyncUU 
TaskUU 
SendOtpEmailUU '
(UU' (
stringUU( .
emailUU/ 4
,UU4 5
stringUU6 <
otpCodeUU= D
,UUD E
OtpTypeUUF M
typeUUN R
)UUR S
{VV 	
varWW 
subjectWW 
=WW 
typeWW 
==WW !
OtpTypeWW" )
.WW) *
PasswordResetWW* 7
?WW8 9
$strWW: N
:WWO P
$strWWQ i
;WWi j
varXX 
bodyXX 
=XX 
$@"XX 
$strX[ 
{[[ 
subject[[  
}[[  !
$str[^! a
{^^a b
otpCode^^b i
}^^i j
$str^cj 
"cc 
;cc 
awaitee 
_emailServiceee 
.ee  
SendEmailAsyncee  .
(ee. /
emailee/ 4
,ee4 5
subjectee6 =
,ee= >
bodyee? C
)eeC D
;eeD E
}ff 	
}gg 
}hh åû
ZD:\Training\Micro Project\MicroProject\OKRManagementSystem\Services\NotificationService.cs
	namespace		 	
OKRManagementSystem		
 
.		 
Services		 &
{

 
public 

class 
NotificationService $
:% & 
INotificationService' ;
{ 
private 
readonly  
ApplicationDbContext -
_context. 6
;6 7
private 
readonly #
INotificationRepository 0#
_notificationRepository1 H
;H I
private 
readonly 
IUserRepository (
_userRepository) 8
;8 9
private 
readonly  
IObjectiveRepository - 
_objectiveRepository. B
;B C
private 
readonly  
IKeyResultRepository - 
_keyResultRepository. B
;B C
private 
readonly %
IProgressUpdateRepository 2%
_progressUpdateRepository3 L
;L M
private 
readonly 
IConfiguration '
_configuration( 6
;6 7
private 
readonly 
IEmailService &
_emailService' 4
;4 5
public 
NotificationService "
(" ##
INotificationRepository #"
notificationRepository$ :
,: ;
IUserRepository 
userRepository *
,* +
IEmailService 
emailService &
,& ' 
IObjectiveRepository  
objectiveRepository! 4
,4 5 
IKeyResultRepository  
keyResultRepository! 4
,4 5%
IProgressUpdateRepository %$
progressUpdateRepository& >
,> ?
IConfiguration 
configuration (
,( ) 
ApplicationDbContext* >
context? F
)F G
{ 	#
_notificationRepository #
=$ %"
notificationRepository& <
;< =
_userRepository 
= 
userRepository ,
;, -
_emailService   
=   
emailService   (
;  ( ) 
_objectiveRepository!!  
=!!! "
objectiveRepository!!# 6
;!!6 7 
_keyResultRepository""  
=""! "
keyResultRepository""# 6
;""6 7%
_progressUpdateRepository## %
=##& '$
progressUpdateRepository##( @
;##@ A
_configuration$$ 
=$$ 
configuration$$ *
;$$* +
_context%% 
=%% 
context%% 
;%% 
}&& 	
public(( 
async(( 
Task(( !
SendNotificationAsync(( /
(((/ 0!
CreateNotificationDTO((0 E!
createNotificationDto((F [
)(([ \
{)) 	
var** 
notification** 
=** 
new** "
Notification**# /
{++ 
RecipientId,, 
=,, !
createNotificationDto,, 3
.,,3 4
RecipientId,,4 ?
,,,? @
Message-- 
=-- !
createNotificationDto-- /
.--/ 0
Message--0 7
,--7 8
RelatedEntityId.. 
=..  !!
createNotificationDto.." 7
...7 8
RelatedEntityId..8 G
}// 
;// 
await11 #
_notificationRepository11 )
.11) *#
CreateNotificationAsync11* A
(11A B
notification11B N
)11N O
;11O P
}22 	
public44 
async44 
Task44 &
SendEmailNotificationAsync44 4
(444 5
int445 8
userId449 ?
,44? @
string44A G
subject44H O
,44O P
string44Q W
message44X _
)44_ `
{55 	
var66 
user66 
=66 
await66 
_userRepository66 ,
.66, -
GetUserByIdAsync66- =
(66= >
userId66> D
)66D E
;66E F
if77 
(77 
user77 
!=77 
null77 
)77 
{88 
await99 
EmailHelper99 !
.99! "
SendEmailAsync99" 0
(990 1
user991 5
.995 6
Email996 ;
,99; <
subject99= D
,99D E
message99F M
,99M N
_configuration99O ]
)99] ^
;99^ _
}:: 
};; 	
public== 
async== 
Task== *
NotifyObjectiveAssignmentAsync== 8
(==8 9
int==9 <
objectiveId=== H
,==H I
int==J M
	managerId==N W
)==W X
{>> 	
var?? 
	objective?? 
=?? 
await?? ! 
_objectiveRepository??" 6
.??6 7!
GetObjectiveByIdAsync??7 L
(??L M
objectiveId??M X
)??X Y
;??Y Z
if@@ 
(@@ 
	objective@@ 
==@@ 
null@@ !
)@@! "
return@@# )
;@@) *
varBB 
messageBB 
=BB 
$"BB 
$strBB D
{BBD E
	objectiveBBE N
.BBN O
TitleBBO T
}BBT U
"BBU V
;BBV W
awaitDD !
SendNotificationAsyncDD '
(DD' (
newDD( +!
CreateNotificationDTODD, A
{EE 
RecipientIdFF 
=FF 
	managerIdFF '
,FF' (
MessageGG 
=GG 
messageGG !
,GG! "
RelatedEntityIdHH 
=HH  !
objectiveIdHH" -
}II 
)II 
;II 
varKK 
emailMessageKK 
=KK 
EmailHelperKK *
.KK* +,
 GenerateObjectiveAssignmentEmailKK+ K
(KKK L
	objectiveKKL U
.KKU V

AssignedToKKV `
.KK` a
FullNameKKa i
,KKi j
	objectiveKKk t
.KKt u
TitleKKu z
)KKz {
;KK{ |
awaitLL &
SendEmailNotificationAsyncLL ,
(LL, -
	managerIdLL- 6
,LL6 7
$strLL8 P
,LLP Q
emailMessageLLR ^
)LL^ _
;LL_ `
}MM 	
publicOO 
asyncOO 
TaskOO *
NotifyKeyResultAssignmentAsyncOO 8
(OO8 9
intOO9 <
keyResultIdOO= H
,OOH I
intOOJ M

employeeIdOON X
)OOX Y
{PP 	
varRR 
notificationRR 
=RR 
newRR "
NotificationRR# /
{SS 
RecipientIdTT 
=TT 

employeeIdTT (
,TT( )
MessageUU 
=UU 
$strUU D
,UUD E
RelatedEntityIdVV 
=VV  !
keyResultIdVV" -
}WW 
;WW 
awaitXX #
_notificationRepositoryXX )
.XX) *#
CreateNotificationAsyncXX* A
(XXA B
notificationXXB N
)XXN O
;XXO P
var[[ 
employee[[ 
=[[ 
await[[  
_userRepository[[! 0
.[[0 1
GetUserByIdAsync[[1 A
([[A B

employeeId[[B L
)[[L M
;[[M N
if\\ 
(\\ 
employee\\ 
!=\\ 
null\\  
)\\  !
{]] 
await__ 
_emailService__ #
.__# $-
!SendKeyResultAssignmentEmailAsync__$ E
(__E F
employee`` 
.`` 
Email`` "
,``" #
employeeaa 
.aa 
FullNameaa %
,aa% &
$strbb $
,bb$ %
$strcc '
)dd 
;dd 
}ee 
}ff 	
publichh 
asynchh 
Taskhh /
#NotifyProgressUpdateSubmissionAsynchh =
(hh= >
inthh> A
progressUpdateIdhhB R
,hhR S
inthhT W
	managerIdhhX a
)hha b
{ii 	
varjj 
progressUpdatejj 
=jj  
awaitjj! &%
_progressUpdateRepositoryjj' @
.jj@ A&
GetProgressUpdateByIdAsyncjjA [
(jj[ \
progressUpdateIdjj\ l
)jjl m
;jjm n
ifkk 
(kk 
progressUpdatekk 
==kk !
nullkk" &
)kk& '
returnkk( .
;kk. /
varmm 
messagemm 
=mm 
$"mm 
{mm 
progressUpdatemm +
.mm+ ,
	UpdatedBymm, 5
.mm5 6
FullNamemm6 >
}mm> ?
$strmm? a
{mma b
progressUpdatemmb p
.mmp q
	KeyResultmmq z
.mmz {
Title	mm{ Ä
}
mmÄ Å
"
mmÅ Ç
;
mmÇ É
awaitoo !
SendNotificationAsyncoo '
(oo' (
newoo( +!
CreateNotificationDTOoo, A
{pp 
RecipientIdqq 
=qq 
	managerIdqq '
,qq' (
Messagerr 
=rr 
messagerr !
,rr! "
RelatedEntityIdss 
=ss  !
progressUpdateIdss" 2
}tt 
)tt 
;tt 
varvv 
emailMessagevv 
=vv 
EmailHelpervv *
.vv* +3
'GenerateProgressUpdateNotificationEmailvv+ R
(vvR S
progressUpdateww 
.ww 
	KeyResultww (
.ww( )
	Objectiveww) 2
.ww2 3

AssignedToww3 =
.ww= >
FullNameww> F
,wwF G
progressUpdatexx 
.xx 
	UpdatedByxx (
.xx( )
FullNamexx) 1
,xx1 2
progressUpdateyy 
.yy 
	KeyResultyy (
.yy( )
Titleyy) .
)yy. /
;yy/ 0
awaitzz &
SendEmailNotificationAsynczz ,
(zz, -
	managerIdzz- 6
,zz6 7
$strzz8 S
,zzS T
emailMessagezzU a
)zza b
;zzb c
}{{ 	
public}} 
async}} 
Task}} -
!NotifyProgressUpdateApprovalAsync}} ;
(}}; <
int}}< ?
progressUpdateId}}@ P
,}}P Q
int}}R U

employeeId}}V `
,}}` a
bool}}b f

isApproved}}g q
)}}q r
{~~ 	
var 
message 
= 

isApproved $
?% &
$str' P
:Q R
$strS y
;y z
var
ÇÇ 
notification
ÇÇ 
=
ÇÇ 
new
ÇÇ "
Notification
ÇÇ# /
{
ÉÉ 
RecipientId
ÑÑ 
=
ÑÑ 

employeeId
ÑÑ (
,
ÑÑ( )
Message
ÖÖ 
=
ÖÖ 
message
ÖÖ !
,
ÖÖ! "
RelatedEntityId
ÜÜ 
=
ÜÜ  !
progressUpdateId
ÜÜ" 2
}
áá 
;
áá 
await
àà %
_notificationRepository
àà )
.
àà) *%
CreateNotificationAsync
àà* A
(
ààA B
notification
ààB N
)
ààN O
;
ààO P
var
ãã 
employee
ãã 
=
ãã 
await
ãã  
_userRepository
ãã! 0
.
ãã0 1
GetUserByIdAsync
ãã1 A
(
ããA B

employeeId
ããB L
)
ããL M
;
ããM N
if
åå 
(
åå 
employee
åå 
!=
åå 
null
åå  
)
åå  !
{
çç 
await
éé 
_emailService
éé #
.
éé# $,
SendProgressApprovalEmailAsync
éé$ B
(
ééB C
employee
èè 
.
èè 
Email
èè "
,
èè" #
employee
êê 
.
êê 
FullName
êê %
,
êê% &
$str
ëë  
,
ëë  !

isApproved
íí 
)
ìì 
;
ìì 
}
îî 
}
ïï 	
public
ññ 
async
ññ 
Task
ññ 5
'NotifyObjectiveCompletionSubmittedAsync
ññ A
(
ññA B
int
ññB E
objectiveId
ññF Q
,
ññQ R
int
ññS V
	managerId
ññW `
)
ññ` a
{óó 
try
òò 
{
ôô 
var
öö 
	objective
öö 
=
öö 
await
öö 
_context
öö &
.
öö& '

Objectives
öö' 1
.
õõ 
Include
õõ 
(
õõ 
o
õõ 
=>
õõ 
o
õõ 
.
õõ 

AssignedTo
õõ &
)
õõ& '
.
úú !
FirstOrDefaultAsync
úú  
(
úú  !
o
úú! "
=>
úú# %
o
úú& '
.
úú' (
ObjectiveId
úú( 3
==
úú4 6
objectiveId
úú7 B
)
úúB C
;
úúC D
if
ûû 

(
ûû 
	objective
ûû 
?
ûû 
.
ûû 

AssignedTo
ûû !
==
ûû" $
null
ûû% )
)
ûû) *
return
ûû+ 1
;
ûû1 2
var
°° 

adminUsers
°° 
=
°° 
await
°° 
_context
°° '
.
°°' (
Users
°°( -
.
¢¢ 
Where
¢¢ 
(
¢¢ 
u
¢¢ 
=>
¢¢ 
u
¢¢ 
.
¢¢ 
Role
¢¢ 
==
¢¢ !
Role
¢¢" &
.
¢¢& '
Admin
¢¢' ,
&&
¢¢- /
u
¢¢0 1
.
¢¢1 2
IsActive
¢¢2 :
)
¢¢: ;
.
££ 
ToListAsync
££ 
(
££ 
)
££ 
;
££ 
foreach
•• 
(
•• 
var
•• 
admin
•• 
in
•• 

adminUsers
•• (
)
••( )
{
¶¶ 	
var
ßß 
notification
ßß 
=
ßß 
new
ßß "
Notification
ßß# /
{
®® 
RecipientId
©© 
=
©© 
admin
©© #
.
©©# $
UserId
©©$ *
,
©©* +
Message
™™ 
=
™™ 
$"
™™ 
$str
™™ $
{
™™$ %
	objective
™™% .
.
™™. /

AssignedTo
™™/ 9
.
™™9 :
FullName
™™: B
}
™™B C
$str
™™C ]
{
™™] ^
	objective
™™^ g
.
™™g h
Title
™™h m
}
™™m n
$str™™n à
"™™à â
,™™â ä
RelatedEntityId
´´ 
=
´´  !
objectiveId
´´" -
,
´´- .
	CreatedAt
¨¨ 
=
¨¨ 
DateTime
¨¨ $
.
¨¨$ %
UtcNow
¨¨% +
,
¨¨+ ,
IsRead
≠≠ 
=
≠≠ 
false
≠≠ 
}
ÆÆ 
;
ÆÆ 
_context
∞∞ 
.
∞∞ 
Notifications
∞∞ "
.
∞∞" #
Add
∞∞# &
(
∞∞& '
notification
∞∞' 3
)
∞∞3 4
;
∞∞4 5
}
±± 	
await
≥≥ 
_context
≥≥ 
.
≥≥ 
SaveChangesAsync
≥≥ '
(
≥≥' (
)
≥≥( )
;
≥≥) *
}
¥¥ 
catch
µµ 	
(
µµ
 
	Exception
µµ 
ex
µµ 
)
µµ 
{
∂∂ 
Console
∑∑ 
.
∑∑ 
	WriteLine
∑∑ 
(
∑∑ 
$"
∑∑ 
$str
∑∑ M
{
∑∑M N
ex
∑∑N P
.
∑∑P Q
Message
∑∑Q X
}
∑∑X Y
"
∑∑Y Z
)
∑∑Z [
;
∑∑[ \
}
∏∏ 
}ππ 
public
ªª 
async
ªª 
Task
ªª %
NotifyOverdueTasksAsync
ªª 1
(
ªª1 2
)
ªª2 3
{
ºº 	
var
ΩΩ 

objectives
ΩΩ 
=
ΩΩ 
await
ΩΩ ""
_objectiveRepository
ΩΩ# 7
.
ΩΩ7 8#
GetAllObjectivesAsync
ΩΩ8 M
(
ΩΩM N
)
ΩΩN O
;
ΩΩO P
var
ææ 
overdueObjectives
ææ !
=
ææ" #

objectives
ææ$ .
.
ææ. /
Where
ææ/ 4
(
ææ4 5
o
ææ5 6
=>
ææ7 9
o
øø 
.
øø 
Status
øø 
==
øø 
ObjectiveStatus
øø +
.
øø+ ,
Active
øø, 2
&&
øø3 5
o
¿¿ 
.
¿¿ 
EndDate
¿¿ 
<
¿¿ 
DateTime
¿¿ $
.
¿¿$ %
UtcNow
¿¿% +
)
¿¿+ ,
.
¿¿, -
ToList
¿¿- 3
(
¿¿3 4
)
¿¿4 5
;
¿¿5 6
foreach
¬¬ 
(
¬¬ 
var
¬¬ 
	objective
¬¬ "
in
¬¬# %
overdueObjectives
¬¬& 7
)
¬¬7 8
{
√√ 
var
ƒƒ 
message
ƒƒ 
=
ƒƒ 
$"
ƒƒ  
$str
ƒƒ  +
{
ƒƒ+ ,
	objective
ƒƒ, 5
.
ƒƒ5 6
Title
ƒƒ6 ;
}
ƒƒ; <
$str
ƒƒ< O
{
ƒƒO P
	objective
ƒƒP Y
.
ƒƒY Z
EndDate
ƒƒZ a
:
ƒƒa b
$str
ƒƒb l
}
ƒƒl m
$str
ƒƒm n
"
ƒƒn o
;
ƒƒo p
await
∆∆ #
SendNotificationAsync
∆∆ +
(
∆∆+ ,
new
∆∆, /#
CreateNotificationDTO
∆∆0 E
{
«« 
RecipientId
»» 
=
»»  !
	objective
»»" +
.
»»+ ,
AssignedToId
»», 8
,
»»8 9
Message
…… 
=
…… 
message
…… %
,
……% &
RelatedEntityId
   #
=
  $ %
	objective
  & /
.
  / 0
ObjectiveId
  0 ;
}
ÀÀ 
)
ÀÀ 
;
ÀÀ 
await
ÕÕ #
SendNotificationAsync
ÕÕ +
(
ÕÕ+ ,
new
ÕÕ, /#
CreateNotificationDTO
ÕÕ0 E
{
ŒŒ 
RecipientId
œœ 
=
œœ  !
	objective
œœ" +
.
œœ+ ,
CreatedById
œœ, 7
,
œœ7 8
Message
–– 
=
–– 
message
–– %
,
––% &
RelatedEntityId
—— #
=
——$ %
	objective
——& /
.
——/ 0
ObjectiveId
——0 ;
}
““ 
)
““ 
;
““ 
}
”” 
var
’’ 

keyResults
’’ 
=
’’ 
await
’’ ""
_keyResultRepository
’’# 7
.
’’7 8#
GetAllKeyResultsAsync
’’8 M
(
’’M N
)
’’N O
;
’’O P
var
÷÷ 
overdueKeyResults
÷÷ !
=
÷÷" #

keyResults
÷÷$ .
.
÷÷. /
Where
÷÷/ 4
(
÷÷4 5
kr
÷÷5 7
=>
÷÷8 :
kr
◊◊ 
.
◊◊ 
Status
◊◊ 
==
◊◊ 
KRStatus
◊◊ %
.
◊◊% &

InProgress
◊◊& 0
&&
◊◊1 3
kr
ÿÿ 
.
ÿÿ 
	Objective
ÿÿ 
.
ÿÿ 
EndDate
ÿÿ $
<
ÿÿ% &
DateTime
ÿÿ' /
.
ÿÿ/ 0
UtcNow
ÿÿ0 6
)
ÿÿ6 7
.
ÿÿ7 8
ToList
ÿÿ8 >
(
ÿÿ> ?
)
ÿÿ? @
;
ÿÿ@ A
foreach
⁄⁄ 
(
⁄⁄ 
var
⁄⁄ 
	keyResult
⁄⁄ "
in
⁄⁄# %
overdueKeyResults
⁄⁄& 7
)
⁄⁄7 8
{
€€ 
var
‹‹ 
message
‹‹ 
=
‹‹ 
$"
‹‹  
$str
‹‹  ,
{
‹‹, -
	keyResult
‹‹- 6
.
‹‹6 7
Title
‹‹7 <
}
‹‹< =
$str
‹‹= P
{
‹‹P Q
	keyResult
‹‹Q Z
.
‹‹Z [
	Objective
‹‹[ d
.
‹‹d e
EndDate
‹‹e l
:
‹‹l m
$str
‹‹m w
}
‹‹w x
$str
‹‹x y
"
‹‹y z
;
‹‹z {
await
ﬁﬁ #
SendNotificationAsync
ﬁﬁ +
(
ﬁﬁ+ ,
new
ﬁﬁ, /#
CreateNotificationDTO
ﬁﬁ0 E
{
ﬂﬂ 
RecipientId
‡‡ 
=
‡‡  !
	keyResult
‡‡" +
.
‡‡+ ,
AssignedToId
‡‡, 8
,
‡‡8 9
Message
·· 
=
·· 
message
·· %
,
··% &
RelatedEntityId
‚‚ #
=
‚‚$ %
	keyResult
‚‚& /
.
‚‚/ 0
KeyResultId
‚‚0 ;
}
„„ 
)
„„ 
;
„„ 
}
‰‰ 
}
ÂÂ 	
}
ÊÊ 
}ÁÁ ≤«
UD:\Training\Micro Project\MicroProject\OKRManagementSystem\Services\ManagerService.cs
	namespace 	
OKRManagementSystem
 
. 
Services &
{ 
public 

class 
ManagerService 
:  !
IManagerService" 1
{		 
private

 
readonly

  
IObjectiveRepository

 - 
_objectiveRepository

. B
;

B C
private 
readonly  
IKeyResultRepository - 
_keyResultRepository. B
;B C
private 
readonly %
IProgressUpdateRepository 2%
_progressUpdateRepository3 L
;L M
private 
readonly  
INotificationService - 
_notificationService. B
;B C
private 
readonly "
IManagerTeamRepository /"
_managerTeamRepository0 F
;F G
private 
readonly 
IUserRepository (
_userRepository) 8
;8 9
public 
ManagerService 
(  
IObjectiveRepository  
objectiveRepository! 4
,4 5 
IKeyResultRepository  
keyResultRepository! 4
,4 5%
IProgressUpdateRepository %$
progressUpdateRepository& >
,> ? 
INotificationService  
notificationService! 4
,4 5"
IManagerTeamRepository "!
managerTeamRepository# 8
,8 9
IUserRepository 
userRepository *
)* +
{ 	 
_objectiveRepository  
=! "
objectiveRepository# 6
;6 7 
_keyResultRepository  
=! "
keyResultRepository# 6
;6 7%
_progressUpdateRepository %
=& '$
progressUpdateRepository( @
;@ A 
_notificationService  
=! "
notificationService# 6
;6 7"
_managerTeamRepository "
=# $!
managerTeamRepository% :
;: ;
_userRepository 
= 
userRepository ,
;, -
} 	
public"" 
async"" 
Task"" 
<"" 
IEnumerable"" %
<""% &
ObjectiveDTO""& 2
>""2 3
>""3 4&
GetAssignedObjectivesAsync""5 O
(""O P
int""P S
	managerId""T ]
)""] ^
{## 	
var$$ 

objectives$$ 
=$$ 
await$$ " 
_objectiveRepository$$# 7
.$$7 8.
"GetActiveObjectivesByAssigneeAsync$$8 Z
($$Z [
	managerId$$[ d
)$$d e
;$$e f
return%% 

objectives%% 
.%% 
Select%% $
(%%$ %
MapToObjectiveDTO%%% 6
)%%6 7
;%%7 8
}&& 	
public)) 
async)) 
Task)) 
<)) 
IEnumerable)) %
<))% &
ObjectiveDTO))& 2
>))2 3
>))3 4$
GetActiveObjectivesAsync))5 M
())M N
int))N Q
	managerId))R [
)))[ \
{** 	
var++ 

objectives++ 
=++ 
await++ " 
_objectiveRepository++# 7
.++7 8.
"GetActiveObjectivesByAssigneeAsync++8 Z
(++Z [
	managerId++[ d
)++d e
;++e f
return,, 

objectives,, 
.,, 
Select,, $
(,,$ %
MapToObjectiveDTO,,% 6
),,6 7
;,,7 8
}-- 	
public00 
async00 
Task00 
<00 
bool00 
>00 *
SubmitObjectiveCompletionAsync00  >
(00> ?
int00? B
objectiveId00C N
,00N O
int00P S
	managerId00T ]
,00] ^
string00_ e
completionNotes00f u
)00u v
{11 	
var33 
	objective33 
=33 
await33 ! 
_objectiveRepository33" 6
.336 7!
GetObjectiveByIdAsync337 L
(33L M
objectiveId33M X
)33X Y
;33Y Z
if44 
(44 
	objective44 
==44 
null44 !
)44! "
{55 
throw66 
new66 
ArgumentException66 +
(66+ ,
$str66, B
)66B C
;66C D
}77 
if99 
(99 
	objective99 
.99 
AssignedToId99 &
!=99' )
	managerId99* 3
)993 4
{:: 
throw;; 
new;; '
UnauthorizedAccessException;; 5
(;;5 6
$str;;6 j
);;j k
;;;k l
}<< 
if>> 
(>> 
	objective>> 
.>> 
IsManagerCompleted>> ,
)>>, -
{?? 
throw@@ 
new@@ %
InvalidOperationException@@ 3
(@@3 4
$str@@4 f
)@@f g
;@@g h
}AA 
ifCC 
(CC 
	objectiveCC 
.CC 
IsAdminApprovedCC )
)CC) *
{DD 
throwEE 
newEE %
InvalidOperationExceptionEE 3
(EE3 4
$strEE4 h
)EEh i
;EEi j
}FF 
tryHH 
{II 
varJJ 
successJJ 
=JJ 
awaitJJ # 
_objectiveRepositoryJJ$ 8
.JJ8 9*
SubmitObjectiveCompletionAsyncJJ9 W
(JJW X
objectiveIdJJX c
,JJc d
completionNotesJJe t
)JJt u
;JJu v
ifLL 
(LL 
successLL 
)LL 
{MM 
awaitOO  
_notificationServiceOO .
.OO. /3
'NotifyObjectiveCompletionSubmittedAsyncOO/ V
(OOV W
objectiveIdOOW b
,OOb c
	managerIdOOd m
)OOm n
;OOn o
}PP 
returnRR 
successRR 
;RR 
}SS 
catchTT 
(TT %
InvalidOperationExceptionTT ,
)TT, -
{UU 
throwVV 
;VV 
}WW 
catchXX 
(XX 
	ExceptionXX 
exXX 
)XX  
{YY 
throwZZ 
newZZ %
InvalidOperationExceptionZZ 3
(ZZ3 4
$"ZZ4 6
$strZZ6 ]
{ZZ] ^
exZZ^ `
.ZZ` a
MessageZZa h
}ZZh i
"ZZi j
)ZZj k
;ZZk l
}[[ 
}\\ 	
public__ 
async__ 
Task__ 
<__ 
IEnumerable__ %
<__% &
ObjectiveDTO__& 2
>__2 3
>__3 4$
GetObjectiveHistoryAsync__5 M
(__M N
int__N Q
	managerId__R [
)__[ \
{`` 	
varaa 
completedObjectivesaa #
=aa$ %
awaitaa& + 
_objectiveRepositoryaa, @
.aa@ A.
"GetCompletedObjectivesHistoryAsyncaaA c
(aac d
	managerIdaad m
)aam n
;aan o
returnbb 
completedObjectivesbb &
.bb& '
Selectbb' -
(bb- .
MapToObjectiveDTObb. ?
)bb? @
;bb@ A
}cc 	
publicff 
asyncff 
Taskff 
<ff 
IEnumerableff %
<ff% &
UserDTOff& -
>ff- .
>ff. /
GetMyTeamAsyncff0 >
(ff> ?
intff? B
	managerIdffC L
)ffL M
{gg 	
varhh 
teamAssignmentshh 
=hh  !
awaithh" '"
_managerTeamRepositoryhh( >
.hh> ?#
GetTeamByManagerIdAsynchh? V
(hhV W
	managerIdhhW `
)hh` a
;hha b
returnii 
teamAssignmentsii "
.ii" #
Selectii# )
(ii) *
taii* ,
=>ii- /
newii0 3
UserDTOii4 ;
{jj 
UserIdkk 
=kk 
takk 
.kk 
Employeekk $
.kk$ %
UserIdkk% +
,kk+ ,
FullNamell 
=ll 
tall 
.ll 
Employeell &
.ll& '
FullNamell' /
,ll/ 0
Emailmm 
=mm 
tamm 
.mm 
Employeemm #
.mm# $
Emailmm$ )
,mm) *
Rolenn 
=nn 
tann 
.nn 
Employeenn "
.nn" #
Rolenn# '
.nn' (
ToStringnn( 0
(nn0 1
)nn1 2
,nn2 3
IsActiveoo 
=oo 
taoo 
.oo 
Employeeoo &
.oo& '
IsActiveoo' /
,oo/ 0
DepartmentNamepp 
=pp  
tapp! #
.pp# $
Employeepp$ ,
.pp, -

Departmentpp- 7
?pp7 8
.pp8 9
Namepp9 =
,pp= >
DesignationTitleqq  
=qq! "
taqq# %
.qq% &
Employeeqq& .
.qq. /
Designationqq/ :
?qq: ;
.qq; <
Titleqq< A
,qqA B
	CreatedAtrr 
=rr 
tarr 
.rr 
Employeerr '
.rr' (
	CreatedAtrr( 1
}ss 
)ss 
;ss 
}tt 	
publicvv 
asyncvv 
Taskvv 
<vv 
IEnumerablevv %
<vv% &
UserDTOvv& -
>vv- .
>vv. /&
GetAvailableEmployeesAsyncvv0 J
(vvJ K
)vvK L
{ww 	
varxx 
availableEmployeesxx "
=xx# $
awaitxx% *"
_managerTeamRepositoryxx+ A
.xxA B'
GetUnassignedEmployeesAsyncxxB ]
(xx] ^
)xx^ _
;xx_ `
returnyy 
availableEmployeesyy %
.yy% &
Selectyy& ,
(yy, -
useryy- 1
=>yy2 4
newyy5 8
UserDTOyy9 @
{zz 
UserId{{ 
={{ 
user{{ 
.{{ 
UserId{{ $
,{{$ %
FullName|| 
=|| 
user|| 
.||  
FullName||  (
,||( )
Email}} 
=}} 
user}} 
.}} 
Email}} "
,}}" #
Role~~ 
=~~ 
user~~ 
.~~ 
Role~~  
.~~  !
ToString~~! )
(~~) *
)~~* +
,~~+ ,
IsActive 
= 
user 
.  
IsActive  (
,( )
DepartmentName
ÄÄ 
=
ÄÄ  
user
ÄÄ! %
.
ÄÄ% &

Department
ÄÄ& 0
?
ÄÄ0 1
.
ÄÄ1 2
Name
ÄÄ2 6
,
ÄÄ6 7
DesignationTitle
ÅÅ  
=
ÅÅ! "
user
ÅÅ# '
.
ÅÅ' (
Designation
ÅÅ( 3
?
ÅÅ3 4
.
ÅÅ4 5
Title
ÅÅ5 :
,
ÅÅ: ;
	CreatedAt
ÇÇ 
=
ÇÇ 
user
ÇÇ  
.
ÇÇ  !
	CreatedAt
ÇÇ! *
}
ÉÉ 
)
ÉÉ 
;
ÉÉ 
}
ÑÑ 	
public
ÜÜ 
async
ÜÜ 
Task
ÜÜ 
<
ÜÜ 
bool
ÜÜ 
>
ÜÜ $
AddEmployeeToTeamAsync
ÜÜ  6
(
ÜÜ6 7
int
ÜÜ7 :
	managerId
ÜÜ; D
,
ÜÜD E
int
ÜÜF I

employeeId
ÜÜJ T
)
ÜÜT U
{
áá 	
var
àà 
employee
àà 
=
àà 
await
àà  
_userRepository
àà! 0
.
àà0 1
GetUserByIdAsync
àà1 A
(
ààA B

employeeId
ààB L
)
ààL M
;
ààM N
if
ââ 
(
ââ 
employee
ââ 
==
ââ 
null
ââ  
||
ââ! #
employee
ââ$ ,
.
ââ, -
Role
ââ- 1
!=
ââ2 4
Role
ââ5 9
.
ââ9 :
Employee
ââ: B
||
ââC E
!
ââF G
employee
ââG O
.
ââO P
IsActive
ââP X
)
ââX Y
{
ää 
throw
ãã 
new
ãã 
ArgumentException
ãã +
(
ãã+ ,
$str
ãã, >
)
ãã> ?
;
ãã? @
}
åå 
var
éé 
isAlreadyInTeam
éé 
=
éé  !
await
éé" '$
_managerTeamRepository
éé( >
.
éé> ?.
 IsEmployeeAssignedToManagerAsync
éé? _
(
éé_ `
	managerId
éé` i
,
ééi j

employeeId
éék u
)
ééu v
;
éév w
if
èè 
(
èè 
isAlreadyInTeam
èè 
)
èè  
{
êê 
throw
ëë 
new
ëë 
ArgumentException
ëë +
(
ëë+ ,
$str
ëë, N
)
ëëN O
;
ëëO P
}
íí 
var
îî 
managerTeam
îî 
=
îî 
new
îî !
ManagerTeam
îî" -
{
ïï 
	ManagerId
ññ 
=
ññ 
	managerId
ññ %
,
ññ% &

EmployeeId
óó 
=
óó 

employeeId
óó '
,
óó' (
AssignedByAdminId
òò !
=
òò" #
	managerId
òò$ -
,
òò- .
Notes
ôô 
=
ôô 
$str
ôô *
}
öö 
;
öö 
await
úú $
_managerTeamRepository
úú (
.
úú( )'
CreateTeamAssignmentAsync
úú) B
(
úúB C
managerTeam
úúC N
)
úúN O
;
úúO P
return
ùù 
true
ùù 
;
ùù 
}
ûû 	
public
†† 
async
†† 
Task
†† 
<
†† 
bool
†† 
>
†† )
RemoveEmployeeFromTeamAsync
††  ;
(
††; <
int
††< ?
	managerId
††@ I
,
††I J
int
††K N

employeeId
††O Y
)
††Y Z
{
°° 	
var
¢¢ 
teamAssignments
¢¢ 
=
¢¢  !
await
¢¢" '$
_managerTeamRepository
¢¢( >
.
¢¢> ?%
GetTeamByManagerIdAsync
¢¢? V
(
¢¢V W
	managerId
¢¢W `
)
¢¢` a
;
¢¢a b
var
££ 

assignment
££ 
=
££ 
teamAssignments
££ ,
.
££, -
FirstOrDefault
££- ;
(
££; <
ta
££< >
=>
££? A
ta
££B D
.
££D E

EmployeeId
££E O
==
££P R

employeeId
££S ]
&&
££^ `
ta
££a c
.
££c d
IsActive
££d l
)
££l m
;
££m n
if
•• 
(
•• 

assignment
•• 
==
•• 
null
•• "
)
••" #
return
¶¶ 
false
¶¶ 
;
¶¶ 
return
®® 
await
®® $
_managerTeamRepository
®® /
.
®®/ 0+
DeactivateTeamAssignmentAsync
®®0 M
(
®®M N

assignment
®®N X
.
®®X Y
ManagerTeamId
®®Y f
,
®®f g
$str
®®h |
)
®®| }
;
®®} ~
}
©© 	
public
´´ 
async
´´ 
Task
´´ 
<
´´ 
IEnumerable
´´ %
<
´´% &
KeyResultDTO
´´& 2
>
´´2 3
>
´´3 4#
CreateKeyResultsAsync
´´5 J
(
´´J K
int
´´K N
objectiveId
´´O Z
,
´´Z [
List
´´\ `
<
´´` a 
CreateKeyResultDTO
´´a s
>
´´s t"
createKeyResultDtos´´u à
)´´à â
{
¨¨ 	
var
≠≠ 
results
≠≠ 
=
≠≠ 
new
≠≠ 
List
≠≠ "
<
≠≠" #
KeyResultDTO
≠≠# /
>
≠≠/ 0
(
≠≠0 1
)
≠≠1 2
;
≠≠2 3
foreach
ØØ 
(
ØØ 
var
ØØ 
dto
ØØ 
in
ØØ !
createKeyResultDtos
ØØ  3
)
ØØ3 4
{
∞∞ 
if
±± 
(
±± 
!
±± 
Enum
±± 
.
±± 
TryParse
±± "
<
±±" #

TargetType
±±# -
>
±±- .
(
±±. /
dto
±±/ 2
.
±±2 3

TargetType
±±3 =
,
±±= >
true
±±? C
,
±±C D
out
±±E H
var
±±I L

targetType
±±M W
)
±±W X
)
±±X Y
{
≤≤ 
throw
≥≥ 
new
≥≥ 
ArgumentException
≥≥ /
(
≥≥/ 0
$"
≥≥0 2
$str
≥≥2 G
{
≥≥G H
dto
≥≥H K
.
≥≥K L

TargetType
≥≥L V
}
≥≥V W
"
≥≥W X
)
≥≥X Y
;
≥≥Y Z
}
¥¥ 
if
∂∂ 
(
∂∂ 
!
∂∂ 
Enum
∂∂ 
.
∂∂ 
TryParse
∂∂ "
<
∂∂" #!
OKRManagementSystem
∂∂# 6
.
∂∂6 7
Models
∂∂7 =
.
∂∂= >
Priority
∂∂> F
>
∂∂F G
(
∂∂G H
dto
∂∂H K
.
∂∂K L
Priority
∂∂L T
,
∂∂T U
true
∂∂V Z
,
∂∂Z [
out
∂∂\ _
var
∂∂` c
priority
∂∂d l
)
∂∂l m
)
∂∂m n
{
∑∑ 
priority
∏∏ 
=
∏∏ 
Priority
∏∏ '
.
∏∏' (
Medium
∏∏( .
;
∏∏. /
}
ππ 
var
ªª 
	keyResult
ªª 
=
ªª 
new
ªª  #
	KeyResult
ªª$ -
{
ºº 
ObjectiveId
ΩΩ 
=
ΩΩ  !
objectiveId
ΩΩ" -
,
ΩΩ- .
Title
ææ 
=
ææ 
dto
ææ 
.
ææ  
Title
ææ  %
,
ææ% &

TargetType
øø 
=
øø  

targetType
øø! +
,
øø+ ,
TargetValue
¿¿ 
=
¿¿  !
dto
¿¿" %
.
¿¿% &
TargetValue
¿¿& 1
,
¿¿1 2
AssignedToId
¡¡  
=
¡¡! "
dto
¡¡# &
.
¡¡& '
AssignedToId
¡¡' 3
,
¡¡3 4
Priority
¬¬ 
=
¬¬ 
priority
¬¬ '
,
¬¬' (
Status
√√ 
=
√√ 
KRStatus
√√ %
.
√√% &

NotStarted
√√& 0
}
ƒƒ 
;
ƒƒ 
var
∆∆ 
created
∆∆ 
=
∆∆ 
await
∆∆ #"
_keyResultRepository
∆∆$ 8
.
∆∆8 9"
CreateKeyResultAsync
∆∆9 M
(
∆∆M N
	keyResult
∆∆N W
)
∆∆W X
;
∆∆X Y
await
«« "
_notificationService
«« *
.
««* +,
NotifyKeyResultAssignmentAsync
««+ I
(
««I J
created
««J Q
.
««Q R
KeyResultId
««R ]
,
««] ^
created
««_ f
.
««f g
AssignedToId
««g s
)
««s t
;
««t u
results
»» 
.
»» 
Add
»» 
(
»» 
MapToKeyResultDTO
»» -
(
»»- .
created
»». 5
)
»»5 6
)
»»6 7
;
»»7 8
}
…… 
return
ÀÀ 
results
ÀÀ 
;
ÀÀ 
}
ÃÃ 	
public
ŒŒ 
async
ŒŒ 
Task
ŒŒ 
<
ŒŒ 
KeyResultDTO
ŒŒ &
?
ŒŒ& '
>
ŒŒ' ("
UpdateKeyResultAsync
ŒŒ) =
(
ŒŒ= >
int
ŒŒ> A
id
ŒŒB D
,
ŒŒD E 
UpdateKeyResultDTO
ŒŒF X 
updateKeyResultDto
ŒŒY k
)
ŒŒk l
{
œœ 	
var
–– 
	keyResult
–– 
=
–– 
await
–– !"
_keyResultRepository
––" 6
.
––6 7#
GetKeyResultByIdAsync
––7 L
(
––L M
id
––M O
)
––O P
;
––P Q
if
—— 
(
—— 
	keyResult
—— 
==
—— 
null
—— !
)
——! "
return
——# )
null
——* .
;
——. /
if
”” 
(
”” 
!
”” 
Enum
”” 
.
”” 
TryParse
”” 
<
”” 
KRStatus
”” '
>
””' (
(
””( ) 
updateKeyResultDto
””) ;
.
””; <
Status
””< B
,
””B C
true
””D H
,
””H I
out
””J M
var
””N Q
status
””R X
)
””X Y
)
””Y Z
{
‘‘ 
throw
’’ 
new
’’ 
ArgumentException
’’ +
(
’’+ ,
$str
’’, F
)
’’F G
;
’’G H
}
÷÷ 
	keyResult
ÿÿ 
.
ÿÿ 
Title
ÿÿ 
=
ÿÿ  
updateKeyResultDto
ÿÿ 0
.
ÿÿ0 1
Title
ÿÿ1 6
;
ÿÿ6 7
	keyResult
ŸŸ 
.
ŸŸ 
TargetValue
ŸŸ !
=
ŸŸ" # 
updateKeyResultDto
ŸŸ$ 6
.
ŸŸ6 7
TargetValue
ŸŸ7 B
;
ŸŸB C
	keyResult
⁄⁄ 
.
⁄⁄ 
CurrentValue
⁄⁄ "
=
⁄⁄# $ 
updateKeyResultDto
⁄⁄% 7
.
⁄⁄7 8
CurrentValue
⁄⁄8 D
;
⁄⁄D E
	keyResult
€€ 
.
€€ 
Status
€€ 
=
€€ 
status
€€ %
;
€€% &
var
›› 
updated
›› 
=
›› 
await
›› "
_keyResultRepository
››  4
.
››4 5"
UpdateKeyResultAsync
››5 I
(
››I J
	keyResult
››J S
)
››S T
;
››T U
return
ﬁﬁ 
MapToKeyResultDTO
ﬁﬁ $
(
ﬁﬁ$ %
updated
ﬁﬁ% ,
)
ﬁﬁ, -
;
ﬁﬁ- .
}
ﬂﬂ 	
public
·· 
async
·· 
Task
·· 
<
·· 
bool
·· 
>
·· "
DeleteKeyResultAsync
··  4
(
··4 5
int
··5 8
id
··9 ;
)
··; <
{
‚‚ 	
return
„„ 
await
„„ "
_keyResultRepository
„„ -
.
„„- ."
DeleteKeyResultAsync
„„. B
(
„„B C
id
„„C E
)
„„E F
;
„„F G
}
‰‰ 	
public
ÊÊ 
async
ÊÊ 
Task
ÊÊ 
<
ÊÊ 
IEnumerable
ÊÊ %
<
ÊÊ% &
ProgressUpdateDTO
ÊÊ& 7
>
ÊÊ7 8
>
ÊÊ8 9&
GetPendingApprovalsAsync
ÊÊ: R
(
ÊÊR S
int
ÊÊS V
	managerId
ÊÊW `
)
ÊÊ` a
{
ÁÁ 	
var
ËË 
pendingUpdates
ËË 
=
ËË  
await
ËË! &'
_progressUpdateRepository
ËË' @
.
ËË@ A0
"GetPendingApprovalsForManagerAsync
ËËA c
(
ËËc d
	managerId
ËËd m
)
ËËm n
;
ËËn o
return
ÈÈ 
pendingUpdates
ÈÈ !
.
ÈÈ! "
Select
ÈÈ" (
(
ÈÈ( )$
MapToProgressUpdateDTO
ÈÈ) ?
)
ÈÈ? @
;
ÈÈ@ A
}
ÍÍ 	
public
ÌÌ 
async
ÌÌ 
Task
ÌÌ 
<
ÌÌ 
ProgressUpdateDTO
ÌÌ +
?
ÌÌ+ ,
>
ÌÌ, -(
ApproveProgressUpdateAsync
ÌÌ. H
(
ÌÌH I
int
ÌÌI L
progressUpdateId
ÌÌM ]
,
ÌÌ] ^
int
ÌÌ_ b
	managerId
ÌÌc l
,
ÌÌl m
string
ÌÌn t
?
ÌÌt u
comments
ÌÌv ~
=ÌÌ Ä
nullÌÌÅ Ö
)ÌÌÖ Ü
{
ÓÓ 	
var
ÔÔ 
progressUpdate
ÔÔ 
=
ÔÔ  
await
ÔÔ! &'
_progressUpdateRepository
ÔÔ' @
.
ÔÔ@ A(
GetProgressUpdateByIdAsync
ÔÔA [
(
ÔÔ[ \
progressUpdateId
ÔÔ\ l
)
ÔÔl m
;
ÔÔm n
if
 
(
 
progressUpdate
 
==
 !
null
" &
)
& '
return
( .
null
/ 3
;
3 4
var
ÚÚ 
	keyResult
ÚÚ 
=
ÚÚ 
await
ÚÚ !"
_keyResultRepository
ÚÚ" 6
.
ÚÚ6 7#
GetKeyResultByIdAsync
ÚÚ7 L
(
ÚÚL M
progressUpdate
ÚÚM [
.
ÚÚ[ \
KeyResultId
ÚÚ\ g
)
ÚÚg h
;
ÚÚh i
if
ÛÛ 
(
ÛÛ 
	keyResult
ÛÛ 
==
ÛÛ 
null
ÛÛ !
)
ÛÛ! "
return
ÛÛ# )
null
ÛÛ* .
;
ÛÛ. /
var
ıı 
allUpdatesForKR
ıı 
=
ıı  !
await
ıı" ''
_progressUpdateRepository
ıı( A
.
ııA B0
"GetProgressUpdatesByKeyResultAsync
ııB d
(
ııd e
progressUpdate
ııe s
.
ııs t
KeyResultId
ııt 
)ıı Ä
;ııÄ Å
var
ˆˆ 
approvedUpdates
ˆˆ 
=
ˆˆ  !
allUpdatesForKR
ˆˆ" 1
.
ˆˆ1 2
Where
ˆˆ2 7
(
ˆˆ7 8
pu
ˆˆ8 :
=>
ˆˆ; =
pu
ˆˆ> @
.
ˆˆ@ A
Status
ˆˆA G
==
ˆˆH J
UpdateStatus
ˆˆK W
.
ˆˆW X
Approved
ˆˆX `
)
ˆˆ` a
;
ˆˆa b
var
˜˜  
totalApprovedValue
˜˜ "
=
˜˜# $
approvedUpdates
˜˜% 4
.
˜˜4 5
Sum
˜˜5 8
(
˜˜8 9
pu
˜˜9 ;
=>
˜˜< >
pu
˜˜? A
.
˜˜A B
CurrentValue
˜˜B N
)
˜˜N O
;
˜˜O P
var
˘˘ 
newTotalValue
˘˘ 
=
˘˘  
totalApprovedValue
˘˘  2
+
˘˘3 4
progressUpdate
˘˘5 C
.
˘˘C D
CurrentValue
˘˘D P
;
˘˘P Q
if
˙˙ 
(
˙˙ 
newTotalValue
˙˙ 
>
˙˙ 
	keyResult
˙˙  )
.
˙˙) *
TargetValue
˙˙* 5
)
˙˙5 6
{
˚˚ 
throw
¸¸ 
new
¸¸ '
InvalidOperationException
¸¸ 3
(
¸¸3 4
$"
¸¸4 6
$str
¸¸6 }
{
¸¸} ~!
totalApprovedValue¸¸~ ê
}¸¸ê ë
$str¸¸ë õ
{¸¸õ ú
	keyResult¸¸ú •
.¸¸• ¶
TargetValue¸¸¶ ±
}¸¸± ≤
$str¸¸≤ «
{¸¸« »
progressUpdate¸¸» ÷
.¸¸÷ ◊
CurrentValue¸¸◊ „
}¸¸„ ‰
"¸¸‰ Â
)¸¸Â Ê
;¸¸Ê Á
}
˝˝ 
progressUpdate
ˇˇ 
.
ˇˇ 
Status
ˇˇ !
=
ˇˇ" #
UpdateStatus
ˇˇ$ 0
.
ˇˇ0 1
Approved
ˇˇ1 9
;
ˇˇ9 :
progressUpdate
ÄÄ 
.
ÄÄ 
ApprovedById
ÄÄ '
=
ÄÄ( )
	managerId
ÄÄ* 3
;
ÄÄ3 4
progressUpdate
ÅÅ 
.
ÅÅ 
ApprovalDate
ÅÅ '
=
ÅÅ( )
DateTime
ÅÅ* 2
.
ÅÅ2 3
UtcNow
ÅÅ3 9
;
ÅÅ9 :
if
ÇÇ 
(
ÇÇ 
!
ÇÇ 
string
ÇÇ 
.
ÇÇ 
IsNullOrEmpty
ÇÇ %
(
ÇÇ% &
comments
ÇÇ& .
)
ÇÇ. /
)
ÇÇ/ 0
{
ÉÉ 
progressUpdate
ÑÑ 
.
ÑÑ 
Comments
ÑÑ '
=
ÑÑ( )
comments
ÑÑ* 2
;
ÑÑ2 3
}
ÖÖ 
	keyResult
áá 
.
áá 
CurrentValue
áá "
=
áá# $
newTotalValue
áá% 2
;
áá2 3
if
ââ 
(
ââ 
	keyResult
ââ 
.
ââ 
CurrentValue
ââ &
>=
ââ' )
	keyResult
ââ* 3
.
ââ3 4
TargetValue
ââ4 ?
)
ââ? @
{
ää 
	keyResult
ãã 
.
ãã 
Status
ãã  
=
ãã! "
KRStatus
ãã# +
.
ãã+ ,
	Completed
ãã, 5
;
ãã5 6
}
åå 
else
çç 
if
çç 
(
çç 
	keyResult
çç 
.
çç 
CurrentValue
çç +
>
çç, -
$num
çç. /
)
çç/ 0
{
éé 
	keyResult
èè 
.
èè 
Status
èè  
=
èè! "
KRStatus
èè# +
.
èè+ ,

InProgress
èè, 6
;
èè6 7
}
êê 
await
íí "
_keyResultRepository
íí &
.
íí& '"
UpdateKeyResultAsync
íí' ;
(
íí; <
	keyResult
íí< E
)
ííE F
;
ííF G
var
ìì 
updated
ìì 
=
ìì 
await
ìì '
_progressUpdateRepository
ìì  9
.
ìì9 :'
UpdateProgressUpdateAsync
ìì: S
(
ììS T
progressUpdate
ììT b
)
ììb c
;
ììc d
await
îî "
_notificationService
îî &
.
îî& '/
!NotifyProgressUpdateApprovalAsync
îî' H
(
îîH I
progressUpdateId
îîI Y
,
îîY Z
progressUpdate
îî[ i
.
îîi j
UpdatedById
îîj u
,
îîu v
true
îîw {
)
îî{ |
;
îî| }
return
ññ $
MapToProgressUpdateDTO
ññ )
(
ññ) *
updated
ññ* 1
)
ññ1 2
;
ññ2 3
}
óó 	
public
ôô 
async
ôô 
Task
ôô 
<
ôô 
ProgressUpdateDTO
ôô +
?
ôô+ ,
>
ôô, -'
RejectProgressUpdateAsync
ôô. G
(
ôôG H
int
ôôH K
progressUpdateId
ôôL \
,
ôô\ ]
int
ôô^ a
	managerId
ôôb k
,
ôôk l
string
ôôm s
?
ôôs t
comments
ôôu }
=
ôô~ 
nullôôÄ Ñ
)ôôÑ Ö
{
öö 	
var
õõ 
progressUpdate
õõ 
=
õõ  
await
õõ! &'
_progressUpdateRepository
õõ' @
.
õõ@ A(
GetProgressUpdateByIdAsync
õõA [
(
õõ[ \
progressUpdateId
õõ\ l
)
õõl m
;
õõm n
if
úú 
(
úú 
progressUpdate
úú 
==
úú !
null
úú" &
)
úú& '
return
úú( .
null
úú/ 3
;
úú3 4
progressUpdate
ûû 
.
ûû 
Status
ûû !
=
ûû" #
UpdateStatus
ûû$ 0
.
ûû0 1
Rejected
ûû1 9
;
ûû9 :
progressUpdate
üü 
.
üü 
ApprovedById
üü '
=
üü( )
	managerId
üü* 3
;
üü3 4
progressUpdate
†† 
.
†† 
ApprovalDate
†† '
=
††( )
DateTime
††* 2
.
††2 3
UtcNow
††3 9
;
††9 :
if
°° 
(
°° 
!
°° 
string
°° 
.
°° 
IsNullOrEmpty
°° %
(
°°% &
comments
°°& .
)
°°. /
)
°°/ 0
{
¢¢ 
progressUpdate
££ 
.
££ 
Comments
££ '
=
££( )
comments
££* 2
;
££2 3
}
§§ 
var
¶¶ 
updated
¶¶ 
=
¶¶ 
await
¶¶ '
_progressUpdateRepository
¶¶  9
.
¶¶9 :'
UpdateProgressUpdateAsync
¶¶: S
(
¶¶S T
progressUpdate
¶¶T b
)
¶¶b c
;
¶¶c d
await
ßß "
_notificationService
ßß &
.
ßß& '/
!NotifyProgressUpdateApprovalAsync
ßß' H
(
ßßH I
progressUpdateId
ßßI Y
,
ßßY Z
progressUpdate
ßß[ i
.
ßßi j
UpdatedById
ßßj u
,
ßßu v
false
ßßw |
)
ßß| }
;
ßß} ~
return
©© $
MapToProgressUpdateDTO
©© )
(
©©) *
updated
©©* 1
)
©©1 2
;
©©2 3
}
™™ 	
public
¨¨ 
async
¨¨ 
Task
¨¨ 
<
¨¨ 
bool
¨¨ 
>
¨¨ 
AddCommentAsync
¨¨  /
(
¨¨/ 0
int
¨¨0 3
keyResultId
¨¨4 ?
,
¨¨? @
int
¨¨A D
	managerId
¨¨E N
,
¨¨N O
string
¨¨P V
commentText
¨¨W b
)
¨¨b c
{
≠≠ 	
var
ÆÆ 
comment
ÆÆ 
=
ÆÆ 
new
ÆÆ 
Comment
ÆÆ %
{
ØØ 
KeyResultId
∞∞ 
=
∞∞ 
keyResultId
∞∞ )
,
∞∞) *
CommenterId
±± 
=
±± 
	managerId
±± '
,
±±' (
CommentText
≤≤ 
=
≤≤ 
commentText
≤≤ )
}
≥≥ 
;
≥≥ 
return
µµ 
await
µµ 
Task
µµ 
.
µµ 

FromResult
µµ (
(
µµ( )
true
µµ) -
)
µµ- .
;
µµ. /
}
∂∂ 	
public
∏∏ 
async
∏∏ 
Task
∏∏ 
<
∏∏ 
IEnumerable
∏∏ %
<
∏∏% &
KeyResultDTO
∏∏& 2
>
∏∏2 3
>
∏∏3 4$
GetTeamKeyResultsAsync
∏∏5 K
(
∏∏K L
int
∏∏L O
	managerId
∏∏P Y
)
∏∏Y Z
{
ππ 	
var
∫∫ 

objectives
∫∫ 
=
∫∫ 
await
∫∫ ""
_objectiveRepository
∫∫# 7
.
∫∫7 80
"GetActiveObjectivesByAssigneeAsync
∫∫8 Z
(
∫∫Z [
	managerId
∫∫[ d
)
∫∫d e
;
∫∫e f
var
ªª 

keyResults
ªª 
=
ªª 
new
ªª  
List
ªª! %
<
ªª% &
	KeyResult
ªª& /
>
ªª/ 0
(
ªª0 1
)
ªª1 2
;
ªª2 3
foreach
ΩΩ 
(
ΩΩ 
var
ΩΩ 
	objective
ΩΩ "
in
ΩΩ# %

objectives
ΩΩ& 0
)
ΩΩ0 1
{
ææ 
var
øø !
objectiveKeyResults
øø '
=
øø( )
await
øø* /"
_keyResultRepository
øø0 D
.
øøD E+
GetKeyResultsByObjectiveAsync
øøE b
(
øøb c
	objective
øøc l
.
øøl m
ObjectiveId
øøm x
)
øøx y
;
øøy z

keyResults
¿¿ 
.
¿¿ 
AddRange
¿¿ #
(
¿¿# $!
objectiveKeyResults
¿¿$ 7
)
¿¿7 8
;
¿¿8 9
}
¡¡ 
return
√√ 

keyResults
√√ 
.
√√ 
Select
√√ $
(
√√$ %
MapToKeyResultDTO
√√% 6
)
√√6 7
;
√√7 8
}
ƒƒ 	
private
«« 
static
«« 
ObjectiveDTO
«« #
MapToObjectiveDTO
««$ 5
(
««5 6
	Objective
««6 ?
	objective
««@ I
)
««I J
{
»» 	
var
…… 
completedCount
…… 
=
……  
	objective
……! *
.
……* +

KeyResults
……+ 5
?
……5 6
.
……6 7
Count
……7 <
(
……< =
kr
……= ?
=>
……@ B
kr
……C E
.
……E F
Status
……F L
==
……M O
KRStatus
……P X
.
……X Y
	Completed
……Y b
)
……b c
??
……d f
$num
……g h
;
……h i
var
   
inProgressCount
   
=
    !
	objective
  " +
.
  + ,

KeyResults
  , 6
?
  6 7
.
  7 8
Count
  8 =
(
  = >
kr
  > @
=>
  A C
kr
  D F
.
  F G
Status
  G M
==
  N P
KRStatus
  Q Y
.
  Y Z

InProgress
  Z d
)
  d e
??
  f h
$num
  i j
;
  j k
var
ÀÀ 

totalCount
ÀÀ 
=
ÀÀ 
	objective
ÀÀ &
.
ÀÀ& '

KeyResults
ÀÀ' 1
?
ÀÀ1 2
.
ÀÀ2 3
Count
ÀÀ3 8
(
ÀÀ8 9
)
ÀÀ9 :
??
ÀÀ; =
$num
ÀÀ> ?
;
ÀÀ? @
double
ÃÃ 
overallProgress
ÃÃ "
=
ÃÃ# $

totalCount
ÃÃ% /
>
ÃÃ0 1
$num
ÃÃ2 3
?
ÃÃ4 5
(
ÃÃ6 7
double
ÃÃ7 =
)
ÃÃ= >
completedCount
ÃÃ> L
/
ÃÃM N

totalCount
ÃÃO Y
*
ÃÃZ [
$num
ÃÃ\ _
:
ÃÃ` a
$num
ÃÃb c
;
ÃÃc d
return
ŒŒ 
new
ŒŒ 
ObjectiveDTO
ŒŒ #
{
œœ 
ObjectiveId
–– 
=
–– 
	objective
–– '
.
––' (
ObjectiveId
––( 3
,
––3 4
Title
—— 
=
—— 
	objective
—— !
.
——! "
Title
——" '
,
——' (
Description
““ 
=
““ 
	objective
““ '
.
““' (
Description
““( 3
,
““3 4
Priority
”” 
=
”” 
	objective
”” $
.
””$ %
Priority
””% -
.
””- .
ToString
””. 6
(
””6 7
)
””7 8
,
””8 9
	StartDate
‘‘ 
=
‘‘ 
	objective
‘‘ %
.
‘‘% &
	StartDate
‘‘& /
,
‘‘/ 0
EndDate
’’ 
=
’’ 
	objective
’’ #
.
’’# $
EndDate
’’$ +
,
’’+ ,
	CreatedBy
÷÷ 
=
÷÷ 
	objective
÷÷ %
.
÷÷% &
	CreatedBy
÷÷& /
?
÷÷/ 0
.
÷÷0 1
FullName
÷÷1 9
??
÷÷: <
$str
÷÷= F
,
÷÷F G

AssignedTo
◊◊ 
=
◊◊ 
	objective
◊◊ &
.
◊◊& '

AssignedTo
◊◊' 1
?
◊◊1 2
.
◊◊2 3
FullName
◊◊3 ;
??
◊◊< >
$str
◊◊? K
,
◊◊K L
Status
ÿÿ 
=
ÿÿ 
	objective
ÿÿ "
.
ÿÿ" #
Status
ÿÿ# )
.
ÿÿ) *
ToString
ÿÿ* 2
(
ÿÿ2 3
)
ÿÿ3 4
,
ÿÿ4 5 
IsManagerCompleted
ŸŸ "
=
ŸŸ# $
	objective
ŸŸ% .
.
ŸŸ. / 
IsManagerCompleted
ŸŸ/ A
,
ŸŸA B
IsAdminApproved
⁄⁄ 
=
⁄⁄  !
	objective
⁄⁄" +
.
⁄⁄+ ,
IsAdminApproved
⁄⁄, ;
,
⁄⁄; <
	CreatedAt
€€ 
=
€€ 
	objective
€€ %
.
€€% &
	CreatedAt
€€& /
,
€€/ 0

KeyResults
‹‹ 
=
‹‹ 
	objective
‹‹ &
.
‹‹& '

KeyResults
‹‹' 1
?
‹‹1 2
.
‹‹2 3
Select
‹‹3 9
(
‹‹9 :
MapToKeyResultDTO
‹‹: K
)
‹‹K L
.
‹‹L M
ToList
‹‹M S
(
‹‹S T
)
‹‹T U
??
‹‹V X
new
‹‹Y \
(
‹‹\ ]
)
‹‹] ^
,
‹‹^ _!
CompletedKeyResults
›› #
=
››$ %
completedCount
››& 4
,
››4 5"
InProgressKeyResults
ﬁﬁ $
=
ﬁﬁ% &
inProgressCount
ﬁﬁ' 6
,
ﬁﬁ6 7
TotalKeyResults
ﬂﬂ 
=
ﬂﬂ  !

totalCount
ﬂﬂ" ,
,
ﬂﬂ, -
OverallProgress
‡‡ 
=
‡‡  !
overallProgress
‡‡" 1
}
·· 
;
·· 
}
‚‚ 	
private
ÂÂ 
static
ÂÂ 
KeyResultDTO
ÂÂ #
MapToKeyResultDTO
ÂÂ$ 5
(
ÂÂ5 6
	KeyResult
ÂÂ6 ?
	keyResult
ÂÂ@ I
)
ÂÂI J
{
ÊÊ 	
return
ÁÁ 
new
ÁÁ 
KeyResultDTO
ÁÁ #
{
ËË 
KeyResultId
ÈÈ 
=
ÈÈ 
	keyResult
ÈÈ '
.
ÈÈ' (
KeyResultId
ÈÈ( 3
,
ÈÈ3 4
ObjectiveId
ÍÍ 
=
ÍÍ 
	keyResult
ÍÍ '
.
ÍÍ' (
ObjectiveId
ÍÍ( 3
,
ÍÍ3 4
Title
ÎÎ 
=
ÎÎ 
	keyResult
ÎÎ !
.
ÎÎ! "
Title
ÎÎ" '
??
ÎÎ( *
$str
ÎÎ+ 5
,
ÎÎ5 6

TargetType
ÏÏ 
=
ÏÏ 
	keyResult
ÏÏ &
.
ÏÏ& '

TargetType
ÏÏ' 1
.
ÏÏ1 2
ToString
ÏÏ2 :
(
ÏÏ: ;
)
ÏÏ; <
,
ÏÏ< =
TargetValue
ÌÌ 
=
ÌÌ 
	keyResult
ÌÌ '
.
ÌÌ' (
TargetValue
ÌÌ( 3
,
ÌÌ3 4
CurrentValue
ÓÓ 
=
ÓÓ 
	keyResult
ÓÓ (
.
ÓÓ( )
CurrentValue
ÓÓ) 5
,
ÓÓ5 6

AssignedTo
ÔÔ 
=
ÔÔ 
	keyResult
ÔÔ &
.
ÔÔ& '

AssignedTo
ÔÔ' 1
?
ÔÔ1 2
.
ÔÔ2 3
FullName
ÔÔ3 ;
??
ÔÔ< >
$str
ÔÔ? K
,
ÔÔK L
Status
 
=
 
	keyResult
 "
.
" #
Status
# )
.
) *
ToString
* 2
(
2 3
)
3 4
,
4 5
	CreatedAt
ÒÒ 
=
ÒÒ 
	keyResult
ÒÒ %
.
ÒÒ% &
	CreatedAt
ÒÒ& /
}
ÚÚ 
;
ÚÚ 
}
ÛÛ 	
private
ıı 
static
ıı 
ProgressUpdateDTO
ıı ($
MapToProgressUpdateDTO
ıı) ?
(
ıı? @
ProgressUpdate
ıı@ N
progressUpdate
ııO ]
)
ıı] ^
{
ˆˆ 	
return
˜˜ 
new
˜˜ 
ProgressUpdateDTO
˜˜ (
{
¯¯ 
ProgressUpdateId
˘˘  
=
˘˘! "
progressUpdate
˘˘# 1
.
˘˘1 2
ProgressUpdateId
˘˘2 B
,
˘˘B C
KeyResultId
˙˙ 
=
˙˙ 
progressUpdate
˙˙ ,
.
˙˙, -
KeyResultId
˙˙- 8
,
˙˙8 9
	UpdatedBy
˚˚ 
=
˚˚ 
progressUpdate
˚˚ *
.
˚˚* +
	UpdatedBy
˚˚+ 4
?
˚˚4 5
.
˚˚5 6
FullName
˚˚6 >
??
˚˚? A
$str
˚˚B P
,
˚˚P Q

UpdateDate
¸¸ 
=
¸¸ 
progressUpdate
¸¸ +
.
¸¸+ ,

UpdateDate
¸¸, 6
,
¸¸6 7
CurrentValue
˝˝ 
=
˝˝ 
progressUpdate
˝˝ -
.
˝˝- .
CurrentValue
˝˝. :
,
˝˝: ;
Comments
˛˛ 
=
˛˛ 
progressUpdate
˛˛ )
.
˛˛) *
Comments
˛˛* 2
??
˛˛3 5
$str
˛˛6 8
,
˛˛8 9
Status
ˇˇ 
=
ˇˇ 
progressUpdate
ˇˇ '
.
ˇˇ' (
Status
ˇˇ( .
.
ˇˇ. /
ToString
ˇˇ/ 7
(
ˇˇ7 8
)
ˇˇ8 9
,
ˇˇ9 :

ApprovedBy
ÄÄ 
=
ÄÄ 
progressUpdate
ÄÄ +
.
ÄÄ+ ,

ApprovedBy
ÄÄ, 6
?
ÄÄ6 7
.
ÄÄ7 8
FullName
ÄÄ8 @
,
ÄÄ@ A
ApprovalDate
ÅÅ 
=
ÅÅ 
progressUpdate
ÅÅ -
.
ÅÅ- .
ApprovalDate
ÅÅ. :
}
ÇÇ 
;
ÇÇ 
}
ÉÉ 	
}
ÑÑ 
}ÖÖ †
hD:\Training\Micro Project\MicroProject\OKRManagementSystem\Services\Interfaces\ITeamManagementService.cs
	namespace 	
OKRManagementSystem
 
. 
Services &
.& '

Interfaces' 1
{ 
public 

	interface "
ITeamManagementService +
{ 
Task 
< 
UserDTO 
> )
PromoteEmployeeToManagerAsync 3
(3 4
int4 7

employeeId8 B
,B C
intD G
adminIdH O
,O P
stringQ W
?W X
notesY ^
)^ _
;_ `
Task		 
<		 
UserDTO		 
>		 (
DemoteManagerToEmployeeAsync		 2
(		2 3
int		3 6
	managerId		7 @
,		@ A
int		B E
adminId		F M
,		M N
string		O U
?		U V
reason		W ]
)		] ^
;		^ _
Task

 
<

 
IEnumerable

 
<

 
ManagerTeamDTO

 '
>

' (
>

( ))
AssignEmployeesToManagerAsync

* G
(

G H&
AssignEmployeeToManagerDTO

H b
dto

c f
,

f g
int

h k
adminId

l s
)

s t
;

t u
Task 
< 
bool 
> ,
 UnassignEmployeeFromManagerAsync 3
(3 4
int4 7
managerTeamId8 E
,E F
stringG M
?M N
reasonO U
)U V
;V W
Task 
< 
TeamOverviewDTO 
>  
GetTeamOverviewAsync 2
(2 3
)3 4
;4 5
Task 
< 
ManagerWithTeamDTO 
?  
>  !#
GetManagerWithTeamAsync" 9
(9 :
int: =
	managerId> G
)G H
;H I
Task 
< 
IEnumerable 
< 
EmployeeBasicDTO )
>) *
>* +'
GetUnassignedEmployeesAsync, G
(G H
)H I
;I J
Task 
< 
IEnumerable 
< 
ManagerWithTeamDTO +
>+ ,
>, -(
GetAllManagersWithTeamsAsync. J
(J K
)K L
;L M
Task 
< 
IEnumerable 
< 
EmployeeBasicDTO )
>) *
>* +&
GetEmployeesByManagerAsync, F
(F G
intG J
	managerIdK T
)T U
;U V
Task 
< 
IEnumerable 
< 
string 
>  
>  !*
GetManagerNamesByEmployeeAsync" @
(@ A
intA D

employeeIdE O
)O P
;P Q
Task 
< 
bool 
> !
ReassignEmployeeAsync (
(( )
int) ,

employeeId- 7
,7 8
int9 <
fromManagerId= J
,J K
intL O
toManagerIdP [
,[ \
int] `
adminIda h
,h i
stringj p
?p q
notesr w
)w x
;x y
} 
} ö	
]D:\Training\Micro Project\MicroProject\OKRManagementSystem\Services\Interfaces\IOtpService.cs
	namespace 	
OKRManagementSystem
 
. 
Services &
.& '

Interfaces' 1
{ 
public 

	interface 
IOtpService  
{ 
Task 
< 
string 
> 
GenerateOtpAsync %
(% &
string& ,
email- 2
,2 3
OtpType4 ;
type< @
)@ A
;A B
Task 
< 
bool 
> 
VerifyOtpAsync !
(! "
string" (
email) .
,. /
string0 6
otpCode7 >
,> ?
OtpType@ G
typeH L
)L M
;M N
Task		 
<		 
bool		 
>		 %
ResetPasswordWithOtpAsync		 ,
(		, -
string		- 3
email		4 9
,		9 :
string		; A
otpCode		B I
,		I J
string		K Q
newPassword		R ]
)		] ^
;		^ _
}

 
} …
fD:\Training\Micro Project\MicroProject\OKRManagementSystem\Services\Interfaces\INotificationService.cs
	namespace 	
OKRManagementSystem
 
. 
Services &
.& '

Interfaces' 1
{ 
public 

	interface  
INotificationService )
{ 
Task !
SendNotificationAsync "
(" #!
CreateNotificationDTO# 8!
createNotificationDto9 N
)N O
;O P
Task &
SendEmailNotificationAsync '
(' (
int( +
userId, 2
,2 3
string4 :
subject; B
,B C
stringD J
messageK R
)R S
;S T
Task		 *
NotifyObjectiveAssignmentAsync		 +
(		+ ,
int		, /
objectiveId		0 ;
,		; <
int		= @
	managerId		A J
)		J K
;		K L
Task

 *
NotifyKeyResultAssignmentAsync

 +
(

+ ,
int

, /
keyResultId

0 ;
,

; <
int

= @

employeeId

A K
)

K L
;

L M
Task /
#NotifyProgressUpdateSubmissionAsync 0
(0 1
int1 4
progressUpdateId5 E
,E F
intG J
	managerIdK T
)T U
;U V
Task -
!NotifyProgressUpdateApprovalAsync .
(. /
int/ 2
progressUpdateId3 C
,C D
intE H

employeeIdI S
,S T
boolU Y

isApprovedZ d
)d e
;e f
Task #
NotifyOverdueTasksAsync $
($ %
)% &
;& '
Task 3
'NotifyObjectiveCompletionSubmittedAsync 4
(4 5
int5 8
objectiveId9 D
,D E
intF I
	managerIdJ S
)S T
;T U
} 
} ¨%
aD:\Training\Micro Project\MicroProject\OKRManagementSystem\Services\Interfaces\IManagerService.cs
	namespace 	
OKRManagementSystem
 
. 
Services &
.& '

Interfaces' 1
{ 
public 

	interface 
IManagerService $
{ 
Task 
< 
IEnumerable 
< 
ObjectiveDTO %
>% &
>& '&
GetAssignedObjectivesAsync( B
(B C
intC F
	managerIdG P
)P Q
;Q R
Task		 
<		 
IEnumerable		 
<		 
KeyResultDTO		 %
>		% &
>		& '!
CreateKeyResultsAsync		( =
(		= >
int		> A
objectiveId		B M
,		M N
List		O S
<		S T
CreateKeyResultDTO		T f
>		f g
createKeyResultDtos		h {
)		{ |
;		| }
Task

 
<

 
KeyResultDTO

 
?

 
>

  
UpdateKeyResultAsync

 0
(

0 1
int

1 4
id

5 7
,

7 8
UpdateKeyResultDTO

9 K
updateKeyResultDto

L ^
)

^ _
;

_ `
Task 
< 
bool 
>  
DeleteKeyResultAsync '
(' (
int( +
id, .
). /
;/ 0
Task 
< 
IEnumerable 
< 
ProgressUpdateDTO *
>* +
>+ ,$
GetPendingApprovalsAsync- E
(E F
intF I
	managerIdJ S
)S T
;T U
Task 
< 
ProgressUpdateDTO 
? 
>  &
ApproveProgressUpdateAsync! ;
(; <
int< ?
progressUpdateId@ P
,P Q
intR U
	managerIdV _
,_ `
stringa g
?g h
commentsi q
=r s
nullt x
)x y
;y z
Task 
< 
ProgressUpdateDTO 
? 
>  %
RejectProgressUpdateAsync! :
(: ;
int; >
progressUpdateId? O
,O P
intQ T
	managerIdU ^
,^ _
string` f
?f g
commentsh p
=q r
nulls w
)w x
;x y
Task 
< 
bool 
> 
AddCommentAsync "
(" #
int# &
keyResultId' 2
,2 3
int4 7
	managerId8 A
,A B
stringC I
commentTextJ U
)U V
;V W
Task 
< 
IEnumerable 
< 
KeyResultDTO %
>% &
>& '"
GetTeamKeyResultsAsync( >
(> ?
int? B
	managerIdC L
)L M
;M N
Task 
< 
IEnumerable 
< 
UserDTO  
>  !
>! "
GetMyTeamAsync# 1
(1 2
int2 5
	managerId6 ?
)? @
;@ A
Task 
< 
IEnumerable 
< 
UserDTO  
>  !
>! "&
GetAvailableEmployeesAsync# =
(= >
)> ?
;? @
Task 
< 
bool 
> "
AddEmployeeToTeamAsync )
() *
int* -
	managerId. 7
,7 8
int9 <

employeeId= G
)G H
;H I
Task 
< 
bool 
> '
RemoveEmployeeFromTeamAsync .
(. /
int/ 2
	managerId3 <
,< =
int> A

employeeIdB L
)L M
;M N
Task 
< 
bool 
> *
SubmitObjectiveCompletionAsync 1
(1 2
int2 5
objectiveId6 A
,A B
intC F
	managerIdG P
,P Q
stringR X
completionNotesY h
)h i
;i j
Task 
< 
IEnumerable 
< 
ObjectiveDTO %
>% &
>& '$
GetObjectiveHistoryAsync( @
(@ A
intA D
	managerIdE N
)N O
;O P
Task 
< 
IEnumerable 
< 
ObjectiveDTO %
>% &
>& '$
GetActiveObjectivesAsync( @
(@ A
intA D
	managerIdE N
)N O
;O P
} 
} ä
bD:\Training\Micro Project\MicroProject\OKRManagementSystem\Services\Interfaces\IEmployeeService.cs
	namespace 	
OKRManagementSystem
 
. 
Services &
.& '

Interfaces' 1
{ 
public 

	interface 
IEmployeeService %
{ 
Task 
< 
IEnumerable 
< 
KeyResultDTO %
>% &
>& '&
GetAssignedKeyResultsAsync( B
(B C
intC F

employeeIdG Q
)Q R
;R S
Task 
< 
ProgressUpdateDTO 
> %
SubmitProgressUpdateAsync  9
(9 :#
CreateProgressUpdateDTO: Q#
createProgressUpdateDtoR i
,i j
intk n

employeeIdo y
)y z
;z {
Task		 
<		 
IEnumerable		 
<		 
ProgressUpdateDTO		 *
>		* +
>		+ ,%
GetMyProgressUpdatesAsync		- F
(		F G
int		G J

employeeId		K U
)		U V
;		V W
Task

 
<

 
IEnumerable

 
<

 
NotificationDTO

 (
>

( )
>

) *#
GetMyNotificationsAsync

+ B
(

B C
int

C F

employeeId

G Q
)

Q R
;

R S
Task 
< 
bool 
> '
MarkNotificationAsReadAsync .
(. /
int/ 2
notificationId3 A
,A B
intC F

employeeIdG Q
)Q R
;R S
} 
} ò"
_D:\Training\Micro Project\MicroProject\OKRManagementSystem\Services\Interfaces\IEmailService.cs
	namespace 	
OKRManagementSystem
 
. 
Services &
.& '

Interfaces' 1
{ 
public 

	interface 
IEmailService "
{ 
Task 
SendEmailAsync 
( 
string "
toEmail# *
,* +
string, 2
subject3 :
,: ;
string< B
bodyC G
,G H
stringI O
?O P
toNameQ W
=X Y
nullZ ^
)^ _
;_ `
Task -
!SendObjectiveAssignmentEmailAsync .
(. /
string/ 5
managerEmail6 B
,B C
stringD J
managerNameK V
,V W
stringX ^
objectiveTitle_ m
)m n
;n o
Task -
!SendKeyResultAssignmentEmailAsync .
(. /
string/ 5
employeeEmail6 C
,C D
stringE K
employeeNameL X
,X Y
stringZ `
keyResultTitlea o
,o p
stringq w
objectiveTitle	x Ü
)
Ü á
;
á à
Task		 !
SendWelcomeEmailAsync		 "
(		" #
string		# )
	userEmail		* 3
,		3 4
string		5 ;
userName		< D
,		D E
string		F L
temporaryPassword		M ^
)		^ _
;		_ `
Task

 *
SendProgressApprovalEmailAsync

 +
(

+ ,
string

, 2
employeeEmail

3 @
,

@ A
string

B H
employeeName

I U
,

U V
string

W ]
keyResultTitle

^ l
,

l m
bool

n r

isApproved

s }
,

} ~
string	

 Ö
?


Ö Ü
comments


á è
=


ê ë
null


í ñ
)


ñ ó
;


ó ò
Task +
SendObjectiveApprovalEmailAsync ,
(, -
string- 3
managerEmail4 @
,@ A
stringB H
managerNameI T
,T U
stringV \
objectiveTitle] k
,k l
boolm q

isApprovedr |
,| }
string	~ Ñ
?
Ñ Ö
comments
Ü é
=
è ê
null
ë ï
)
ï ñ
;
ñ ó
Task #
SendPromotionEmailAsync $
($ %
string% +
	userEmail, 5
,5 6
string7 =
userName> F
,F G
stringH N
newRoleO V
)V W
;W X
Task $
SendRoleChangeEmailAsync %
(% &
string& ,
	userEmail- 6
,6 7
string8 >
userName? G
,G H
stringI O
newRoleP W
,W X
stringY _
?_ `
reasona g
=h i
nullj n
)n o
;o p
Task (
SendTeamAssignmentEmailAsync )
() *
string* 0
employeeEmail1 >
,> ?
string@ F
employeeNameG S
,S T
stringU [
managerName\ g
)g h
;h i
Task *
SendTeamUnassignmentEmailAsync +
(+ ,
string, 2
employeeEmail3 @
,@ A
stringB H
employeeNameI U
,U V
stringW ]
managerName^ i
,i j
stringk q
?q r
reasons y
=z {
null	| Ä
)
Ä Å
;
Å Ç
Task *
SendTeamReassignmentEmailAsync +
(+ ,
string, 2
employeeEmail3 @
,@ A
stringB H
employeeNameI U
,U V
stringW ]
newManagerName^ l
)l m
;m n
Task -
!SendManagerNotificationEmailAsync .
(. /
string/ 5
managerEmail6 B
,B C
stringD J
managerNameK V
,V W
stringX ^
employeeName_ k
,k l
stringm s
actiont z
)z {
;{ |
} 
} 
^D:\Training\Micro Project\MicroProject\OKRManagementSystem\Services\Interfaces\IAuthService.cs
	namespace 	
OKRManagementSystem
 
. 
Services &
.& '

Interfaces' 1
{ 
public 

	interface 
IAuthService !
{ 
Task 
< 
LoginResponseDTO 
? 
> 

LoginAsync  *
(* +
LoginDTO+ 3
loginDto4 <
)< =
;= >
Task 
< 
UserDTO 
? 
> 
RegisterAsync $
($ %
CreateUserDTO% 2
createUserDto3 @
)@ A
;A B
Task		 
<		 
string		 
>		 !
GenerateJwtTokenAsync		 *
(		* +
UserDTO		+ 2
user		3 7
)		7 8
;		8 9
Task

 
<

 
bool

 
>

 
ValidateTokenAsync

 %
(

% &
string

& ,
token

- 2
)

2 3
;

3 4
} 
} ˇ4
_D:\Training\Micro Project\MicroProject\OKRManagementSystem\Services\Interfaces\IAdminService.cs
	namespace 	
OKRManagementSystem
 
. 
Services &
.& '

Interfaces' 1
{ 
public 

	interface 
IAdminService "
{ 
Task 
< 
IEnumerable 
< 
UserDTO  
>  !
>! "
GetAllUsersAsync# 3
(3 4
)4 5
;5 6
Task		 
<		 
UserDTO		 
?		 
>		 
GetUserByIdAsync		 '
(		' (
int		( +
id		, .
)		. /
;		/ 0
Task

 
<

 
UserDTO

 
>

 
CreateUserAsync

 %
(

% &
CreateUserDTO

& 3
createUserDto

4 A
)

A B
;

B C
Task 
< 
UserDTO 
? 
> 
UpdateUserAsync &
(& '
int' *
id+ -
,- .
UpdateUserDTO/ <
updateUserDto= J
)J K
;K L
Task 
< 
bool 
> 
DeleteUserAsync "
(" #
int# &
id' )
)) *
;* +
Task 
< 
IEnumerable 
< 
ObjectiveDTO %
>% &
>& '!
GetAllObjectivesAsync( =
(= >
)> ?
;? @
Task 
< 
ObjectiveDTO 
>  
CreateObjectiveAsync /
(/ 0
CreateObjectiveDTO0 B
createObjectiveDtoC U
,U V
intW Z
adminId[ b
)b c
;c d
Task 
< 
ObjectiveDTO 
? 
>  
UpdateObjectiveAsync 0
(0 1
int1 4
id5 7
,7 8
UpdateObjectiveDTO9 K
updateObjectiveDtoL ^
)^ _
;_ `
Task 
< 
bool 
>  
DeleteObjectiveAsync '
(' (
int( +
id, .
). /
;/ 0
Task 
< 
byte 
[ 
] 
> 
GenerateReportAsync (
(( )
)) *
;* +
Task 
< 
bool 
> !
ApproveObjectiveAsync (
(( )
int) ,
adminId- 4
,4 5
int6 9
objectiveId: E
,E F
stringG M
?M N
commentsO W
)W X
;X Y
Task 
< 
bool 
> )
RequestObjectiveRevisionAsync 0
(0 1
int1 4
adminId5 <
,< =
int> A
objectiveIdB M
,M N
stringO U
?U V
commentsW _
)_ `
;` a
Task 
< 
IEnumerable 
< 
AdminProgressDTO )
>) *
>* +0
$GetPendingObjectivesForApprovalAsync, P
(P Q
intQ T
adminIdU \
)\ ]
;] ^
Task 
< 
IEnumerable 
< 
HistoryItemDTO '
>' (
>( ) 
GetAdminHistoryAsync* >
(> ?
int? B
adminIdC J
)J K
;K L
Task 
< 
IEnumerable 
< 
ObjectiveDTO %
>% &
>& '!
SearchObjectivesAsync( =
(= >
string> D
queryE J
)J K
;K L
Task 
< 
byte 
[ 
] 
> '
GenerateFilteredReportAsync 0
(0 1
DateTime1 9
?9 :
	startDate; D
=E F
nullG K
,K L
DateTimeM U
?U V
endDateW ^
=_ `
nulla e
)e f
;f g
Task 
< 
IEnumerable 
< 
ObjectiveDTO %
>% &
>& '&
GetFilteredObjectivesAsync( B
(B C
DateTime 
? 
	startDate 
,  
DateTime! )
?) *
endDate+ 2
,2 3
string4 :
?: ;
searchTitle< G
,G H
stringI O
?O P
statusQ W
,W X
intY \
page] a
,a b
intc f
pageSizeg o
)o p
;p q
Task 
< 
int 
> +
GetFilteredObjectivesCountAsync 1
(1 2
DateTime 
? 
	startDate 
,  
DateTime! )
?) *
endDate+ 2
,2 3
string4 :
?: ;
searchTitle< G
,G H
stringI O
?O P
statusQ W
)W X
;X Y
Task 
< 
IEnumerable 
< 
ObjectiveDTO %
>% &
>& '>
2GetObjectivesPendingManagerCompletionApprovalAsync( Z
(Z [
)[ \
;\ ]
Task 
< 
bool 
> 2
&ApproveManagerObjectiveCompletionAsync 9
(9 :
int: =
objectiveId> I
,I J
intK N
adminIdO V
,V W
boolX \

isApproved] g
,g h
stringi o
approvalNotesp }
)} ~
;~ 
Task   
<   
IEnumerable   
<   
ObjectiveDTO   %
>  % &
>  & '/
#GetCompletedObjectivesForAdminAsync  ( K
(  K L
int  L O
adminId  P W
)  W X
;  X Y
Task## 
<## 
bool## 
>## 9
-ApproveProgressUpdateWithObjectiveImpactAsync## @
(##@ A
int##A D
progressUpdateId##E U
,##U V
int##W Z
adminId##[ b
,##b c
string##d j
?##j k
comments##l t
)##t u
;##u v
Task$$ 
<$$ 
IEnumerable$$ 
<$$ 
ObjectiveDTO$$ %
>$$% &
>$$& '<
0GetObjectivesRequiringAdminProgressApprovalAsync$$( X
($$X Y
int$$Y \
adminId$$] d
)$$d e
;$$e f
}%% 
}&& Øa
VD:\Training\Micro Project\MicroProject\OKRManagementSystem\Services\EmployeeService.cs
	namespace 	
OKRManagementSystem
 
. 
Services &
{ 
public 

class 
EmployeeService  
:! "
IEmployeeService# 3
{		 
private

 
readonly

  
IKeyResultRepository

 - 
_keyResultRepository

. B
;

B C
private 
readonly %
IProgressUpdateRepository 2%
_progressUpdateRepository3 L
;L M
private 
readonly #
INotificationRepository 0#
_notificationRepository1 H
;H I
private 
readonly  
INotificationService - 
_notificationService. B
;B C
public 
EmployeeService 
(  
IKeyResultRepository  
keyResultRepository! 4
,4 5%
IProgressUpdateRepository %$
progressUpdateRepository& >
,> ?#
INotificationRepository #"
notificationRepository$ :
,: ; 
INotificationService  
notificationService! 4
)4 5
{ 	 
_keyResultRepository  
=! "
keyResultRepository# 6
;6 7%
_progressUpdateRepository %
=& '$
progressUpdateRepository( @
;@ A#
_notificationRepository #
=$ %"
notificationRepository& <
;< = 
_notificationService  
=! "
notificationService# 6
;6 7
} 	
public 
async 
Task 
< 
IEnumerable %
<% &
KeyResultDTO& 2
>2 3
>3 4&
GetAssignedKeyResultsAsync5 O
(O P
intP S

employeeIdT ^
)^ _
{ 	
var 

keyResults 
= 
await " 
_keyResultRepository# 7
.7 8(
GetKeyResultsByAssigneeAsync8 T
(T U

employeeIdU _
)_ `
;` a
return 

keyResults 
. 
Select $
($ %
MapToKeyResultDTO% 6
)6 7
;7 8
} 	
public!! 
async!! 
Task!! 
<!! 
ProgressUpdateDTO!! *
>!!* +%
SubmitProgressUpdateAsync!!, E
(!!E F#
CreateProgressUpdateDTO!!F ]#
createProgressUpdateDto!!^ u
,!!u v
int!!w z

employeeId	!!{ Ö
)
!!Ö Ü
{"" 
try## 
{$$ 
var%% 
progressUpdate%% 
=%% 
new%%  
ProgressUpdate%%! /
{&& 	
KeyResultId'' 
='' #
createProgressUpdateDto'' 1
.''1 2
KeyResultId''2 =
,''= >
UpdatedById(( 
=(( 

employeeId(( $
,(($ %
CurrentValue)) 
=)) #
createProgressUpdateDto)) 2
.))2 3
CurrentValue))3 ?
,))? @
Comments** 
=** #
createProgressUpdateDto** .
.**. /
Comments**/ 7
??**8 :
string**; A
.**A B
Empty**B G
,**G H
Status++ 
=++ 
UpdateStatus++ !
.++! "
Pending++" )
,++) *

UpdateDate,, 
=,, 
DateTime,, !
.,,! "
UtcNow,," (
}-- 	
;--	 

var// 
created// 
=// 
await// %
_progressUpdateRepository// 5
.//5 6%
CreateProgressUpdateAsync//6 O
(//O P
progressUpdate//P ^
)//^ _
;//_ `
var22 
	keyResult22 
=22 
await22  
_keyResultRepository22 2
.222 3!
GetKeyResultByIdAsync223 H
(22H I#
createProgressUpdateDto22I `
.22` a
KeyResultId22a l
)22l m
;22m n
if33 

(33 
	keyResult33 
?33 
.33 
	Objective33  
?33  !
.33! "
AssignedToId33" .
!=33/ 1
null332 6
)336 7
{44 	
try55 
{66 
await77  
_notificationService77 *
.77* +/
#NotifyProgressUpdateSubmissionAsync77+ N
(77N O
created77O V
.77V W
ProgressUpdateId77W g
,77g h
	keyResult77i r
.77r s
	Objective77s |
.77| }
AssignedToId	77} â
)
77â ä
;
77ä ã
}88 
catch99 
(99 
	Exception99 
ex99 
)99  
{:: 
Console<< 
.<< 
	WriteLine<< !
(<<! "
$"<<" $
$str<<$ A
{<<A B
ex<<B D
.<<D E
Message<<E L
}<<L M
"<<M N
)<<N O
;<<O P
}== 
}>> 	
return@@ "
MapToProgressUpdateDTO@@ %
(@@% &
created@@& -
)@@- .
;@@. /
}AA 
catchBB 	
(BB
 
	ExceptionBB 
exBB 
)BB 
{CC 
ConsoleDD 
.DD 
	WriteLineDD 
(DD 
$"DD 
$strDD @
{DD@ A
exDDA C
.DDC D
MessageDDD K
}DDK L
"DDL M
)DDM N
;DDN O
ConsoleEE 
.EE 
	WriteLineEE 
(EE 
$"EE 
$strEE )
{EE) *
exEE* ,
.EE, -

StackTraceEE- 7
}EE7 8
"EE8 9
)EE9 :
;EE: ;
throwFF 
;FF 
}GG 
}HH 
publicKK 
asyncKK 
TaskKK 
<KK 
IEnumerableKK %
<KK% &
ProgressUpdateDTOKK& 7
>KK7 8
>KK8 9%
GetMyProgressUpdatesAsyncKK: S
(KKS T
intKKT W

employeeIdKKX b
)KKb c
{LL 	
varMM 
progressUpdatesMM 
=MM  !
awaitMM" '%
_progressUpdateRepositoryMM( A
.MMA B)
GetProgressUpdatesByUserAsyncMMB _
(MM_ `

employeeIdMM` j
)MMj k
;MMk l
returnNN 
progressUpdatesNN "
.NN" #
SelectNN# )
(NN) *"
MapToProgressUpdateDTONN* @
)NN@ A
;NNA B
}OO 	
publicQQ 
asyncQQ 
TaskQQ 
<QQ 
IEnumerableQQ %
<QQ% &
NotificationDTOQQ& 5
>QQ5 6
>QQ6 7#
GetMyNotificationsAsyncQQ8 O
(QQO P
intQQP S

employeeIdQQT ^
)QQ^ _
{RR 	
varSS 
notificationsSS 
=SS 
awaitSS  %#
_notificationRepositorySS& =
.SS= >'
GetNotificationsByUserAsyncSS> Y
(SSY Z

employeeIdSSZ d
)SSd e
;SSe f
returnTT 
notificationsTT  
.TT  !
SelectTT! '
(TT' (
nTT( )
=>TT* ,
newTT- 0
NotificationDTOTT1 @
{UU 
NotificationIdVV 
=VV  
nVV! "
.VV" #
NotificationIdVV# 1
,VV1 2
MessageWW 
=WW 
nWW 
.WW 
MessageWW #
,WW# $
	CreatedAtXX 
=XX 
nXX 
.XX 
	CreatedAtXX '
,XX' (
IsReadYY 
=YY 
nYY 
.YY 
IsReadYY !
,YY! "
RelatedEntityIdZZ 
=ZZ  !
nZZ" #
.ZZ# $
RelatedEntityIdZZ$ 3
}[[ 
)[[ 
;[[ 
}\\ 	
public^^ 
async^^ 
Task^^ 
<^^ 
bool^^ 
>^^ '
MarkNotificationAsReadAsync^^  ;
(^^; <
int^^< ?
notificationId^^@ N
,^^N O
int^^P S

employeeId^^T ^
)^^^ _
{__ 	
var`` 
notifications`` 
=`` 
await``  %#
_notificationRepository``& =
.``= >'
GetNotificationsByUserAsync``> Y
(``Y Z

employeeId``Z d
)``d e
;``e f
varaa 
notificationaa 
=aa 
notificationsaa ,
.aa, -
FirstOrDefaultaa- ;
(aa; <
naa< =
=>aa> @
naaA B
.aaB C
NotificationIdaaC Q
==aaR T
notificationIdaaU c
)aac d
;aad e
ifcc 
(cc 
notificationcc 
==cc 
nullcc  $
)cc$ %
returncc& ,
falsecc- 2
;cc2 3
awaitee #
_notificationRepositoryee )
.ee) *
MarkAsReadAsyncee* 9
(ee9 :
notificationIdee: H
)eeH I
;eeI J
returnff 
trueff 
;ff 
}gg 	
privateii 
staticii 
KeyResultDTOii #
MapToKeyResultDTOii$ 5
(ii5 6
	KeyResultii6 ?
	keyResultii@ I
)iiI J
{jj 
returnkk 

newkk 
KeyResultDTOkk 
{ll 
KeyResultIdmm 
=mm 
	keyResultmm 
.mm  
KeyResultIdmm  +
,mm+ ,
ObjectiveIdnn 
=nn 
	keyResultnn 
.nn  
ObjectiveIdnn  +
,nn+ ,
Titleoo 
=oo 
	keyResultoo 
.oo 
Titleoo 
,oo  

TargetTypepp 
=pp 
	keyResultpp 
.pp 

TargetTypepp )
.pp) *
ToStringpp* 2
(pp2 3
)pp3 4
,pp4 5
TargetValueqq 
=qq 
	keyResultqq 
.qq  
TargetValueqq  +
,qq+ ,
CurrentValuerr 
=rr 
	keyResultrr  
.rr  !
CurrentValuerr! -
,rr- .

AssignedToss 
=ss 
	keyResultss 
.ss 

AssignedToss )
?ss) *
.ss* +
FullNamess+ 3
??ss4 6
$strss7 C
,ssC D
Statustt 
=tt 
	keyResulttt 
.tt 
Statustt !
.tt! "
ToStringtt" *
(tt* +
)tt+ ,
,tt, -
	CreatedAtuu 
=uu 
	keyResultuu 
.uu 
	CreatedAtuu '
}vv 
;vv 
}ww 
privatezz 
staticzz 
ProgressUpdateDTOzz ("
MapToProgressUpdateDTOzz) ?
(zz? @
ProgressUpdatezz@ N
progressUpdatezzO ]
)zz] ^
{{{ 	
return|| 
new|| 
ProgressUpdateDTO|| (
{}} 
ProgressUpdateId~~  
=~~! "
progressUpdate~~# 1
.~~1 2
ProgressUpdateId~~2 B
,~~B C
KeyResultId 
= 
progressUpdate ,
., -
KeyResultId- 8
,8 9
	UpdatedBy
ÄÄ 
=
ÄÄ 
progressUpdate
ÄÄ *
.
ÄÄ* +
	UpdatedBy
ÄÄ+ 4
.
ÄÄ4 5
FullName
ÄÄ5 =
,
ÄÄ= >

UpdateDate
ÅÅ 
=
ÅÅ 
progressUpdate
ÅÅ +
.
ÅÅ+ ,

UpdateDate
ÅÅ, 6
,
ÅÅ6 7
CurrentValue
ÇÇ 
=
ÇÇ 
progressUpdate
ÇÇ -
.
ÇÇ- .
CurrentValue
ÇÇ. :
,
ÇÇ: ;
Comments
ÉÉ 
=
ÉÉ 
progressUpdate
ÉÉ )
.
ÉÉ) *
Comments
ÉÉ* 2
,
ÉÉ2 3
Status
ÑÑ 
=
ÑÑ 
progressUpdate
ÑÑ '
.
ÑÑ' (
Status
ÑÑ( .
.
ÑÑ. /
ToString
ÑÑ/ 7
(
ÑÑ7 8
)
ÑÑ8 9
,
ÑÑ9 :

ApprovedBy
ÖÖ 
=
ÖÖ 
progressUpdate
ÖÖ +
.
ÖÖ+ ,

ApprovedBy
ÖÖ, 6
?
ÖÖ6 7
.
ÖÖ7 8
FullName
ÖÖ8 @
,
ÖÖ@ A
ApprovalDate
ÜÜ 
=
ÜÜ 
progressUpdate
ÜÜ -
.
ÜÜ- .
ApprovalDate
ÜÜ. :
}
áá 
;
áá 
}
àà 	
}
ââ 
}ää ≠§
SD:\Training\Micro Project\MicroProject\OKRManagementSystem\Services\EmailService.cs
	namespace 	
OKRManagementSystem
 
. 
Services &
{ 
public 

class 
EmailService 
: 
IEmailService  -
{ 
private 
readonly 
IConfiguration '
_configuration( 6
;6 7
public		 
EmailService		 
(		 
IConfiguration		 *
configuration		+ 8
)		8 9
{

 	
_configuration 
= 
configuration *
;* +
} 	
public 
async 
Task !
SendWelcomeEmailAsync /
(/ 0
string0 6
	userEmail7 @
,@ A
stringB H
userNameI Q
,Q R
stringS Y
temporaryPasswordZ k
)k l
{ 	
var 
subject 
= 
$str N
;N O
var 
body 
= 
$@" 
$str 
{ 
userName 
} 
$str 
{ 
	userEmail !
}! "
$str" O
{O P
temporaryPasswordP a
}a b
$str(b 
"(( 
;(( 
await)) 
SendEmailAsync))  
())  !
	userEmail))! *
,))* +
subject)), 3
,))3 4
body))5 9
,))9 :
userName)); C
)))C D
;))D E
}** 	
public++ 
async++ 
Task++ 
SendEmailAsync++ (
(++( )
string++) /
toEmail++0 7
,++7 8
string++9 ?
subject++@ G
,++G H
string++I O
body++P T
,++T U
string++V \
?++\ ]
toName++^ d
=++e f
null++g k
)++k l
{,, 	
try-- 
{.. 
var// 
emailSettings// !
=//" #
_configuration//$ 2
.//2 3

GetSection//3 =
(//= >
$str//> M
)//M N
;//N O
var00 

smtpServer00 
=00  
emailSettings00! .
[00. /
$str00/ ;
]00; <
;00< =
var11 
port11 
=11 
int11 
.11 
Parse11 $
(11$ %
emailSettings11% 2
[112 3
$str113 9
]119 :
)11: ;
;11; <
var22 
username22 
=22 
emailSettings22 ,
[22, -
$str22- 7
]227 8
;228 9
var33 
password33 
=33 
emailSettings33 ,
[33, -
$str33- 7
]337 8
;338 9
var44 
	fromEmail44 
=44 
emailSettings44  -
[44- .
$str44. 9
]449 :
;44: ;
var55 
fromName55 
=55 
emailSettings55 ,
[55, -
$str55- 7
]557 8
;558 9
using66 
var66 
client66  
=66! "
new66# &

SmtpClient66' 1
(661 2

smtpServer662 <
,66< =
port66> B
)66B C
{77 
	EnableSsl88 
=88 
true88  $
,88$ %
Credentials99 
=99  !
new99" %
NetworkCredential99& 7
(997 8
username998 @
,99@ A
password99B J
)99J K
}:: 
;:: 
var;; 
mailMessage;; 
=;;  !
new;;" %
MailMessage;;& 1
{<< 
From== 
=== 
new== 
MailAddress== *
(==* +
	fromEmail==+ 4
,==4 5
fromName==6 >
)==> ?
,==? @
Subject>> 
=>> 
subject>> %
,>>% &
Body?? 
=?? 
body?? 
,??  

IsBodyHtml@@ 
=@@  
true@@! %
}AA 
;AA 
mailMessageBB 
.BB 
ToBB 
.BB 
AddBB "
(BB" #
newBB# &
MailAddressBB' 2
(BB2 3
toEmailBB3 :
,BB: ;
toNameBB< B
??BBC E
toEmailBBF M
)BBM N
)BBN O
;BBO P
awaitCC 
clientCC 
.CC 
SendMailAsyncCC *
(CC* +
mailMessageCC+ 6
)CC6 7
;CC7 8
}DD 
catchEE 
(EE 
	ExceptionEE 
exEE 
)EE  
{FF 
ConsoleGG 
.GG 
	WriteLineGG !
(GG! "
$"GG" $
$strGG$ :
{GG: ;
exGG; =
.GG= >
MessageGG> E
}GGE F
"GGF G
)GGG H
;GGH I
}HH 
}II 	
publicJJ 
asyncJJ 
TaskJJ -
!SendObjectiveAssignmentEmailAsyncJJ ;
(JJ; <
stringJJ< B
managerEmailJJC O
,JJO P
stringJJQ W
managerNameJJX c
,JJc d
stringJJe k
objectiveTitleJJl z
)JJz {
{KK 	
varLL 
subjectLL 
=LL 
$strLL 2
;LL2 3
varMM 
bodyMM 
=MM 
$@"MM 
$strMQ 
{QQ 
managerNameQQ &
}QQ& '
$strQT' 
{TT 
objectiveTitleTT '
}TT' (
$strTY( 
"YY 
;YY 
awaitZZ 
SendEmailAsyncZZ  
(ZZ  !
managerEmailZZ! -
,ZZ- .
subjectZZ/ 6
,ZZ6 7
bodyZZ8 <
,ZZ< =
managerNameZZ> I
)ZZI J
;ZZJ K
}[[ 	
public\\ 
async\\ 
Task\\ -
!SendKeyResultAssignmentEmailAsync\\ ;
(\\; <
string\\< B
employeeEmail\\C P
,\\P Q
string\\R X
employeeName\\Y e
,\\e f
string\\g m
keyResultTitle\\n |
,\\| }
string	\\~ Ñ
objectiveTitle
\\Ö ì
)
\\ì î
{]] 	
var^^ 
subject^^ 
=^^ 
$str^^ 3
;^^3 4
var__ 
body__ 
=__ 
$@"__ 
$str_c 
{cc 
employeeNamecc '
}cc' (
$strcf( 
{ff 
keyResultTitleff '
}ff' (
$strfg( 0
{gg0 1
objectiveTitlegg1 ?
}gg? @
$strgl@ 
"ll 
;ll 
awaitmm 
SendEmailAsyncmm  
(mm  !
employeeEmailmm! .
,mm. /
subjectmm0 7
,mm7 8
bodymm9 =
,mm= >
employeeNamemm? K
)mmK L
;mmL M
}nn 	
publicoo 
asyncoo 
Taskoo *
SendProgressApprovalEmailAsyncoo 8
(oo8 9
stringoo9 ?
employeeEmailoo@ M
,ooM N
stringooO U
employeeNameooV b
,oob c
stringood j
keyResultTitleook y
,ooy z
booloo{ 

isApproved
ooÄ ä
,
ooä ã
string
ooå í
?
ooí ì
comments
ooî ú
=
ooù û
null
ooü £
)
oo£ §
{pp 	
varqq 
statusqq 
=qq 

isApprovedqq #
?qq$ %
$strqq& 0
:qq1 2
$strqq3 =
;qq= >
varrr 
colorrr 
=rr 

isApprovedrr "
?rr# $
$strrr% .
:rr/ 0
$strrr1 :
;rr: ;
varss 
subjectss 
=ss 
$"ss 
$strss ,
{ss, -
statusss- 3
}ss3 4
"ss4 5
;ss5 6
vartt 
bodytt 
=tt 
$@"tt 
$strtw (
{ww( )
statusww) /
}ww/ 0
$strwx0 
{xx 
employeeNamexx '
}xx' (
$strxy( /
{yy/ 0
keyResultTitleyy0 >
}yy> ?
$stryy? c
{yyc d
coloryyd i
}yyi j
$stryyj l
{yyl m
statusyym s
.yys t
ToLoweryyt {
(yy{ |
)yy| }
}yy} ~
$str	yy~ å
"
yyå ç
;
yyç é
ifzz 
(zz 
!zz 
stringzz 
.zz 
IsNullOrEmptyzz %
(zz% &
commentszz& .
)zz. /
)zz/ 0
{{{ 
body|| 
+=|| 
$@"|| 
$str|} j
{}}j k
color}}k p
}}}p q
$str}q 
{ 
comments !
}! "
$str	Ä" 
"
ÄÄ 
;
ÄÄ 
}
ÅÅ 
body
ÇÇ 
+=
ÇÇ 
$str
ÇÜ 
;
ÜÜ 
await
áá 
SendEmailAsync
áá  
(
áá  !
employeeEmail
áá! .
,
áá. /
subject
áá0 7
,
áá7 8
body
áá9 =
,
áá= >
employeeName
áá? K
)
ááK L
;
ááL M
}
àà 	
public
ââ 
async
ââ 
Task
ââ -
SendObjectiveApprovalEmailAsync
ââ 9
(
ââ9 :
string
ââ: @
managerEmail
ââA M
,
ââM N
string
ââO U
managerName
ââV a
,
ââa b
string
ââc i
objectiveTitle
ââj x
,
ââx y
bool
ââz ~

isApprovedââ â
,âââ ä
stringââã ë
?ââë í
commentsââì õ
=ââú ù
nullââû ¢
)ââ¢ £
{
ää 	
var
ãã 
status
ãã 
=
ãã 

isApproved
ãã #
?
ãã$ %
$str
ãã& 0
:
ãã1 2
$str
ãã3 C
;
ããC D
var
åå 
color
åå 
=
åå 

isApproved
åå "
?
åå# $
$str
åå% .
:
åå/ 0
$str
åå1 :
;
åå: ;
var
çç 
subject
çç 
=
çç 
$"
çç 
$str
çç &
{
çç& '
status
çç' -
}
çç- .
"
çç. /
;
çç/ 0
var
éé 
body
éé 
=
éé 
$@"
éé 
$str
éë "
{
ëë" #
status
ëë# )
}
ëë) *
$str
ëí* 
{
íí 
managerName
íí &
}
íí& '
$str
íì' .
{
ìì. /
objectiveTitle
ìì/ =
}
ìì= >
$str
ìì> b
{
ììb c
color
ììc h
}
ììh i
$str
ììi k
{
ììk l
status
ììl r
.
ììr s
ToLower
ììs z
(
ììz {
)
ìì{ |
}
ìì| }
$strìì} ã
"ììã å
;ììå ç
if
îî 
(
îî 
!
îî 
string
îî 
.
îî 
IsNullOrEmpty
îî %
(
îî% &
comments
îî& .
)
îî. /
)
îî/ 0
{
ïï 
body
ññ 
+=
ññ 
$@"
ññ 
$str
ñó j
{
óój k
color
óók p
}
óóp q
$str
óôq 
{
ôô 
comments
ôô !
}
ôô! "
$str
ôö" 
"
öö 
;
öö 
}
õõ 
body
úú 
+=
úú 
$str
ú† 
;
†† 
await
°° 
SendEmailAsync
°°  
(
°°  !
managerEmail
°°! -
,
°°- .
subject
°°/ 6
,
°°6 7
body
°°8 <
,
°°< =
managerName
°°> I
)
°°I J
;
°°J K
}
¢¢ 	
public
¶¶ 
async
¶¶ 
Task
¶¶ %
SendPromotionEmailAsync
¶¶ 1
(
¶¶1 2
string
¶¶2 8
	userEmail
¶¶9 B
,
¶¶B C
string
¶¶D J
userName
¶¶K S
,
¶¶S T
string
¶¶U [
newRole
¶¶\ c
)
¶¶c d
{
ßß 	
var
®® 
subject
®® 
=
®® 
$str
®® B
;
®®B C
var
©© 
	roleColor
©© 
=
©© 
newRole
©© #
==
©©$ &
$str
©©' 0
?
©©1 2
$str
©©3 <
:
©©= >
$str
©©? H
;
©©H I
var
™™ 
body
™™ 
=
™™ 
$@"
™™ 
$str
™Æ 
{
ÆÆ 
userName
ÆÆ #
}
ÆÆ# $
$str
Æ∞$ 2
{
∞∞2 3
	roleColor
∞∞3 <
}
∞∞< =
$str
∞±= 
{
±± 
newRole
±±  
.
±±  !
ToUpper
±±! (
(
±±( )
)
±±) *
}
±±* +
$str
±≤+ 
"
≤≤ 
;
≤≤ 
if
≥≥ 
(
≥≥ 
newRole
≥≥ 
==
≥≥ 
$str
≥≥ $
)
≥≥$ %
{
¥¥ 
body
µµ 
+=
µµ 
$@"
µµ 
$str
µº 
"
ºº 
;
ºº 
}
ΩΩ 
else
ææ 
{
øø 
body
¿¿ 
+=
¿¿ 
$@"
¿¿ 
$str
¿∆ 
"
∆∆ 
;
∆∆ 
}
«« 
body
»» 
+=
»» 
$@"
»» 
$str
»Ã 
"
ÃÃ 
;
ÃÃ 
await
ÕÕ 
SendEmailAsync
ÕÕ  
(
ÕÕ  !
	userEmail
ÕÕ! *
,
ÕÕ* +
subject
ÕÕ, 3
,
ÕÕ3 4
body
ÕÕ5 9
,
ÕÕ9 :
userName
ÕÕ; C
)
ÕÕC D
;
ÕÕD E
}
ŒŒ 	
public
œœ 
async
œœ 
Task
œœ &
SendRoleChangeEmailAsync
œœ 2
(
œœ2 3
string
œœ3 9
	userEmail
œœ: C
,
œœC D
string
œœE K
userName
œœL T
,
œœT U
string
œœV \
newRole
œœ] d
,
œœd e
string
œœf l
?
œœl m
reason
œœn t
=
œœu v
null
œœw {
)
œœ{ |
{
–– 	
var
—— 
subject
—— 
=
—— 
$str
—— '
;
——' (
var
““ 
body
““ 
=
““ 
$@"
““ 
$str
“÷ 
{
÷÷ 
userName
÷÷ #
}
÷÷# $
$str
÷Ÿ$ 
{
ŸŸ 
newRole
ŸŸ  
.
ŸŸ  !
ToUpper
ŸŸ! (
(
ŸŸ( )
)
ŸŸ) *
}
ŸŸ* +
$str
Ÿ⁄+ 
"
⁄⁄ 
;
⁄⁄ 
if
€€ 
(
€€ 
!
€€ 
string
€€ 
.
€€ 
IsNullOrEmpty
€€ %
(
€€% &
reason
€€& ,
)
€€, -
)
€€- .
{
‹‹ 
body
›› 
+=
›› 
$@"
›› 
$str
›ﬂ  
{
ﬂﬂ  !
reason
ﬂﬂ! '
}
ﬂﬂ' (
$str
ﬂ‡( 
"
‡‡ 
;
‡‡ 
}
·· 
body
‚‚ 
+=
‚‚ 
$@"
‚‚ 
$str
‚Ê 
"
ÊÊ 
;
ÊÊ 
await
ÁÁ 
SendEmailAsync
ÁÁ  
(
ÁÁ  !
	userEmail
ÁÁ! *
,
ÁÁ* +
subject
ÁÁ, 3
,
ÁÁ3 4
body
ÁÁ5 9
,
ÁÁ9 :
userName
ÁÁ; C
)
ÁÁC D
;
ÁÁD E
}
ËË 	
public
ÈÈ 
async
ÈÈ 
Task
ÈÈ *
SendTeamAssignmentEmailAsync
ÈÈ 6
(
ÈÈ6 7
string
ÈÈ7 =
employeeEmail
ÈÈ> K
,
ÈÈK L
string
ÈÈM S
employeeName
ÈÈT `
,
ÈÈ` a
string
ÈÈb h
managerName
ÈÈi t
)
ÈÈt u
{
ÍÍ 	
var
ÎÎ 
subject
ÎÎ 
=
ÎÎ 
$str
ÎÎ +
;
ÎÎ+ ,
var
ÏÏ 
body
ÏÏ 
=
ÏÏ 
$@"
ÏÏ 
$str
Ï 
{
 
employeeName
 '
}
' (
$str
Û( 
{
ÛÛ 
managerName
ÛÛ $
}
ÛÛ$ %
$str
Ûˇ% 
"
ˇˇ 
;
ˇˇ 
await
ÄÄ 
SendEmailAsync
ÄÄ  
(
ÄÄ  !
employeeEmail
ÄÄ! .
,
ÄÄ. /
subject
ÄÄ0 7
,
ÄÄ7 8
body
ÄÄ9 =
,
ÄÄ= >
employeeName
ÄÄ? K
)
ÄÄK L
;
ÄÄL M
}
ÅÅ 	
public
ÇÇ 
async
ÇÇ 
Task
ÇÇ ,
SendTeamUnassignmentEmailAsync
ÇÇ 8
(
ÇÇ8 9
string
ÇÇ9 ?
employeeEmail
ÇÇ@ M
,
ÇÇM N
string
ÇÇO U
employeeName
ÇÇV b
,
ÇÇb c
string
ÇÇd j
managerName
ÇÇk v
,
ÇÇv w
string
ÇÇx ~
?
ÇÇ~ 
reasonÇÇÄ Ü
=ÇÇá à
nullÇÇâ ç
)ÇÇç é
{
ÉÉ 	
var
ÑÑ 
subject
ÑÑ 
=
ÑÑ 
$str
ÑÑ 2
;
ÑÑ2 3
var
ÖÖ 
body
ÖÖ 
=
ÖÖ 
$@"
ÖÖ 
$str
Öâ 
{
ââ 
employeeName
ââ '
}
ââ' (
$str
âä( -
{
ää- .
managerName
ää. 9
}
ää9 :
$str
ää: K
"
ääK L
;
ääL M
if
ãã 
(
ãã 
!
ãã 
string
ãã 
.
ãã 
IsNullOrEmpty
ãã %
(
ãã% &
reason
ãã& ,
)
ãã, -
)
ãã- .
{
åå 
body
çç 
+=
çç 
$@"
çç 
$str
çè  
{
èè  !
reason
èè! '
}
èè' (
$str
èê( 
"
êê 
;
êê 
}
ëë 
body
íí 
+=
íí 
$@"
íí 
$str
íñ 
"
ññ 
;
ññ 
await
óó 
SendEmailAsync
óó  
(
óó  !
employeeEmail
óó! .
,
óó. /
subject
óó0 7
,
óó7 8
body
óó9 =
,
óó= >
employeeName
óó? K
)
óóK L
;
óóL M
}
òò 	
public
ôô 
async
ôô 
Task
ôô ,
SendTeamReassignmentEmailAsync
ôô 8
(
ôô8 9
string
ôô9 ?
employeeEmail
ôô@ M
,
ôôM N
string
ôôO U
employeeName
ôôV b
,
ôôb c
string
ôôd j
newManagerName
ôôk y
)
ôôy z
{
öö 	
var
õõ 
subject
õõ 
=
õõ 
$str
õõ -
;
õõ- .
var
úú 
body
úú 
=
úú 
$@"
úú 
$str
ú† 
{
†† 
employeeName
†† '
}
††' (
$str
†£( 
{
££ 
newManagerName
££ '
}
££' (
$str
£±( 
"
±± 
;
±± 
await
≤≤ 
SendEmailAsync
≤≤  
(
≤≤  !
employeeEmail
≤≤! .
,
≤≤. /
subject
≤≤0 7
,
≤≤7 8
body
≤≤9 =
,
≤≤= >
employeeName
≤≤? K
)
≤≤K L
;
≤≤L M
}
≥≥ 	
public
¥¥ 
async
¥¥ 
Task
¥¥ /
!SendManagerNotificationEmailAsync
¥¥ ;
(
¥¥; <
string
¥¥< B
managerEmail
¥¥C O
,
¥¥O P
string
¥¥Q W
managerName
¥¥X c
,
¥¥c d
string
¥¥e k
employeeName
¥¥l x
,
¥¥x y
string¥¥z Ä
action¥¥Å á
)¥¥á à
{
µµ 	
var
∂∂ 
subject
∂∂ 
=
∂∂ 
$"
∂∂ 
$str
∂∂ *
{
∂∂* +
action
∂∂+ 1
}
∂∂1 2
"
∂∂2 3
;
∂∂3 4
var
∑∑ 
actionColor
∑∑ 
=
∑∑ 
action
∑∑ $
.
∑∑$ %
ToLower
∑∑% ,
(
∑∑, -
)
∑∑- .
.
∑∑. /
Contains
∑∑/ 7
(
∑∑7 8
$str
∑∑8 B
)
∑∑B C
?
∑∑D E
$str
∑∑F O
:
∑∑P Q
action
∑∑R X
.
∑∑X Y
ToLower
∑∑Y `
(
∑∑` a
)
∑∑a b
.
∑∑b c
Contains
∑∑c k
(
∑∑k l
$str
∑∑l u
)
∑∑u v
?
∑∑w x
$str∑∑y Ç
:∑∑É Ñ
$str∑∑Ö é
;∑∑é è
var
∏∏ 
body
∏∏ 
=
∏∏ 
$@"
∏∏ 
$str
∏º R
{
ººR S
actionColor
ººS ^
}
ºº^ _
$str
ºΩ_ 
{
ΩΩ 
managerName
ΩΩ *
}
ΩΩ* +
$str
Ωæ+ 
{
ææ 
employeeName
ææ (
}
ææ( )
$str
ææ) .
{
ææ. /
action
ææ/ 5
.
ææ5 6
ToLower
ææ6 =
(
ææ= >
)
ææ> ?
}
ææ? @
$str
æ√@ 
"
√√ 
;
√√ 
await
ƒƒ 
SendEmailAsync
ƒƒ  
(
ƒƒ  !
managerEmail
ƒƒ! -
,
ƒƒ- .
subject
ƒƒ/ 6
,
ƒƒ6 7
body
ƒƒ8 <
,
ƒƒ< =
managerName
ƒƒ> I
)
ƒƒI J
;
ƒƒJ K
}
≈≈ 	
}
∆∆ 
}«« ˘:
RD:\Training\Micro Project\MicroProject\OKRManagementSystem\Services\AuthService.cs
	namespace		 	
OKRManagementSystem		
 
.		 
Services		 &
{

 
public 

class 
AuthService 
: 
IAuthService +
{ 
private 
readonly 
IUserRepository (
_userRepository) 8
;8 9
private 
readonly 
IConfiguration '
_configuration( 6
;6 7
public 
AuthService 
( 
IUserRepository *
userRepository+ 9
,9 :
IConfiguration; I
configurationJ W
)W X
{ 	
_userRepository 
= 
userRepository ,
;, -
_configuration 
= 
configuration *
;* +
} 	
public 
async 
Task 
< 
LoginResponseDTO *
?* +
>+ ,

LoginAsync- 7
(7 8
LoginDTO8 @
loginDtoA I
)I J
{ 	
var 
user 
= 
await 
_userRepository ,
., -
GetUserByEmailAsync- @
(@ A
loginDtoA I
.I J
EmailJ O
)O P
;P Q
if 
( 
user 
== 
null 
|| 
!  !
BCrypt! '
.' (
Net( +
.+ ,
BCrypt, 2
.2 3
Verify3 9
(9 :
loginDto: B
.B C
PasswordC K
,K L
userM Q
.Q R
PasswordHashR ^
)^ _
)_ `
{ 
return 
null 
; 
} 
var 
userDto 
= 
new 
UserDTO %
{ 
UserId   
=   
user   
.   
UserId   $
,  $ %
FullName!! 
=!! 
user!! 
.!!  
FullName!!  (
,!!( )
Email"" 
="" 
user"" 
."" 
Email"" "
,""" #
Role## 
=## 
user## 
.## 
Role##  
.##  !
ToString##! )
(##) *
)##* +
,##+ ,
IsActive$$ 
=$$ 
user$$ 
.$$  
IsActive$$  (
,$$( )
	CreatedAt%% 
=%% 
user%%  
.%%  !
	CreatedAt%%! *
}&& 
;&& 
var(( 
token(( 
=(( 
await(( !
GenerateJwtTokenAsync(( 3
(((3 4
userDto((4 ;
)((; <
;((< =
return)) 
new)) 
LoginResponseDTO)) '
{** 
Token++ 
=++ 
token++ 
,++ 
User,, 
=,, 
userDto,, 
}-- 
;-- 
}.. 	
public00 
async00 
Task00 
<00 
UserDTO00 !
?00! "
>00" #
RegisterAsync00$ 1
(001 2
CreateUserDTO002 ?
createUserDto00@ M
)00M N
{11 	
var22 
existingUser22 
=22 
await22 $
_userRepository22% 4
.224 5
GetUserByEmailAsync225 H
(22H I
createUserDto22I V
.22V W
Email22W \
)22\ ]
;22] ^
if33 
(33 
existingUser33 
!=33 
null33  $
)33$ %
{44 
return55 
null55 
;55 
}66 
var88 
hashedPassword88 
=88  
BCrypt88! '
.88' (
Net88( +
.88+ ,
BCrypt88, 2
.882 3
HashPassword883 ?
(88? @
createUserDto88@ M
.88M N
Password88N V
)88V W
;88W X
if:: 
(:: 
!:: 
Enum:: 
.:: 
TryParse:: 
<:: 
Role:: #
>::# $
(::$ %
createUserDto::% 2
.::2 3
Role::3 7
,::7 8
out::9 <
var::= @
role::A E
)::E F
)::F G
{;; 
throw<< 
new<< 
ArgumentException<< +
(<<+ ,
$str<<, D
)<<D E
;<<E F
}== 
var?? 
user?? 
=?? 
new?? 
User?? 
{@@ 
FullNameAA 
=AA 
createUserDtoAA (
.AA( )
FullNameAA) 1
,AA1 2
EmailBB 
=BB 
createUserDtoBB %
.BB% &
EmailBB& +
.BB+ ,
ToLowerBB, 3
(BB3 4
)BB4 5
,BB5 6
PasswordHashCC 
=CC 
hashedPasswordCC -
,CC- .
RoleDD 
=DD 
roleDD 
,DD 
IsActiveEE 
=EE 
trueEE 
}FF 
;FF 
varHH 
createdUserHH 
=HH 
awaitHH #
_userRepositoryHH$ 3
.HH3 4
CreateUserAsyncHH4 C
(HHC D
userHHD H
)HHH I
;HHI J
returnJJ 
newJJ 
UserDTOJJ 
{KK 
UserIdLL 
=LL 
createdUserLL $
.LL$ %
UserIdLL% +
,LL+ ,
FullNameMM 
=MM 
createdUserMM &
.MM& '
FullNameMM' /
,MM/ 0
EmailNN 
=NN 
createdUserNN #
.NN# $
EmailNN$ )
,NN) *
RoleOO 
=OO 
createdUserOO "
.OO" #
RoleOO# '
.OO' (
ToStringOO( 0
(OO0 1
)OO1 2
,OO2 3
IsActivePP 
=PP 
createdUserPP &
.PP& '
IsActivePP' /
,PP/ 0
	CreatedAtQQ 
=QQ 
createdUserQQ '
.QQ' (
	CreatedAtQQ( 1
}RR 
;RR 
}SS 	
publicUU 
asyncUU 
TaskUU 
<UU 
stringUU  
>UU  !!
GenerateJwtTokenAsyncUU" 7
(UU7 8
UserDTOUU8 ?
userUU@ D
)UUD E
{VV 	
returnXX 
awaitXX 
TaskXX 
.XX 

FromResultXX (
(XX( )
	JwtHelperXX) 2
.XX2 3
GenerateTokenXX3 @
(XX@ A
userXXA E
,XXE F
_configurationXXG U
)XXU V
)XXV W
;XXW X
}YY 	
public[[ 
async[[ 
Task[[ 
<[[ 
bool[[ 
>[[ 
ValidateTokenAsync[[  2
([[2 3
string[[3 9
token[[: ?
)[[? @
{\\ 	
var]] 
	principal]] 
=]] 
	JwtHelper]] %
.]]% &
ValidateToken]]& 3
(]]3 4
token]]4 9
,]]9 :
_configuration]]; I
)]]I J
;]]J K
return^^ 
await^^ 
Task^^ 
.^^ 

FromResult^^ (
(^^( )
	principal^^) 2
!=^^3 5
null^^6 :
)^^: ;
;^^; <
}__ 	
}`` 
}aa âÏ
SD:\Training\Micro Project\MicroProject\OKRManagementSystem\Services\AdminService.cs
	namespace		 	
OKRManagementSystem		
 
.		 
Services		 &
{

 
public 

class 
AdminService 
: 
IAdminService  -
{ 
private 
readonly 
IUserRepository (
_userRepository) 8
;8 9
private 
readonly  
IObjectiveRepository - 
_objectiveRepository. B
;B C
private 
readonly  
IKeyResultRepository - 
_keyResultRepository. B
;B C
private 
readonly %
IProgressUpdateRepository 2%
_progressUpdateRepository3 L
;L M
private 
readonly  
INotificationService - 
_notificationService. B
;B C
private 
readonly $
IAdminProgressRepository 1$
_adminProgressRepository2 J
;J K
private 
readonly 
IEmailService &
_emailService' 4
;4 5
private 
readonly  
ApplicationDbContext -
_context. 6
;6 7
public 
AdminService 
( 
IUserRepository 
userRepository *
,* + 
IObjectiveRepository  
objectiveRepository! 4
,4 5 
IKeyResultRepository  
keyResultRepository! 4
,4 5%
IProgressUpdateRepository %$
progressUpdateRepository& >
,> ? 
INotificationService  
notificationService! 4
,4 5$
IAdminProgressRepository $#
adminProgressRepository% <
,< =
IEmailService 
emailService &
,& ' 
ApplicationDbContext  
context! (
)( )
{ 	
_userRepository   
=   
userRepository   ,
;  , - 
_objectiveRepository!!  
=!!! "
objectiveRepository!!# 6
;!!6 7 
_keyResultRepository""  
=""! "
keyResultRepository""# 6
;""6 7%
_progressUpdateRepository## %
=##& '$
progressUpdateRepository##( @
;##@ A 
_notificationService$$  
=$$! "
notificationService$$# 6
;$$6 7$
_adminProgressRepository%% $
=%%% &#
adminProgressRepository%%' >
;%%> ?
_emailService&& 
=&& 
emailService&& (
;&&( )
_context'' 
='' 
context'' 
;'' 
}(( 	
public++ 
async++ 
Task++ 
<++ 
IEnumerable++ %
<++% &
UserDTO++& -
>++- .
>++. /
GetAllUsersAsync++0 @
(++@ A
)++A B
{,, 	
var-- 
users-- 
=-- 
await-- 
_userRepository-- -
.--- .
GetAllUsersAsync--. >
(--> ?
)--? @
;--@ A
return.. 
users.. 
... 
Select.. 
(..  
MapToUserDTO..  ,
).., -
;..- .
}// 	
public11 
async11 
Task11 
<11 
UserDTO11 !
?11! "
>11" #
GetUserByIdAsync11$ 4
(114 5
int115 8
id119 ;
)11; <
{22 	
if33 
(33 
id33 
<=33 
$num33 
)33 
throw44 
new44 
ArgumentException44 +
(44+ ,
$str44, P
)44P Q
;44Q R
var66 
user66 
=66 
await66 
_userRepository66 ,
.66, -
GetUserByIdAsync66- =
(66= >
id66> @
,66@ A
includeInactive66B Q
:66Q R
true66S W
)66W X
;66X Y
if77 
(77 
user77 
==77 
null77 
)77 
return77 $
null77% )
;77) *
return99 
MapToUserDTO99 
(99  
user99  $
)99$ %
;99% &
}:: 	
public<< 
async<< 
Task<< 
<<< 
UserDTO<< !
><<! "
CreateUserAsync<<# 2
(<<2 3
CreateUserDTO<<3 @
createUserDto<<A N
)<<N O
{== 	
if>> 
(>> 
string>> 
.>> 
IsNullOrWhiteSpace>> )
(>>) *
createUserDto>>* 7
.>>7 8
FullName>>8 @
)>>@ A
)>>A B
throw?? 
new?? 
ArgumentException?? +
(??+ ,
$str??, D
)??D E
;??E F
if@@ 
(@@ 
string@@ 
.@@ 
IsNullOrWhiteSpace@@ )
(@@) *
createUserDto@@* 7
.@@7 8
Email@@8 =
)@@= >
)@@> ?
throwAA 
newAA 
ArgumentExceptionAA +
(AA+ ,
$strAA, @
)AA@ A
;AAA B
ifBB 
(BB 
stringBB 
.BB 
IsNullOrWhiteSpaceBB )
(BB) *
createUserDtoBB* 7
.BB7 8
PasswordBB8 @
)BB@ A
)BBA B
throwCC 
newCC 
ArgumentExceptionCC +
(CC+ ,
$strCC, C
)CCC D
;CCD E
ifEE 
(EE 
createUserDtoEE 
.EE 
FullNameEE &
.EE& '
LengthEE' -
<EE. /
$numEE0 1
||EE2 4
createUserDtoEE5 B
.EEB C
FullNameEEC K
.EEK L
LengthEEL R
>EES T
$numEEU X
)EEX Y
throwFF 
newFF 
ArgumentExceptionFF +
(FF+ ,
$strFF, ]
)FF] ^
;FF^ _
ifGG 
(GG 
!GG 
SystemGG 
.GG 
TextGG 
.GG 
RegularExpressionsGG /
.GG/ 0
RegexGG0 5
.GG5 6
IsMatchGG6 =
(GG= >
createUserDtoGG> K
.GGK L
FullNameGGL T
,GGT U
$strGGV f
)GGf g
)GGg h
throwHH 
newHH 
ArgumentExceptionHH +
(HH+ ,
$strHH, \
)HH\ ]
;HH] ^
ifJJ 
(JJ 
!JJ 
SystemJJ 
.JJ 
TextJJ 
.JJ 
RegularExpressionsJJ /
.JJ/ 0
RegexJJ0 5
.JJ5 6
IsMatchJJ6 =
(JJ= >
createUserDtoJJ> K
.JJK L
EmailJJL Q
,JJQ R
$strJJS p
)JJp q
)JJq r
throwKK 
newKK 
ArgumentExceptionKK +
(KK+ ,
$strKK, C
)KKC D
;KKD E
ifMM 
(MM 
createUserDtoMM 
.MM 
PasswordMM &
.MM& '
LengthMM' -
<MM. /
$numMM0 1
)MM1 2
throwNN 
newNN 
ArgumentExceptionNN +
(NN+ ,
$strNN, Z
)NNZ [
;NN[ \
ifOO 
(OO 
!OO 
SystemOO 
.OO 
TextOO 
.OO 
RegularExpressionsOO /
.OO/ 0
RegexOO0 5
.OO5 6
IsMatchOO6 =
(OO= >
createUserDtoOO> K
.OOK L
PasswordOOL T
,OOT U
$strOOV ^
)OO^ _
)OO_ `
throwPP 
newPP 
ArgumentExceptionPP +
(PP+ ,
$strPP, Q
)PPQ R
;PPR S
varRR 
existingUserRR 
=RR 
awaitRR $
_userRepositoryRR% 4
.RR4 5
GetUserByEmailAsyncRR5 H
(RRH I
createUserDtoRRI V
.RRV W
EmailRRW \
)RR\ ]
;RR] ^
ifSS 
(SS 
existingUserSS 
!=SS 
nullSS  $
)SS$ %
{TT 
throwUU 
newUU 
ArgumentExceptionUU +
(UU+ ,
$strUU, Q
)UUQ R
;UUR S
}VV 
ifXX 
(XX 
!XX 
EnumXX 
.XX 
TryParseXX 
<XX 
RoleXX #
>XX# $
(XX$ %
createUserDtoXX% 2
.XX2 3
RoleXX3 7
,XX7 8
outXX9 <
varXX= @
roleXXA E
)XXE F
)XXF G
{YY 
throwZZ 
newZZ 
ArgumentExceptionZZ +
(ZZ+ ,
$strZZ, j
)ZZj k
;ZZk l
}[[ 
if]] 
(]] 
createUserDto]] 
.]] 
DepartmentId]] *
.]]* +
HasValue]]+ 3
&&]]4 6
createUserDto]]7 D
.]]D E
DepartmentId]]E Q
.]]Q R
Value]]R W
<=]]X Z
$num]][ \
)]]\ ]
throw^^ 
new^^ 
ArgumentException^^ +
(^^+ ,
$str^^, b
)^^b c
;^^c d
if__ 
(__ 
createUserDto__ 
.__ 
DesignationId__ +
.__+ ,
HasValue__, 4
&&__5 7
createUserDto__8 E
.__E F
DesignationId__F S
.__S T
Value__T Y
<=__Z \
$num__] ^
)__^ _
throw`` 
new`` 
ArgumentException`` +
(``+ ,
$str``, c
)``c d
;``d e
ifbb 
(bb 
rolebb 
==bb 
Rolebb 
.bb 
Adminbb "
)bb" #
{cc 
vardd 

adminCountdd 
=dd  
awaitdd! &
_contextdd' /
.dd/ 0
Usersdd0 5
.dd5 6

CountAsyncdd6 @
(dd@ A
uddA B
=>ddC E
uddF G
.ddG H
RoleddH L
==ddM O
RoleddP T
.ddT U
AdminddU Z
&&dd[ ]
udd^ _
.dd_ `
IsActivedd` h
)ddh i
;ddi j
ifee 
(ee 

adminCountee 
>=ee !
$numee" #
)ee# $
throwff 
newff 
ArgumentExceptionff /
(ff/ 0
$strff0 e
)ffe f
;fff g
}gg 
varii 
tempPasswordii 
=ii %
GenerateTemporaryPasswordii 8
(ii8 9
)ii9 :
;ii: ;
varjj 
hashedPasswordjj 
=jj  
BCryptjj! '
.jj' (
Netjj( +
.jj+ ,
BCryptjj, 2
.jj2 3
HashPasswordjj3 ?
(jj? @
tempPasswordjj@ L
)jjL M
;jjM N
varll 
userll 
=ll 
newll 
Userll 
{mm 
FullNamenn 
=nn 
createUserDtonn (
.nn( )
FullNamenn) 1
.nn1 2
Trimnn2 6
(nn6 7
)nn7 8
,nn8 9
Emailoo 
=oo 
createUserDtooo %
.oo% &
Emailoo& +
.oo+ ,
ToLoweroo, 3
(oo3 4
)oo4 5
.oo5 6
Trimoo6 :
(oo: ;
)oo; <
,oo< =
PasswordHashpp 
=pp 
hashedPasswordpp -
,pp- .
Roleqq 
=qq 
roleqq 
,qq 
DepartmentIdrr 
=rr 
createUserDtorr ,
.rr, -
DepartmentIdrr- 9
,rr9 :
DesignationIdss 
=ss 
createUserDtoss  -
.ss- .
DesignationIdss. ;
,ss; <
IsActivett 
=tt 
truett 
,tt  
IsTemporaryPassworduu #
=uu$ %
trueuu& *
}vv 
;vv 
varxx 
createdUserxx 
=xx 
awaitxx #
_userRepositoryxx$ 3
.xx3 4
CreateUserAsyncxx4 C
(xxC D
userxxD H
)xxH I
;xxI J
tryzz 
{{{ 
await|| 
_emailService|| #
.||# $!
SendWelcomeEmailAsync||$ 9
(||9 :
createdUser}} 
.}}  
Email}}  %
,}}% &
createdUser~~ 
.~~  
FullName~~  (
,~~( )
tempPassword  
)
ÄÄ 
;
ÄÄ 
}
ÅÅ 
catch
ÇÇ 
(
ÇÇ 
	Exception
ÇÇ 
ex
ÇÇ 
)
ÇÇ  
{
ÉÉ 
Console
ÑÑ 
.
ÑÑ 
	WriteLine
ÑÑ !
(
ÑÑ! "
$"
ÑÑ" $
$str
ÑÑ$ B
{
ÑÑB C
ex
ÑÑC E
.
ÑÑE F
Message
ÑÑF M
}
ÑÑM N
"
ÑÑN O
)
ÑÑO P
;
ÑÑP Q
}
ÖÖ 
return
áá 
MapToUserDTO
áá 
(
áá  
createdUser
áá  +
)
áá+ ,
;
áá, -
}
àà 	
public
ää 
async
ää 
Task
ää 
<
ää 
UserDTO
ää !
?
ää! "
>
ää" #
UpdateUserAsync
ää$ 3
(
ää3 4
int
ää4 7
id
ää8 :
,
ää: ;
UpdateUserDTO
ää< I
updateUserDto
ääJ W
)
ääW X
{
ãã 	
if
åå 
(
åå 
id
åå 
<=
åå 
$num
åå 
)
åå 
throw
çç 
new
çç 
ArgumentException
çç +
(
çç+ ,
$str
çç, P
)
ççP Q
;
ççQ R
if
èè 
(
èè 
string
èè 
.
èè  
IsNullOrWhiteSpace
èè )
(
èè) *
updateUserDto
èè* 7
.
èè7 8
FullName
èè8 @
)
èè@ A
)
èèA B
throw
êê 
new
êê 
ArgumentException
êê +
(
êê+ ,
$str
êê, D
)
êêD E
;
êêE F
if
ëë 
(
ëë 
string
ëë 
.
ëë  
IsNullOrWhiteSpace
ëë )
(
ëë) *
updateUserDto
ëë* 7
.
ëë7 8
Email
ëë8 =
)
ëë= >
)
ëë> ?
throw
íí 
new
íí 
ArgumentException
íí +
(
íí+ ,
$str
íí, @
)
íí@ A
;
ííA B
if
îî 
(
îî 
updateUserDto
îî 
.
îî 
FullName
îî &
.
îî& '
Length
îî' -
<
îî. /
$num
îî0 1
||
îî2 4
updateUserDto
îî5 B
.
îîB C
FullName
îîC K
.
îîK L
Length
îîL R
>
îîS T
$num
îîU X
)
îîX Y
throw
ïï 
new
ïï 
ArgumentException
ïï +
(
ïï+ ,
$str
ïï, ]
)
ïï] ^
;
ïï^ _
if
óó 
(
óó 
!
óó 
System
óó 
.
óó 
Text
óó 
.
óó  
RegularExpressions
óó /
.
óó/ 0
Regex
óó0 5
.
óó5 6
IsMatch
óó6 =
(
óó= >
updateUserDto
óó> K
.
óóK L
Email
óóL Q
,
óóQ R
$str
óóS p
)
óóp q
)
óóq r
throw
òò 
new
òò 
ArgumentException
òò +
(
òò+ ,
$str
òò, C
)
òòC D
;
òòD E
var
öö 
user
öö 
=
öö 
await
öö 
_userRepository
öö ,
.
öö, -
GetUserByIdAsync
öö- =
(
öö= >
id
öö> @
,
öö@ A
includeInactive
ööB Q
:
ööQ R
true
ööS W
)
ööW X
;
ööX Y
if
õõ 
(
õõ 
user
õõ 
==
õõ 
null
õõ 
)
õõ 
return
õõ $
null
õõ% )
;
õõ) *
var
ùù #
existingUserWithEmail
ùù %
=
ùù& '
await
ùù( -
_userRepository
ùù. =
.
ùù= >!
GetUserByEmailAsync
ùù> Q
(
ùùQ R
updateUserDto
ùùR _
.
ùù_ `
Email
ùù` e
)
ùùe f
;
ùùf g
if
ûû 
(
ûû #
existingUserWithEmail
ûû %
!=
ûû& (
null
ûû) -
&&
ûû. 0#
existingUserWithEmail
ûû1 F
.
ûûF G
UserId
ûûG M
!=
ûûN P
id
ûûQ S
)
ûûS T
throw
üü 
new
üü 
ArgumentException
üü +
(
üü+ ,
$str
üü, Z
)
üüZ [
;
üü[ \
if
°° 
(
°° 
!
°° 
Enum
°° 
.
°° 
TryParse
°° 
<
°° 
Role
°° #
>
°°# $
(
°°$ %
updateUserDto
°°% 2
.
°°2 3
Role
°°3 7
,
°°7 8
true
°°9 =
,
°°= >
out
°°? B
var
°°C F
role
°°G K
)
°°K L
)
°°L M
{
¢¢ 
throw
££ 
new
££ 
ArgumentException
££ +
(
££+ ,
$str
££, j
)
££j k
;
££k l
}
§§ 
user
¶¶ 
.
¶¶ 
FullName
¶¶ 
=
¶¶ 
updateUserDto
¶¶ )
.
¶¶) *
FullName
¶¶* 2
.
¶¶2 3
Trim
¶¶3 7
(
¶¶7 8
)
¶¶8 9
;
¶¶9 :
user
ßß 
.
ßß 
Email
ßß 
=
ßß 
updateUserDto
ßß &
.
ßß& '
Email
ßß' ,
.
ßß, -
ToLower
ßß- 4
(
ßß4 5
)
ßß5 6
.
ßß6 7
Trim
ßß7 ;
(
ßß; <
)
ßß< =
;
ßß= >
user
®® 
.
®® 
Role
®® 
=
®® 
role
®® 
;
®® 
user
©© 
.
©© 
IsActive
©© 
=
©© 
updateUserDto
©© )
.
©©) *
IsActive
©©* 2
;
©©2 3
var
´´ 
updatedUser
´´ 
=
´´ 
await
´´ #
_userRepository
´´$ 3
.
´´3 4
UpdateUserAsync
´´4 C
(
´´C D
user
´´D H
)
´´H I
;
´´I J
return
¨¨ 
MapToUserDTO
¨¨ 
(
¨¨  
updatedUser
¨¨  +
)
¨¨+ ,
;
¨¨, -
}
≠≠ 	
public
ØØ 
async
ØØ 
Task
ØØ 
<
ØØ 
bool
ØØ 
>
ØØ 
DeleteUserAsync
ØØ  /
(
ØØ/ 0
int
ØØ0 3
id
ØØ4 6
)
ØØ6 7
{
∞∞ 	
if
±± 
(
±± 
id
±± 
<=
±± 
$num
±± 
)
±± 
throw
≤≤ 
new
≤≤ 
ArgumentException
≤≤ +
(
≤≤+ ,
$str
≤≤, P
)
≤≤P Q
;
≤≤Q R
var
¥¥ 
user
¥¥ 
=
¥¥ 
await
¥¥ 
_userRepository
¥¥ ,
.
¥¥, -
GetUserByIdAsync
¥¥- =
(
¥¥= >
id
¥¥> @
,
¥¥@ A
includeInactive
¥¥B Q
:
¥¥Q R
true
¥¥S W
)
¥¥W X
;
¥¥X Y
if
µµ 
(
µµ 
user
µµ 
==
µµ 
null
µµ 
)
µµ 
throw
∂∂ 
new
∂∂ 
ArgumentException
∂∂ +
(
∂∂+ ,
$str
∂∂, =
)
∂∂= >
;
∂∂> ?
if
∏∏ 
(
∏∏ 
user
∏∏ 
.
∏∏ 
Role
∏∏ 
==
∏∏ 
Role
∏∏ !
.
∏∏! "
Admin
∏∏" '
)
∏∏' (
{
ππ 
var
∫∫ 

adminCount
∫∫ 
=
∫∫  
await
∫∫! &
_context
∫∫' /
.
∫∫/ 0
Users
∫∫0 5
.
∫∫5 6

CountAsync
∫∫6 @
(
∫∫@ A
u
∫∫A B
=>
∫∫C E
u
∫∫F G
.
∫∫G H
Role
∫∫H L
==
∫∫M O
Role
∫∫P T
.
∫∫T U
Admin
∫∫U Z
&&
∫∫[ ]
u
∫∫^ _
.
∫∫_ `
IsActive
∫∫` h
)
∫∫h i
;
∫∫i j
if
ªª 
(
ªª 

adminCount
ªª 
<=
ªª !
$num
ªª" #
)
ªª# $
throw
ºº 
new
ºº 
ArgumentException
ºº /
(
ºº/ 0
$str
ºº0 T
)
ººT U
;
ººU V
}
ΩΩ 
var
øø !
hasActiveObjectives
øø #
=
øø$ %
await
øø& +
_context
øø, 4
.
øø4 5

Objectives
øø5 ?
.
øø? @
AnyAsync
øø@ H
(
øøH I
o
øøI J
=>
øøK M
(
¿¿ 
o
¿¿ 
.
¿¿ 
CreatedById
¿¿ 
==
¿¿ !
id
¿¿" $
||
¿¿% '
o
¿¿( )
.
¿¿) *
AssignedToId
¿¿* 6
==
¿¿7 9
id
¿¿: <
)
¿¿< =
&&
¿¿> @
o
¡¡ 
.
¡¡ 
Status
¡¡ 
==
¡¡ 
ObjectiveStatus
¡¡ +
.
¡¡+ ,
Active
¡¡, 2
)
¡¡2 3
;
¡¡3 4
if
√√ 
(
√√ !
hasActiveObjectives
√√ #
)
√√# $
throw
ƒƒ 
new
ƒƒ 
ArgumentException
ƒƒ +
(
ƒƒ+ ,
$strƒƒ, Ä
)ƒƒÄ Å
;ƒƒÅ Ç
return
∆∆ 
await
∆∆ 
_userRepository
∆∆ (
.
∆∆( )
DeleteUserAsync
∆∆) 8
(
∆∆8 9
id
∆∆9 ;
)
∆∆; <
;
∆∆< =
}
«« 	
public
…… 
async
…… 
Task
…… 
<
…… 
IEnumerable
…… %
<
……% &
ObjectiveDTO
……& 2
>
……2 3
>
……3 4#
GetAllObjectivesAsync
……5 J
(
……J K
)
……K L
{
   	
var
ÀÀ 

objectives
ÀÀ 
=
ÀÀ 
await
ÀÀ ""
_objectiveRepository
ÀÀ# 7
.
ÀÀ7 8#
GetAllObjectivesAsync
ÀÀ8 M
(
ÀÀM N
)
ÀÀN O
;
ÀÀO P
return
ÃÃ 

objectives
ÃÃ 
.
ÃÃ 
Select
ÃÃ $
(
ÃÃ$ %
MapToObjectiveDTO
ÃÃ% 6
)
ÃÃ6 7
;
ÃÃ7 8
}
ÕÕ 	
public
œœ 
async
œœ 
Task
œœ 
<
œœ 
ObjectiveDTO
œœ &
>
œœ& '"
CreateObjectiveAsync
œœ( <
(
œœ< = 
CreateObjectiveDTO
œœ= O 
createObjectiveDto
œœP b
,
œœb c
int
œœd g
createdById
œœh s
)
œœs t
{
–– 	
if
—— 
(
—— 
string
—— 
.
——  
IsNullOrWhiteSpace
—— )
(
——) * 
createObjectiveDto
——* <
.
——< =
Title
——= B
)
——B C
)
——C D
throw
““ 
new
““ 
ArgumentException
““ +
(
““+ ,
$str
““, J
)
““J K
;
““K L
if
”” 
(
”” 
string
”” 
.
””  
IsNullOrWhiteSpace
”” )
(
””) * 
createObjectiveDto
””* <
.
””< =
Description
””= H
)
””H I
)
””I J
throw
‘‘ 
new
‘‘ 
ArgumentException
‘‘ +
(
‘‘+ ,
$str
‘‘, P
)
‘‘P Q
;
‘‘Q R
if
÷÷ 
(
÷÷  
createObjectiveDto
÷÷ "
.
÷÷" #
Title
÷÷# (
.
÷÷( )
Length
÷÷) /
<
÷÷0 1
$num
÷÷2 3
||
÷÷4 6 
createObjectiveDto
÷÷7 I
.
÷÷I J
Title
÷÷J O
.
÷÷O P
Length
÷÷P V
>
÷÷W X
$num
÷÷Y \
)
÷÷\ ]
throw
◊◊ 
new
◊◊ 
ArgumentException
◊◊ +
(
◊◊+ ,
$str
◊◊, c
)
◊◊c d
;
◊◊d e
if
ÿÿ 
(
ÿÿ  
createObjectiveDto
ÿÿ "
.
ÿÿ" #
Description
ÿÿ# .
.
ÿÿ. /
Length
ÿÿ/ 5
<
ÿÿ6 7
$num
ÿÿ8 :
||
ÿÿ; = 
createObjectiveDto
ÿÿ> P
.
ÿÿP Q
Description
ÿÿQ \
.
ÿÿ\ ]
Length
ÿÿ] c
>
ÿÿd e
$num
ÿÿf j
)
ÿÿj k
throw
ŸŸ 
new
ŸŸ 
ArgumentException
ŸŸ +
(
ŸŸ+ ,
$str
ŸŸ, k
)
ŸŸk l
;
ŸŸl m
if
€€ 
(
€€  
createObjectiveDto
€€ "
.
€€" #
EndDate
€€# *
<=
€€+ - 
createObjectiveDto
€€. @
.
€€@ A
	StartDate
€€A J
)
€€J K
throw
‹‹ 
new
‹‹ 
ArgumentException
‹‹ +
(
‹‹+ ,
$str
‹‹, P
)
‹‹P Q
;
‹‹Q R
if
›› 
(
››  
createObjectiveDto
›› "
.
››" #
	StartDate
››# ,
<
››- .
DateTime
››/ 7
.
››7 8
UtcNow
››8 >
.
››> ?
Date
››? C
)
››C D
throw
ﬁﬁ 
new
ﬁﬁ 
ArgumentException
ﬁﬁ +
(
ﬁﬁ+ ,
$str
ﬁﬁ, O
)
ﬁﬁO P
;
ﬁﬁP Q
var
‡‡ 
duration
‡‡ 
=
‡‡  
createObjectiveDto
‡‡ -
.
‡‡- .
EndDate
‡‡. 5
-
‡‡6 7 
createObjectiveDto
‡‡8 J
.
‡‡J K
	StartDate
‡‡K T
;
‡‡T U
if
·· 
(
·· 
duration
·· 
.
·· 
	TotalDays
·· "
<
··# $
$num
··% &
)
··& '
throw
‚‚ 
new
‚‚ 
ArgumentException
‚‚ +
(
‚‚+ ,
$str
‚‚, Y
)
‚‚Y Z
;
‚‚Z [
if
„„ 
(
„„ 
duration
„„ 
.
„„ 
	TotalDays
„„ "
>
„„# $
$num
„„% (
)
„„( )
throw
‰‰ 
new
‰‰ 
ArgumentException
‰‰ +
(
‰‰+ ,
$str
‰‰, X
)
‰‰X Y
;
‰‰Y Z
if
ÊÊ 
(
ÊÊ  
createObjectiveDto
ÊÊ "
.
ÊÊ" #
AssignedToId
ÊÊ# /
<=
ÊÊ0 2
$num
ÊÊ3 4
)
ÊÊ4 5
throw
ÁÁ 
new
ÁÁ 
ArgumentException
ÁÁ +
(
ÁÁ+ ,
$str
ÁÁ, S
)
ÁÁS T
;
ÁÁT U
var
ÈÈ 
manager
ÈÈ 
=
ÈÈ 
await
ÈÈ 
_userRepository
ÈÈ  /
.
ÈÈ/ 0
GetUserByIdAsync
ÈÈ0 @
(
ÈÈ@ A 
createObjectiveDto
ÈÈA S
.
ÈÈS T
AssignedToId
ÈÈT `
,
ÈÈ` a
includeInactive
ÈÈb q
:
ÈÈq r
true
ÈÈs w
)
ÈÈw x
;
ÈÈx y
if
ÍÍ 
(
ÍÍ 
manager
ÍÍ 
==
ÍÍ 
null
ÍÍ 
||
ÍÍ  "
!
ÍÍ# $
manager
ÍÍ$ +
.
ÍÍ+ ,
IsActive
ÍÍ, 4
)
ÍÍ4 5
throw
ÎÎ 
new
ÎÎ 
ArgumentException
ÎÎ +
(
ÎÎ+ ,
$str
ÎÎ, U
)
ÎÎU V
;
ÎÎV W
if
ÏÏ 
(
ÏÏ 
manager
ÏÏ 
.
ÏÏ 
Role
ÏÏ 
!=
ÏÏ 
Role
ÏÏ  $
.
ÏÏ$ %
Manager
ÏÏ% ,
)
ÏÏ, -
throw
ÌÌ 
new
ÌÌ 
ArgumentException
ÌÌ +
(
ÌÌ+ ,
$str
ÌÌ, h
)
ÌÌh i
;
ÌÌi j
var
ÔÔ #
conflictingObjectives
ÔÔ %
=
ÔÔ& '
await
ÔÔ( -
_context
ÔÔ. 6
.
ÔÔ6 7

Objectives
ÔÔ7 A
.
 
Where
 
(
 
o
 
=>
 
o
 
.
 
AssignedToId
 *
==
+ - 
createObjectiveDto
. @
.
@ A
AssignedToId
A M
&&
N P
o
ÒÒ 
.
ÒÒ 
Status
ÒÒ #
==
ÒÒ$ &
ObjectiveStatus
ÒÒ' 6
.
ÒÒ6 7
Active
ÒÒ7 =
&&
ÒÒ> @
(
ÚÚ 
(
ÚÚ  
createObjectiveDto
ÚÚ /
.
ÚÚ/ 0
	StartDate
ÚÚ0 9
>=
ÚÚ: <
o
ÚÚ= >
.
ÚÚ> ?
	StartDate
ÚÚ? H
&&
ÚÚI K 
createObjectiveDto
ÚÚL ^
.
ÚÚ^ _
	StartDate
ÚÚ_ h
<=
ÚÚi k
o
ÚÚl m
.
ÚÚm n
EndDate
ÚÚn u
)
ÚÚu v
||
ÚÚw y
(
ÛÛ  
createObjectiveDto
ÛÛ /
.
ÛÛ/ 0
EndDate
ÛÛ0 7
>=
ÛÛ8 :
o
ÛÛ; <
.
ÛÛ< =
	StartDate
ÛÛ= F
&&
ÛÛG I 
createObjectiveDto
ÛÛJ \
.
ÛÛ\ ]
EndDate
ÛÛ] d
<=
ÛÛe g
o
ÛÛh i
.
ÛÛi j
EndDate
ÛÛj q
)
ÛÛq r
||
ÛÛs u
(
ÙÙ  
createObjectiveDto
ÙÙ /
.
ÙÙ/ 0
	StartDate
ÙÙ0 9
<=
ÙÙ: <
o
ÙÙ= >
.
ÙÙ> ?
	StartDate
ÙÙ? H
&&
ÙÙI K 
createObjectiveDto
ÙÙL ^
.
ÙÙ^ _
EndDate
ÙÙ_ f
>=
ÙÙg i
o
ÙÙj k
.
ÙÙk l
EndDate
ÙÙl s
)
ÙÙs t
)
ÙÙt u
)
ÙÙu v
.
ıı 

CountAsync
ıı 
(
ıı 
)
ıı 
;
ıı 
if
˜˜ 
(
˜˜ #
conflictingObjectives
˜˜ %
>
˜˜& '
$num
˜˜( )
)
˜˜) *
throw
¯¯ 
new
¯¯ 
ArgumentException
¯¯ +
(
¯¯+ ,
$"
¯¯, .
$str
¯¯. B
{
¯¯B C#
conflictingObjectives
¯¯C X
}
¯¯X Y
$str¯¯Y ä
"¯¯ä ã
)¯¯ã å
;¯¯å ç
if
˙˙ 
(
˙˙ 
!
˙˙ 
Enum
˙˙ 
.
˙˙ 
TryParse
˙˙ 
<
˙˙ !
OKRManagementSystem
˙˙ 2
.
˙˙2 3
Models
˙˙3 9
.
˙˙9 :
Priority
˙˙: B
>
˙˙B C
(
˙˙C D 
createObjectiveDto
˙˙D V
.
˙˙V W
Priority
˙˙W _
,
˙˙_ `
true
˙˙a e
,
˙˙e f
out
˙˙g j
var
˙˙k n
priority
˙˙o w
)
˙˙w x
)
˙˙x y
{
˚˚ 
priority
¸¸ 
=
¸¸ 
Priority
¸¸ #
.
¸¸# $
Medium
¸¸$ *
;
¸¸* +
}
˝˝ 
var
ˇˇ 
	objective
ˇˇ 
=
ˇˇ 
new
ˇˇ 
	Objective
ˇˇ  )
{
ÄÄ 
Title
ÅÅ 
=
ÅÅ  
createObjectiveDto
ÅÅ *
.
ÅÅ* +
Title
ÅÅ+ 0
.
ÅÅ0 1
Trim
ÅÅ1 5
(
ÅÅ5 6
)
ÅÅ6 7
,
ÅÅ7 8
Description
ÇÇ 
=
ÇÇ  
createObjectiveDto
ÇÇ 0
.
ÇÇ0 1
Description
ÇÇ1 <
.
ÇÇ< =
Trim
ÇÇ= A
(
ÇÇA B
)
ÇÇB C
,
ÇÇC D
Priority
ÉÉ 
=
ÉÉ 
priority
ÉÉ #
,
ÉÉ# $
	StartDate
ÑÑ 
=
ÑÑ  
createObjectiveDto
ÑÑ .
.
ÑÑ. /
	StartDate
ÑÑ/ 8
,
ÑÑ8 9
EndDate
ÖÖ 
=
ÖÖ  
createObjectiveDto
ÖÖ ,
.
ÖÖ, -
EndDate
ÖÖ- 4
,
ÖÖ4 5
CreatedById
ÜÜ 
=
ÜÜ 
createdById
ÜÜ )
,
ÜÜ) *
AssignedToId
áá 
=
áá  
createObjectiveDto
áá 1
.
áá1 2
AssignedToId
áá2 >
,
áá> ?
Status
àà 
=
àà 
ObjectiveStatus
àà (
.
àà( )
Planned
àà) 0
}
ââ 
;
ââ 
var
ãã 
created
ãã 
=
ãã 
await
ãã "
_objectiveRepository
ãã  4
.
ãã4 5"
CreateObjectiveAsync
ãã5 I
(
ããI J
	objective
ããJ S
)
ããS T
;
ããT U
var
åå 
loaded
åå 
=
åå 
await
åå "
_objectiveRepository
åå 3
.
åå3 4#
GetObjectiveByIdAsync
åå4 I
(
ååI J
created
ååJ Q
.
ååQ R
ObjectiveId
ååR ]
)
åå] ^
;
åå^ _
var
éé 
adminProgress
éé 
=
éé 
new
éé  #
AdminProgress
éé$ 1
{
èè 
AdminId
êê 
=
êê 
createdById
êê %
,
êê% &
ObjectiveId
ëë 
=
ëë 
loaded
ëë $
.
ëë$ %
ObjectiveId
ëë% 0
,
ëë0 1
Status
íí 
=
íí !
AdminProgressStatus
íí ,
.
íí, -
Pending
íí- 4
}
ìì 
;
ìì 
await
îî &
_adminProgressRepository
îî *
.
îî* +&
CreateAdminProgressAsync
îî+ C
(
îîC D
adminProgress
îîD Q
)
îîQ R
;
îîR S
try
ññ 
{
óó 
if
òò 
(
òò 
manager
òò 
!=
òò 
null
òò #
)
òò# $
{
ôô 
await
öö 
_emailService
öö '
.
öö' (/
!SendObjectiveAssignmentEmailAsync
öö( I
(
ööI J
manager
õõ 
.
õõ  
Email
õõ  %
,
õõ% &
manager
úú 
.
úú  
FullName
úú  (
,
úú( )
loaded
ùù 
.
ùù 
Title
ùù $
)
ûû 
;
ûû 
}
üü 
}
†† 
catch
°° 
(
°° 
	Exception
°° 
ex
°° 
)
°°  
{
¢¢ 
Console
££ 
.
££ 
	WriteLine
££ !
(
££! "
$"
££" $
$str
££$ E
{
££E F
ex
££F H
.
££H I
Message
££I P
}
££P Q
"
££Q R
)
££R S
;
££S T
}
§§ 
return
¶¶ 
MapToObjectiveDTO
¶¶ $
(
¶¶$ %
loaded
¶¶% +
)
¶¶+ ,
;
¶¶, -
}
ßß 	
public
©© 
async
©© 
Task
©© 
<
©© 
ObjectiveDTO
©© &
?
©©& '
>
©©' ("
UpdateObjectiveAsync
©©) =
(
©©= >
int
©©> A
id
©©B D
,
©©D E 
UpdateObjectiveDTO
©©F X 
updateObjectiveDto
©©Y k
)
©©k l
{
™™ 	
if
´´ 
(
´´ 
id
´´ 
<=
´´ 
$num
´´ 
)
´´ 
throw
¨¨ 
new
¨¨ 
ArgumentException
¨¨ +
(
¨¨+ ,
$str
¨¨, U
)
¨¨U V
;
¨¨V W
if
ÆÆ 
(
ÆÆ 
string
ÆÆ 
.
ÆÆ  
IsNullOrWhiteSpace
ÆÆ )
(
ÆÆ) * 
updateObjectiveDto
ÆÆ* <
.
ÆÆ< =
Title
ÆÆ= B
)
ÆÆB C
)
ÆÆC D
throw
ØØ 
new
ØØ 
ArgumentException
ØØ +
(
ØØ+ ,
$str
ØØ, J
)
ØØJ K
;
ØØK L
if
∞∞ 
(
∞∞ 
string
∞∞ 
.
∞∞  
IsNullOrWhiteSpace
∞∞ )
(
∞∞) * 
updateObjectiveDto
∞∞* <
.
∞∞< =
Description
∞∞= H
)
∞∞H I
)
∞∞I J
throw
±± 
new
±± 
ArgumentException
±± +
(
±±+ ,
$str
±±, P
)
±±P Q
;
±±Q R
if
≥≥ 
(
≥≥  
updateObjectiveDto
≥≥ "
.
≥≥" #
Title
≥≥# (
.
≥≥( )
Length
≥≥) /
<
≥≥0 1
$num
≥≥2 3
||
≥≥4 6 
updateObjectiveDto
≥≥7 I
.
≥≥I J
Title
≥≥J O
.
≥≥O P
Length
≥≥P V
>
≥≥W X
$num
≥≥Y \
)
≥≥\ ]
throw
¥¥ 
new
¥¥ 
ArgumentException
¥¥ +
(
¥¥+ ,
$str
¥¥, c
)
¥¥c d
;
¥¥d e
if
µµ 
(
µµ  
updateObjectiveDto
µµ "
.
µµ" #
Description
µµ# .
.
µµ. /
Length
µµ/ 5
<
µµ6 7
$num
µµ8 :
||
µµ; = 
updateObjectiveDto
µµ> P
.
µµP Q
Description
µµQ \
.
µµ\ ]
Length
µµ] c
>
µµd e
$num
µµf j
)
µµj k
throw
∂∂ 
new
∂∂ 
ArgumentException
∂∂ +
(
∂∂+ ,
$str
∂∂, k
)
∂∂k l
;
∂∂l m
if
∏∏ 
(
∏∏  
updateObjectiveDto
∏∏ "
.
∏∏" #
EndDate
∏∏# *
<=
∏∏+ - 
updateObjectiveDto
∏∏. @
.
∏∏@ A
	StartDate
∏∏A J
)
∏∏J K
throw
ππ 
new
ππ 
ArgumentException
ππ +
(
ππ+ ,
$str
ππ, P
)
ππP Q
;
ππQ R
var
ªª 
	objective
ªª 
=
ªª 
await
ªª !"
_objectiveRepository
ªª" 6
.
ªª6 7#
GetObjectiveByIdAsync
ªª7 L
(
ªªL M
id
ªªM O
)
ªªO P
;
ªªP Q
if
ºº 
(
ºº 
	objective
ºº 
==
ºº 
null
ºº !
)
ºº! "
return
ºº# )
null
ºº* .
;
ºº. /
	objective
ææ 
.
ææ 
Title
ææ 
=
ææ  
updateObjectiveDto
ææ 0
.
ææ0 1
Title
ææ1 6
.
ææ6 7
Trim
ææ7 ;
(
ææ; <
)
ææ< =
;
ææ= >
	objective
øø 
.
øø 
Description
øø !
=
øø" # 
updateObjectiveDto
øø$ 6
.
øø6 7
Description
øø7 B
.
øøB C
Trim
øøC G
(
øøG H
)
øøH I
;
øøI J
	objective
¿¿ 
.
¿¿ 
	StartDate
¿¿ 
=
¿¿  ! 
updateObjectiveDto
¿¿" 4
.
¿¿4 5
	StartDate
¿¿5 >
;
¿¿> ?
	objective
¡¡ 
.
¡¡ 
EndDate
¡¡ 
=
¡¡  
updateObjectiveDto
¡¡  2
.
¡¡2 3
EndDate
¡¡3 :
;
¡¡: ;
var
√√ 
updatedObjective
√√  
=
√√! "
await
√√# ("
_objectiveRepository
√√) =
.
√√= >"
UpdateObjectiveAsync
√√> R
(
√√R S
	objective
√√S \
)
√√\ ]
;
√√] ^
return
ƒƒ 
MapToObjectiveDTO
ƒƒ $
(
ƒƒ$ %
updatedObjective
ƒƒ% 5
)
ƒƒ5 6
;
ƒƒ6 7
}
≈≈ 	
public
«« 
async
«« 
Task
«« 
<
«« 
bool
«« 
>
«« "
DeleteObjectiveAsync
««  4
(
««4 5
int
««5 8
id
««9 ;
)
««; <
{
»» 	
if
…… 
(
…… 
id
…… 
<=
…… 
$num
…… 
)
…… 
throw
   
new
   
ArgumentException
   +
(
  + ,
$str
  , U
)
  U V
;
  V W
var
ÃÃ 
	objective
ÃÃ 
=
ÃÃ 
await
ÃÃ !"
_objectiveRepository
ÃÃ" 6
.
ÃÃ6 7#
GetObjectiveByIdAsync
ÃÃ7 L
(
ÃÃL M
id
ÃÃM O
)
ÃÃO P
;
ÃÃP Q
if
ÕÕ 
(
ÕÕ 
	objective
ÕÕ 
==
ÕÕ 
null
ÕÕ !
)
ÕÕ! "
throw
ŒŒ 
new
ŒŒ 
ArgumentException
ŒŒ +
(
ŒŒ+ ,
$str
ŒŒ, B
)
ŒŒB C
;
ŒŒC D
if
–– 
(
–– 
	objective
–– 
.
–– 
Status
––  
==
––! #
ObjectiveStatus
––$ 3
.
––3 4
Active
––4 :
||
––; =
	objective
––> G
.
––G H
Status
––H N
==
––O Q
ObjectiveStatus
––R a
.
––a b
	Completed
––b k
)
––k l
throw
—— 
new
—— 
ArgumentException
—— +
(
——+ ,
$str
——, [
)
——[ \
;
——\ ]
return
”” 
await
”” "
_objectiveRepository
”” -
.
””- ."
DeleteObjectiveAsync
””. B
(
””B C
id
””C E
)
””E F
;
””F G
}
‘‘ 	
public
÷÷ 
async
÷÷ 
Task
÷÷ 
<
÷÷ 
IEnumerable
÷÷ %
<
÷÷% &
AdminProgressDTO
÷÷& 6
>
÷÷6 7
>
÷÷7 82
$GetPendingObjectivesForApprovalAsync
÷÷9 ]
(
÷÷] ^
int
÷÷^ a
adminId
÷÷b i
)
÷÷i j
{
◊◊ 	
if
ÿÿ 
(
ÿÿ 
adminId
ÿÿ 
<=
ÿÿ 
$num
ÿÿ 
)
ÿÿ 
throw
ŸŸ 
new
ŸŸ 
ArgumentException
ŸŸ +
(
ŸŸ+ ,
$str
ŸŸ, Q
)
ŸŸQ R
;
ŸŸR S
var
€€ 
pendingObjectives
€€ !
=
€€" #
await
€€$ )&
_adminProgressRepository
€€* B
.
€€B C/
!GetPendingObjectivesForAdminAsync
€€C d
(
€€d e
adminId
€€e l
)
€€l m
;
€€m n
return
‹‹ 
pendingObjectives
‹‹ $
.
‹‹$ %
Select
‹‹% +
(
‹‹+ ,
ap
‹‹, .
=>
‹‹/ 1
new
‹‹2 5
AdminProgressDTO
‹‹6 F
{
›› 
AdminProgressId
ﬁﬁ 
=
ﬁﬁ  !
ap
ﬁﬁ" $
.
ﬁﬁ$ %
AdminProgressId
ﬁﬁ% 4
,
ﬁﬁ4 5
ObjectiveId
ﬂﬂ 
=
ﬂﬂ 
ap
ﬂﬂ  
.
ﬂﬂ  !
ObjectiveId
ﬂﬂ! ,
,
ﬂﬂ, -
ObjectiveTitle
‡‡ 
=
‡‡  
ap
‡‡! #
.
‡‡# $
	Objective
‡‡$ -
?
‡‡- .
.
‡‡. /
Title
‡‡/ 4
??
‡‡5 7
$str
‡‡8 K
,
‡‡K L
ManagerName
·· 
=
·· 
ap
··  
.
··  !
	Objective
··! *
?
··* +
.
··+ ,

AssignedTo
··, 6
?
··6 7
.
··7 8
FullName
··8 @
??
··A C
$str
··D U
,
··U V
Status
‚‚ 
=
‚‚ 
ap
‚‚ 
.
‚‚ 
Status
‚‚ "
.
‚‚" #
ToString
‚‚# +
(
‚‚+ ,
)
‚‚, -
,
‚‚- .
Comments
„„ 
=
„„ 
ap
„„ 
.
„„ 
Comments
„„ &
,
„„& '
ApprovalDate
‰‰ 
=
‰‰ 
ap
‰‰ !
.
‰‰! "
ApprovalDate
‰‰" .
,
‰‰. /
	CreatedAt
ÂÂ 
=
ÂÂ 
ap
ÂÂ 
.
ÂÂ 
	CreatedAt
ÂÂ (
,
ÂÂ( )"
CompletionPercentage
ÊÊ $
=
ÊÊ% &*
CalculateObjectiveCompletion
ÊÊ' C
(
ÊÊC D
ap
ÊÊD F
.
ÊÊF G
	Objective
ÊÊG P
)
ÊÊP Q
}
ÁÁ 
)
ÁÁ 
;
ÁÁ 
}
ËË 	
public
ÍÍ 
async
ÍÍ 
Task
ÍÍ 
<
ÍÍ 
bool
ÍÍ 
>
ÍÍ #
ApproveObjectiveAsync
ÍÍ  5
(
ÍÍ5 6
int
ÍÍ6 9
adminId
ÍÍ: A
,
ÍÍA B
int
ÍÍC F
objectiveId
ÍÍG R
,
ÍÍR S
string
ÍÍT Z
?
ÍÍZ [
comments
ÍÍ\ d
)
ÍÍd e
{
ÎÎ 	
if
ÏÏ 
(
ÏÏ 
adminId
ÏÏ 
<=
ÏÏ 
$num
ÏÏ 
)
ÏÏ 
throw
ÌÌ 
new
ÌÌ 
ArgumentException
ÌÌ +
(
ÌÌ+ ,
$str
ÌÌ, Q
)
ÌÌQ R
;
ÌÌR S
if
ÓÓ 
(
ÓÓ 
objectiveId
ÓÓ 
<=
ÓÓ 
$num
ÓÓ  
)
ÓÓ  !
throw
ÔÔ 
new
ÔÔ 
ArgumentException
ÔÔ +
(
ÔÔ+ ,
$str
ÔÔ, U
)
ÔÔU V
;
ÔÔV W
if
ÒÒ 
(
ÒÒ 
!
ÒÒ 
string
ÒÒ 
.
ÒÒ 
IsNullOrEmpty
ÒÒ %
(
ÒÒ% &
comments
ÒÒ& .
)
ÒÒ. /
&&
ÒÒ0 2
comments
ÒÒ3 ;
.
ÒÒ; <
Length
ÒÒ< B
>
ÒÒC D
$num
ÒÒE H
)
ÒÒH I
throw
ÚÚ 
new
ÚÚ 
ArgumentException
ÚÚ +
(
ÚÚ+ ,
$str
ÚÚ, T
)
ÚÚT U
;
ÚÚU V
var
ÙÙ 
adminProgress
ÙÙ 
=
ÙÙ 
await
ÙÙ  %&
_adminProgressRepository
ÙÙ& >
.
ÙÙ> ?.
 GetAdminProgressByObjectiveAsync
ÙÙ? _
(
ÙÙ_ `
adminId
ÙÙ` g
,
ÙÙg h
objectiveId
ÙÙi t
)
ÙÙt u
;
ÙÙu v
if
ıı 
(
ıı 
adminProgress
ıı 
==
ıı  
null
ıı! %
)
ıı% &
return
ıı' -
false
ıı. 3
;
ıı3 4
if
˜˜ 
(
˜˜ 
adminProgress
˜˜ 
.
˜˜ 
Status
˜˜ $
!=
˜˜% '!
AdminProgressStatus
˜˜( ;
.
˜˜; <
Pending
˜˜< C
)
˜˜C D
throw
¯¯ 
new
¯¯ 
ArgumentException
¯¯ +
(
¯¯+ ,
$str
¯¯, S
)
¯¯S T
;
¯¯T U
adminProgress
˙˙ 
.
˙˙ 
Status
˙˙  
=
˙˙! "!
AdminProgressStatus
˙˙# 6
.
˙˙6 7
Approved
˙˙7 ?
;
˙˙? @
adminProgress
˚˚ 
.
˚˚ 
Comments
˚˚ "
=
˚˚# $
comments
˚˚% -
?
˚˚- .
.
˚˚. /
Trim
˚˚/ 3
(
˚˚3 4
)
˚˚4 5
;
˚˚5 6
adminProgress
¸¸ 
.
¸¸ 
ApprovalDate
¸¸ &
=
¸¸' (
DateTime
¸¸) 1
.
¸¸1 2
UtcNow
¸¸2 8
;
¸¸8 9
await
˛˛ &
_adminProgressRepository
˛˛ *
.
˛˛* +&
UpdateAdminProgressAsync
˛˛+ C
(
˛˛C D
adminProgress
˛˛D Q
)
˛˛Q R
;
˛˛R S
try
ÄÄ 
{
ÅÅ 
if
ÇÇ 
(
ÇÇ 
adminProgress
ÇÇ !
.
ÇÇ! "
	Objective
ÇÇ" +
?
ÇÇ+ ,
.
ÇÇ, -

AssignedTo
ÇÇ- 7
!=
ÇÇ8 :
null
ÇÇ; ?
)
ÇÇ? @
{
ÉÉ 
await
ÑÑ 
_emailService
ÑÑ '
.
ÑÑ' (-
SendObjectiveApprovalEmailAsync
ÑÑ( G
(
ÑÑG H
adminProgress
ÖÖ %
.
ÖÖ% &
	Objective
ÖÖ& /
.
ÖÖ/ 0

AssignedTo
ÖÖ0 :
.
ÖÖ: ;
Email
ÖÖ; @
,
ÖÖ@ A
adminProgress
ÜÜ %
.
ÜÜ% &
	Objective
ÜÜ& /
.
ÜÜ/ 0

AssignedTo
ÜÜ0 :
.
ÜÜ: ;
FullName
ÜÜ; C
,
ÜÜC D
adminProgress
áá %
.
áá% &
	Objective
áá& /
.
áá/ 0
Title
áá0 5
,
áá5 6
true
àà 
,
àà 
comments
ââ  
)
ää 
;
ää 
}
ãã 
}
åå 
catch
çç 
(
çç 
	Exception
çç 
ex
çç 
)
çç  
{
éé 
Console
èè 
.
èè 
	WriteLine
èè !
(
èè! "
$"
èè" $
$str
èè$ C
{
èèC D
ex
èèD F
.
èèF G
Message
èèG N
}
èèN O
"
èèO P
)
èèP Q
;
èèQ R
}
êê 
return
íí 
true
íí 
;
íí 
}
ìì 	
public
ïï 
async
ïï 
Task
ïï 
<
ïï 
bool
ïï 
>
ïï +
RequestObjectiveRevisionAsync
ïï  =
(
ïï= >
int
ïï> A
adminId
ïïB I
,
ïïI J
int
ïïK N
objectiveId
ïïO Z
,
ïïZ [
string
ïï\ b
?
ïïb c
comments
ïïd l
)
ïïl m
{
ññ 	
if
óó 
(
óó 
adminId
óó 
<=
óó 
$num
óó 
)
óó 
throw
òò 
new
òò 
ArgumentException
òò +
(
òò+ ,
$str
òò, Q
)
òòQ R
;
òòR S
if
ôô 
(
ôô 
objectiveId
ôô 
<=
ôô 
$num
ôô  
)
ôô  !
throw
öö 
new
öö 
ArgumentException
öö +
(
öö+ ,
$str
öö, U
)
ööU V
;
ööV W
if
úú 
(
úú 
string
úú 
.
úú  
IsNullOrWhiteSpace
úú )
(
úú) *
comments
úú* 2
)
úú2 3
)
úú3 4
throw
ùù 
new
ùù 
ArgumentException
ùù +
(
ùù+ ,
$str
ùù, ]
)
ùù] ^
;
ùù^ _
if
ûû 
(
ûû 
comments
ûû 
.
ûû 
Length
ûû 
>
ûû  !
$num
ûû" %
)
ûû% &
throw
üü 
new
üü 
ArgumentException
üü +
(
üü+ ,
$str
üü, T
)
üüT U
;
üüU V
var
°° 
adminProgress
°° 
=
°° 
await
°°  %&
_adminProgressRepository
°°& >
.
°°> ?.
 GetAdminProgressByObjectiveAsync
°°? _
(
°°_ `
adminId
°°` g
,
°°g h
objectiveId
°°i t
)
°°t u
;
°°u v
if
¢¢ 
(
¢¢ 
adminProgress
¢¢ 
==
¢¢  
null
¢¢! %
)
¢¢% &
return
¢¢' -
false
¢¢. 3
;
¢¢3 4
if
§§ 
(
§§ 
adminProgress
§§ 
.
§§ 
Status
§§ $
!=
§§% '!
AdminProgressStatus
§§( ;
.
§§; <
Pending
§§< C
)
§§C D
throw
•• 
new
•• 
ArgumentException
•• +
(
••+ ,
$str
••, S
)
••S T
;
••T U
adminProgress
ßß 
.
ßß 
Status
ßß  
=
ßß! "!
AdminProgressStatus
ßß# 6
.
ßß6 7
NeedsRevision
ßß7 D
;
ßßD E
adminProgress
®® 
.
®® 
Comments
®® "
=
®®# $
comments
®®% -
.
®®- .
Trim
®®. 2
(
®®2 3
)
®®3 4
;
®®4 5
adminProgress
©© 
.
©© 
ApprovalDate
©© &
=
©©' (
DateTime
©©) 1
.
©©1 2
UtcNow
©©2 8
;
©©8 9
await
´´ &
_adminProgressRepository
´´ *
.
´´* +&
UpdateAdminProgressAsync
´´+ C
(
´´C D
adminProgress
´´D Q
)
´´Q R
;
´´R S
try
≠≠ 
{
ÆÆ 
if
ØØ 
(
ØØ 
adminProgress
ØØ !
.
ØØ! "
	Objective
ØØ" +
?
ØØ+ ,
.
ØØ, -

AssignedTo
ØØ- 7
!=
ØØ8 :
null
ØØ; ?
)
ØØ? @
{
∞∞ 
await
±± 
_emailService
±± '
.
±±' (-
SendObjectiveApprovalEmailAsync
±±( G
(
±±G H
adminProgress
≤≤ %
.
≤≤% &
	Objective
≤≤& /
.
≤≤/ 0

AssignedTo
≤≤0 :
.
≤≤: ;
Email
≤≤; @
,
≤≤@ A
adminProgress
≥≥ %
.
≥≥% &
	Objective
≥≥& /
.
≥≥/ 0

AssignedTo
≥≥0 :
.
≥≥: ;
FullName
≥≥; C
,
≥≥C D
adminProgress
¥¥ %
.
¥¥% &
	Objective
¥¥& /
.
¥¥/ 0
Title
¥¥0 5
,
¥¥5 6
false
µµ 
,
µµ 
comments
∂∂  
)
∑∑ 
;
∑∑ 
}
∏∏ 
}
ππ 
catch
∫∫ 
(
∫∫ 
	Exception
∫∫ 
ex
∫∫ 
)
∫∫  
{
ªª 
Console
ºº 
.
ºº 
	WriteLine
ºº !
(
ºº! "
$"
ºº" $
$str
ºº$ C
{
ººC D
ex
ººD F
.
ººF G
Message
ººG N
}
ººN O
"
ººO P
)
ººP Q
;
ººQ R
}
ΩΩ 
return
øø 
true
øø 
;
øø 
}
¿¿ 	
public
¬¬ 
async
¬¬ 
Task
¬¬ 
<
¬¬ 
IEnumerable
¬¬ %
<
¬¬% &
ObjectiveDTO
¬¬& 2
>
¬¬2 3
>
¬¬3 4#
SearchObjectivesAsync
¬¬5 J
(
¬¬J K
string
¬¬K Q
query
¬¬R W
)
¬¬W X
{
√√ 	
if
ƒƒ 
(
ƒƒ 
string
ƒƒ 
.
ƒƒ  
IsNullOrWhiteSpace
ƒƒ )
(
ƒƒ) *
query
ƒƒ* /
)
ƒƒ/ 0
)
ƒƒ0 1
throw
≈≈ 
new
≈≈ 
ArgumentException
≈≈ +
(
≈≈+ ,
$str
≈≈, K
)
≈≈K L
;
≈≈L M
if
∆∆ 
(
∆∆ 
query
∆∆ 
.
∆∆ 
Length
∆∆ 
<
∆∆ 
$num
∆∆  
)
∆∆  !
throw
«« 
new
«« 
ArgumentException
«« +
(
««+ ,
$str
««, ^
)
««^ _
;
««_ `
if
»» 
(
»» 
query
»» 
.
»» 
Length
»» 
>
»» 
$num
»» "
)
»»" #
throw
…… 
new
…… 
ArgumentException
…… +
(
……+ ,
$str
……, X
)
……X Y
;
……Y Z
var
ÀÀ 

objectives
ÀÀ 
=
ÀÀ 
await
ÀÀ "
_context
ÀÀ# +
.
ÀÀ+ ,

Objectives
ÀÀ, 6
.
ÃÃ 
Include
ÃÃ 
(
ÃÃ 
o
ÃÃ 
=>
ÃÃ 
o
ÃÃ 
.
ÃÃ  
	CreatedBy
ÃÃ  )
)
ÃÃ) *
.
ÕÕ 
Include
ÕÕ 
(
ÕÕ 
o
ÕÕ 
=>
ÕÕ 
o
ÕÕ 
.
ÕÕ  

AssignedTo
ÕÕ  *
)
ÕÕ* +
.
ŒŒ 
Include
ŒŒ 
(
ŒŒ 
o
ŒŒ 
=>
ŒŒ 
o
ŒŒ 
.
ŒŒ  

KeyResults
ŒŒ  *
)
ŒŒ* +
.
œœ 
ThenInclude
œœ  
(
œœ  !
kr
œœ! #
=>
œœ$ &
kr
œœ' )
.
œœ) *

AssignedTo
œœ* 4
)
œœ4 5
.
–– 
Where
–– 
(
–– 
o
–– 
=>
–– 
o
–– 
.
–– 
Title
–– #
.
––# $
Contains
––$ ,
(
––, -
query
––- 2
)
––2 3
||
––4 6
o
––7 8
.
––8 9
Description
––9 D
.
––D E
Contains
––E M
(
––M N
query
––N S
)
––S T
)
––T U
.
—— 
ToListAsync
—— 
(
—— 
)
—— 
;
—— 
return
”” 

objectives
”” 
.
”” 
Select
”” $
(
””$ %
MapToObjectiveDTO
””% 6
)
””6 7
;
””7 8
}
‘‘ 	
public
÷÷ 
async
÷÷ 
Task
÷÷ 
<
÷÷ 
IEnumerable
÷÷ %
<
÷÷% &
HistoryItemDTO
÷÷& 4
>
÷÷4 5
>
÷÷5 6"
GetAdminHistoryAsync
÷÷7 K
(
÷÷K L
int
÷÷L O
adminId
÷÷P W
)
÷÷W X
{
◊◊ 	
if
ÿÿ 
(
ÿÿ 
adminId
ÿÿ 
<=
ÿÿ 
$num
ÿÿ 
)
ÿÿ 
throw
ŸŸ 
new
ŸŸ 
ArgumentException
ŸŸ +
(
ŸŸ+ ,
$str
ŸŸ, Q
)
ŸŸQ R
;
ŸŸR S
try
€€ 
{
‹‹ 
var
›› 
history
›› 
=
›› 
new
›› !
List
››" &
<
››& '
HistoryItemDTO
››' 5
>
››5 6
(
››6 7
)
››7 8
;
››8 9
var
ﬂﬂ !
completedObjectives
ﬂﬂ '
=
ﬂﬂ( )
await
ﬂﬂ* /
_context
ﬂﬂ0 8
.
ﬂﬂ8 9

Objectives
ﬂﬂ9 C
.
‡‡ 
Include
‡‡ 
(
‡‡ 
o
‡‡ 
=>
‡‡ !
o
‡‡" #
.
‡‡# $

AssignedTo
‡‡$ .
)
‡‡. /
.
·· 
Where
·· 
(
·· 
o
·· 
=>
·· 
o
··  !
.
··! "
CreatedById
··" -
==
··. 0
adminId
··1 8
&&
··9 ;
o
··< =
.
··= >
Status
··> D
==
··E G
ObjectiveStatus
··H W
.
··W X
	Completed
··X a
)
··a b
.
‚‚ 
ToListAsync
‚‚  
(
‚‚  !
)
‚‚! "
;
‚‚" #
history
‰‰ 
.
‰‰ 
AddRange
‰‰  
(
‰‰  !!
completedObjectives
‰‰! 4
.
‰‰4 5
Select
‰‰5 ;
(
‰‰; <
o
‰‰< =
=>
‰‰> @
new
‰‰A D
HistoryItemDTO
‰‰E S
{
ÂÂ 
Id
ÊÊ 
=
ÊÊ 
o
ÊÊ 
.
ÊÊ 
ObjectiveId
ÊÊ &
,
ÊÊ& '
Type
ÁÁ 
=
ÁÁ 
$str
ÁÁ &
,
ÁÁ& '
Title
ËË 
=
ËË 
o
ËË 
.
ËË 
Title
ËË #
,
ËË# $
Priority
ÈÈ 
=
ÈÈ 
o
ÈÈ  
.
ÈÈ  !
Priority
ÈÈ! )
.
ÈÈ) *
ToString
ÈÈ* 2
(
ÈÈ2 3
)
ÈÈ3 4
,
ÈÈ4 5
Status
ÍÍ 
=
ÍÍ 
o
ÍÍ 
.
ÍÍ 
Status
ÍÍ %
.
ÍÍ% &
ToString
ÍÍ& .
(
ÍÍ. /
)
ÍÍ/ 0
,
ÍÍ0 1
CompletedDate
ÎÎ !
=
ÎÎ" #
o
ÎÎ$ %
.
ÎÎ% &
	UpdatedAt
ÎÎ& /
,
ÎÎ/ 0
CompletedBy
ÏÏ 
=
ÏÏ  !
o
ÏÏ" #
.
ÏÏ# $

AssignedTo
ÏÏ$ .
?
ÏÏ. /
.
ÏÏ/ 0
FullName
ÏÏ0 8
??
ÏÏ9 ;
$str
ÏÏ< E
,
ÏÏE F"
CompletionPercentage
ÌÌ (
=
ÌÌ) *
$num
ÌÌ+ .
}
ÓÓ 
)
ÓÓ 
)
ÓÓ 
;
ÓÓ 
var
 
adminObjectiveIds
 %
=
& '
await
( -
_context
. 6
.
6 7

Objectives
7 A
.
ÒÒ 
Where
ÒÒ 
(
ÒÒ 
o
ÒÒ 
=>
ÒÒ 
o
ÒÒ  !
.
ÒÒ! "
CreatedById
ÒÒ" -
==
ÒÒ. 0
adminId
ÒÒ1 8
)
ÒÒ8 9
.
ÚÚ 
Select
ÚÚ 
(
ÚÚ 
o
ÚÚ 
=>
ÚÚ  
o
ÚÚ! "
.
ÚÚ" #
ObjectiveId
ÚÚ# .
)
ÚÚ. /
.
ÛÛ 
ToListAsync
ÛÛ  
(
ÛÛ  !
)
ÛÛ! "
;
ÛÛ" #
var
ıı !
completedKeyResults
ıı '
=
ıı( )
await
ıı* /
_context
ıı0 8
.
ıı8 9

KeyResults
ıı9 C
.
ˆˆ 
Include
ˆˆ 
(
ˆˆ 
kr
ˆˆ 
=>
ˆˆ  "
kr
ˆˆ# %
.
ˆˆ% &

AssignedTo
ˆˆ& 0
)
ˆˆ0 1
.
˜˜ 
Include
˜˜ 
(
˜˜ 
kr
˜˜ 
=>
˜˜  "
kr
˜˜# %
.
˜˜% &
	Objective
˜˜& /
)
˜˜/ 0
.
¯¯ 
Where
¯¯ 
(
¯¯ 
kr
¯¯ 
=>
¯¯  
adminObjectiveIds
¯¯! 2
.
¯¯2 3
Contains
¯¯3 ;
(
¯¯; <
kr
¯¯< >
.
¯¯> ?
ObjectiveId
¯¯? J
)
¯¯J K
&&
¯¯L N
kr
˘˘  "
.
˘˘" #
Status
˘˘# )
==
˘˘* ,
KRStatus
˘˘- 5
.
˘˘5 6
	Completed
˘˘6 ?
)
˘˘? @
.
˙˙ 
ToListAsync
˙˙  
(
˙˙  !
)
˙˙! "
;
˙˙" #
history
¸¸ 
.
¸¸ 
AddRange
¸¸  
(
¸¸  !!
completedKeyResults
¸¸! 4
.
¸¸4 5
Select
¸¸5 ;
(
¸¸; <
kr
¸¸< >
=>
¸¸? A
new
¸¸B E
HistoryItemDTO
¸¸F T
{
˝˝ 
Id
˛˛ 
=
˛˛ 
kr
˛˛ 
.
˛˛ 
KeyResultId
˛˛ '
,
˛˛' (
Type
ˇˇ 
=
ˇˇ 
$str
ˇˇ &
,
ˇˇ& '
Title
ÄÄ 
=
ÄÄ 
kr
ÄÄ 
.
ÄÄ 
Title
ÄÄ $
,
ÄÄ$ %
Priority
ÅÅ 
=
ÅÅ 
kr
ÅÅ !
.
ÅÅ! "
Priority
ÅÅ" *
.
ÅÅ* +
ToString
ÅÅ+ 3
(
ÅÅ3 4
)
ÅÅ4 5
,
ÅÅ5 6
Status
ÇÇ 
=
ÇÇ 
kr
ÇÇ 
.
ÇÇ  
Status
ÇÇ  &
.
ÇÇ& '
ToString
ÇÇ' /
(
ÇÇ/ 0
)
ÇÇ0 1
,
ÇÇ1 2
CompletedDate
ÉÉ !
=
ÉÉ" #
kr
ÉÉ$ &
.
ÉÉ& '
	UpdatedAt
ÉÉ' 0
,
ÉÉ0 1
CompletedBy
ÑÑ 
=
ÑÑ  !
kr
ÑÑ" $
.
ÑÑ$ %

AssignedTo
ÑÑ% /
?
ÑÑ/ 0
.
ÑÑ0 1
FullName
ÑÑ1 9
??
ÑÑ: <
$str
ÑÑ= F
,
ÑÑF G"
CompletionPercentage
ÖÖ (
=
ÖÖ) *
kr
ÖÖ+ -
.
ÖÖ- .
TargetValue
ÖÖ. 9
>
ÖÖ: ;
$num
ÖÖ< =
?
ÖÖ> ?
(
ÖÖ@ A
double
ÖÖA G
)
ÖÖG H
(
ÖÖH I
kr
ÖÖI K
.
ÖÖK L
CurrentValue
ÖÖL X
/
ÖÖY Z
kr
ÖÖ[ ]
.
ÖÖ] ^
TargetValue
ÖÖ^ i
)
ÖÖi j
*
ÖÖk l
$num
ÖÖm p
:
ÖÖq r
$num
ÖÖs t
}
ÜÜ 
)
ÜÜ 
)
ÜÜ 
;
ÜÜ 
return
àà 
history
àà 
.
àà 
OrderByDescending
àà 0
(
àà0 1
h
àà1 2
=>
àà3 5
h
àà6 7
.
àà7 8
CompletedDate
àà8 E
)
ààE F
;
ààF G
}
ââ 
catch
ää 
(
ää 
	Exception
ää 
ex
ää 
)
ää  
{
ãã 
Console
åå 
.
åå 
	WriteLine
åå !
(
åå! "
$"
åå" $
$str
åå$ B
{
ååB C
ex
ååC E
.
ååE F
Message
ååF M
}
ååM N
"
ååN O
)
ååO P
;
ååP Q
return
çç 
new
çç 
List
çç 
<
çç  
HistoryItemDTO
çç  .
>
çç. /
(
çç/ 0
)
çç0 1
;
çç1 2
}
éé 
}
èè 	
public
ëë 
async
ëë 
Task
ëë 
<
ëë 
byte
ëë 
[
ëë 
]
ëë  
>
ëë  !!
GenerateReportAsync
ëë" 5
(
ëë5 6
)
ëë6 7
{
íí 	
var
ìì 

objectives
ìì 
=
ìì 
await
ìì ""
_objectiveRepository
ìì# 7
.
ìì7 8#
GetAllObjectivesAsync
ìì8 M
(
ììM N
)
ììN O
;
ììO P
var
îî 
report
îî 
=
îî 
new
îî 
StringBuilder
îî *
(
îî* +
)
îî+ ,
;
îî, -
report
ïï 
.
ïï 

AppendLine
ïï 
(
ïï 
$str
ïï <
)
ïï< =
;
ïï= >
report
ññ 
.
ññ 

AppendLine
ññ 
(
ññ 
$"
ññ  
$str
ññ  .
{
ññ. /
DateTime
ññ/ 7
.
ññ7 8
UtcNow
ññ8 >
:
ññ> ?
$str
ññ? R
}
ññR S
$str
ññS W
"
ññW X
)
ññX Y
;
ññY Z
report
óó 
.
óó 

AppendLine
óó 
(
óó 
$str
óó  
.
óó  !
PadRight
óó! )
(
óó) *
$num
óó* ,
,
óó, -
$char
óó. 1
)
óó1 2
)
óó2 3
;
óó3 4
report
òò 
.
òò 

AppendLine
òò 
(
òò 
)
òò 
;
òò  
foreach
öö 
(
öö 
var
öö 
	objective
öö "
in
öö# %

objectives
öö& 0
)
öö0 1
{
õõ 
report
úú 
.
úú 

AppendLine
úú !
(
úú! "
$"
úú" $
$str
úú$ /
{
úú/ 0
	objective
úú0 9
.
úú9 :
Title
úú: ?
}
úú? @
"
úú@ A
)
úúA B
;
úúB C
report
ùù 
.
ùù 

AppendLine
ùù !
(
ùù! "
$"
ùù" $
$str
ùù$ ,
{
ùù, -
	objective
ùù- 6
.
ùù6 7
Status
ùù7 =
}
ùù= >
"
ùù> ?
)
ùù? @
;
ùù@ A
report
ûû 
.
ûû 

AppendLine
ûû !
(
ûû! "
$"
ûû" $
$str
ûû$ 1
{
ûû1 2
	objective
ûû2 ;
.
ûû; <

AssignedTo
ûû< F
?
ûûF G
.
ûûG H
FullName
ûûH P
??
ûûQ S
$str
ûûT ]
}
ûû] ^
"
ûû^ _
)
ûû_ `
;
ûû` a
report
üü 
.
üü 

AppendLine
üü !
(
üü! "
$"
üü" $
$str
üü$ 0
{
üü0 1
	objective
üü1 :
.
üü: ;
	StartDate
üü; D
:
üüD E
$str
üüE O
}
üüO P
"
üüP Q
)
üüQ R
;
üüR S
report
†† 
.
†† 

AppendLine
†† !
(
††! "
$"
††" $
$str
††$ .
{
††. /
	objective
††/ 8
.
††8 9
EndDate
††9 @
:
††@ A
$str
††A K
}
††K L
"
††L M
)
††M N
;
††N O
if
°° 
(
°° 
	objective
°° 
.
°° 

KeyResults
°° (
?
°°( )
.
°°) *
Any
°°* -
(
°°- .
)
°°. /
==
°°0 2
true
°°3 7
)
°°7 8
{
¢¢ 
report
££ 
.
££ 

AppendLine
££ %
(
££% &
$str
££& 4
)
££4 5
;
££5 6
foreach
§§ 
(
§§ 
var
§§  
kr
§§! #
in
§§$ &
	objective
§§' 0
.
§§0 1

KeyResults
§§1 ;
)
§§; <
{
•• 
var
¶¶ 
progress
¶¶ $
=
¶¶% &
kr
¶¶' )
.
¶¶) *
TargetValue
¶¶* 5
>
¶¶6 7
$num
¶¶8 9
?
¶¶: ;
(
¶¶< =
kr
¶¶= ?
.
¶¶? @
CurrentValue
¶¶@ L
/
¶¶M N
kr
¶¶O Q
.
¶¶Q R
TargetValue
¶¶R ]
)
¶¶] ^
*
¶¶_ `
$num
¶¶a d
:
¶¶e f
$num
¶¶g h
;
¶¶h i
report
ßß 
.
ßß 

AppendLine
ßß )
(
ßß) *
$"
ßß* ,
$str
ßß, 0
{
ßß0 1
kr
ßß1 3
.
ßß3 4
Title
ßß4 9
}
ßß9 :
$str
ßß: <
{
ßß< =
progress
ßß= E
:
ßßE F
$str
ßßF H
}
ßßH I
$str
ßßI L
{
ßßL M
kr
ßßM O
.
ßßO P
CurrentValue
ßßP \
}
ßß\ ]
$str
ßß] ^
{
ßß^ _
kr
ßß_ a
.
ßßa b
TargetValue
ßßb m
}
ßßm n
$str
ßßn o
"
ßßo p
)
ßßp q
;
ßßq r
}
®® 
}
©© 
report
™™ 
.
™™ 

AppendLine
™™ !
(
™™! "
)
™™" #
;
™™# $
report
´´ 
.
´´ 

AppendLine
´´ !
(
´´! "
$str
´´" $
.
´´$ %
PadRight
´´% -
(
´´- .
$num
´´. 0
,
´´0 1
$char
´´2 5
)
´´5 6
)
´´6 7
;
´´7 8
report
¨¨ 
.
¨¨ 

AppendLine
¨¨ !
(
¨¨! "
)
¨¨" #
;
¨¨# $
}
≠≠ 
return
ØØ 
Encoding
ØØ 
.
ØØ 
UTF8
ØØ  
.
ØØ  !
GetBytes
ØØ! )
(
ØØ) *
report
ØØ* 0
.
ØØ0 1
ToString
ØØ1 9
(
ØØ9 :
)
ØØ: ;
)
ØØ; <
;
ØØ< =
}
∞∞ 	
public
≤≤ 
async
≤≤ 
Task
≤≤ 
<
≤≤ 
byte
≤≤ 
[
≤≤ 
]
≤≤  
>
≤≤  !)
GenerateFilteredReportAsync
≤≤" =
(
≤≤= >
DateTime
≤≤> F
?
≤≤F G
	startDate
≤≤H Q
=
≤≤R S
null
≤≤T X
,
≤≤X Y
DateTime
≤≤Z b
?
≤≤b c
endDate
≤≤d k
=
≤≤l m
null
≤≤n r
)
≤≤r s
{
≥≥ 	
if
¥¥ 
(
¥¥ 
	startDate
¥¥ 
.
¥¥ 
HasValue
¥¥ "
&&
¥¥# %
endDate
¥¥& -
.
¥¥- .
HasValue
¥¥. 6
&&
¥¥7 9
endDate
¥¥: A
<
¥¥B C
	startDate
¥¥D M
)
¥¥M N
throw
µµ 
new
µµ 
ArgumentException
µµ +
(
µµ+ ,
$str
µµ, V
)
µµV W
;
µµW X
var
∑∑ 

objectives
∑∑ 
=
∑∑ 
await
∑∑ "
_context
∑∑# +
.
∑∑+ ,

Objectives
∑∑, 6
.
∏∏ 
Include
∏∏ 
(
∏∏ 
o
∏∏ 
=>
∏∏ 
o
∏∏ 
.
∏∏  
	CreatedBy
∏∏  )
)
∏∏) *
.
ππ 
Include
ππ 
(
ππ 
o
ππ 
=>
ππ 
o
ππ 
.
ππ  

AssignedTo
ππ  *
)
ππ* +
.
∫∫ 
Include
∫∫ 
(
∫∫ 
o
∫∫ 
=>
∫∫ 
o
∫∫ 
.
∫∫  

KeyResults
∫∫  *
)
∫∫* +
.
ªª 
ThenInclude
ªª  
(
ªª  !
kr
ªª! #
=>
ªª$ &
kr
ªª' )
.
ªª) *

AssignedTo
ªª* 4
)
ªª4 5
.
ºº 
Where
ºº 
(
ºº 
o
ºº 
=>
ºº 
(
ºº 
!
ºº 
	startDate
ºº '
.
ºº' (
HasValue
ºº( 0
||
ºº1 3
o
ºº4 5
.
ºº5 6
	StartDate
ºº6 ?
>=
ºº@ B
	startDate
ººC L
.
ººL M
Value
ººM R
)
ººR S
&&
ººT V
(
ΩΩ 
!
ΩΩ 
endDate
ΩΩ $
.
ΩΩ$ %
HasValue
ΩΩ% -
||
ΩΩ. 0
o
ΩΩ1 2
.
ΩΩ2 3
EndDate
ΩΩ3 :
<=
ΩΩ; =
endDate
ΩΩ> E
.
ΩΩE F
Value
ΩΩF K
)
ΩΩK L
)
ΩΩL M
.
ææ 
ToListAsync
ææ 
(
ææ 
)
ææ 
;
ææ 
var
¿¿ 
csv
¿¿ 
=
¿¿ 
new
¿¿ 
StringBuilder
¿¿ '
(
¿¿' (
)
¿¿( )
;
¿¿) *
csv
¡¡ 
.
¡¡ 

AppendLine
¡¡ 
(
¡¡ 
$str¡¡ Å
)¡¡Å Ç
;¡¡Ç É
foreach
√√ 
(
√√ 
var
√√ 
	objective
√√ "
in
√√# %

objectives
√√& 0
)
√√0 1
{
ƒƒ 
csv
≈≈ 
.
≈≈ 

AppendLine
≈≈ 
(
≈≈ 
$"
≈≈ !
{
≈≈! "
	objective
≈≈" +
.
≈≈+ ,
ObjectiveId
≈≈, 7
}
≈≈7 8
$str
≈≈8 9
"
≈≈9 :
+
≈≈; <
$"
∆∆  
$str
∆∆  "
{
∆∆" #
	objective
∆∆# ,
.
∆∆, -
Title
∆∆- 2
}
∆∆2 3
$str
∆∆3 6
"
∆∆6 7
+
∆∆8 9
$"
««  
$str
««  "
{
««" #
	objective
««# ,
.
««, -
Description
««- 8
}
««8 9
$str
««9 <
"
««< =
+
««> ?
$"
»»  
{
»»  !
	objective
»»! *
.
»»* +
Priority
»»+ 3
}
»»3 4
$str
»»4 5
"
»»5 6
+
»»7 8
$"
……  
{
……  !
	objective
……! *
.
……* +
	StartDate
……+ 4
:
……4 5
$str
……5 ?
}
……? @
$str
……@ A
"
……A B
+
……C D
$"
    
{
    !
	objective
  ! *
.
  * +
EndDate
  + 2
:
  2 3
$str
  3 =
}
  = >
$str
  > ?
"
  ? @
+
  A B
$"
ÀÀ  
$str
ÀÀ  "
{
ÀÀ" #
	objective
ÀÀ# ,
.
ÀÀ, -
	CreatedBy
ÀÀ- 6
?
ÀÀ6 7
.
ÀÀ7 8
FullName
ÀÀ8 @
??
ÀÀA C
$str
ÀÀD M
}
ÀÀM N
$str
ÀÀN Q
"
ÀÀQ R
+
ÀÀS T
$"
ÃÃ  
$str
ÃÃ  "
{
ÃÃ" #
	objective
ÃÃ# ,
.
ÃÃ, -

AssignedTo
ÃÃ- 7
?
ÃÃ7 8
.
ÃÃ8 9
FullName
ÃÃ9 A
??
ÃÃB D
$str
ÃÃE N
}
ÃÃN O
$str
ÃÃO R
"
ÃÃR S
+
ÃÃT U
$"
ÕÕ  
{
ÕÕ  !
	objective
ÕÕ! *
.
ÕÕ* +
Status
ÕÕ+ 1
}
ÕÕ1 2
$str
ÕÕ2 3
"
ÕÕ3 4
+
ÕÕ5 6
$"
ŒŒ  
{
ŒŒ  !
	objective
ŒŒ! *
.
ŒŒ* +
	CreatedAt
ŒŒ+ 4
:
ŒŒ4 5
$str
ŒŒ5 H
}
ŒŒH I
"
ŒŒI J
)
ŒŒJ K
;
ŒŒK L
if
–– 
(
–– 
	objective
–– 
.
–– 

KeyResults
–– (
?
––( )
.
––) *
Any
––* -
(
––- .
)
––. /
==
––0 2
true
––3 7
)
––7 8
{
—— 
csv
““ 
.
““ 

AppendLine
““ "
(
““" #
$str
““# ~
)
““~ 
;““ Ä
foreach
”” 
(
”” 
var
””  
kr
””! #
in
””$ &
	objective
””' 0
.
””0 1

KeyResults
””1 ;
)
””; <
{
‘‘ 
csv
’’ 
.
’’ 

AppendLine
’’ &
(
’’& '
$"
’’' )
$str
’’) *
"
’’* +
+
’’, -
$"
÷÷& (
{
÷÷( )
kr
÷÷) +
.
÷÷+ ,
KeyResultId
÷÷, 7
}
÷÷7 8
$str
÷÷8 9
"
÷÷9 :
+
÷÷; <
$"
◊◊& (
$str
◊◊( *
{
◊◊* +
kr
◊◊+ -
.
◊◊- .
Title
◊◊. 3
}
◊◊3 4
$str
◊◊4 7
"
◊◊7 8
+
◊◊9 :
$"
ÿÿ& (
{
ÿÿ( )
kr
ÿÿ) +
.
ÿÿ+ ,

TargetType
ÿÿ, 6
}
ÿÿ6 7
$str
ÿÿ7 8
"
ÿÿ8 9
+
ÿÿ: ;
$"
ŸŸ& (
{
ŸŸ( )
kr
ŸŸ) +
.
ŸŸ+ ,
TargetValue
ŸŸ, 7
}
ŸŸ7 8
$str
ŸŸ8 9
"
ŸŸ9 :
+
ŸŸ; <
$"
⁄⁄& (
{
⁄⁄( )
kr
⁄⁄) +
.
⁄⁄+ ,
CurrentValue
⁄⁄, 8
}
⁄⁄8 9
$str
⁄⁄9 :
"
⁄⁄: ;
+
⁄⁄< =
$"
€€& (
$str
€€( *
{
€€* +
kr
€€+ -
.
€€- .

AssignedTo
€€. 8
?
€€8 9
.
€€9 :
FullName
€€: B
??
€€C E
$str
€€F O
}
€€O P
$str
€€P S
"
€€S T
+
€€U V
$"
‹‹& (
{
‹‹( )
kr
‹‹) +
.
‹‹+ ,
Status
‹‹, 2
}
‹‹2 3
$str
‹‹3 4
"
‹‹4 5
+
‹‹6 7
$"
››& (
{
››( )
kr
››) +
.
››+ ,
	CreatedAt
››, 5
:
››5 6
$str
››6 I
}
››I J
"
››J K
)
››K L
;
››L M
}
ﬁﬁ 
}
ﬂﬂ 
csv
‡‡ 
.
‡‡ 

AppendLine
‡‡ 
(
‡‡ 
)
‡‡  
;
‡‡  !
}
·· 
return
„„ 
Encoding
„„ 
.
„„ 
UTF8
„„  
.
„„  !
GetBytes
„„! )
(
„„) *
csv
„„* -
.
„„- .
ToString
„„. 6
(
„„6 7
)
„„7 8
)
„„8 9
;
„„9 :
}
‰‰ 	
public
ÊÊ 
async
ÊÊ 
Task
ÊÊ 
<
ÊÊ 
IEnumerable
ÊÊ %
<
ÊÊ% &
ObjectiveDTO
ÊÊ& 2
>
ÊÊ2 3
>
ÊÊ3 4(
GetFilteredObjectivesAsync
ÊÊ5 O
(
ÊÊO P
DateTime
ÁÁ 
?
ÁÁ 
	startDate
ÁÁ 
,
ÁÁ  
DateTime
ÁÁ! )
?
ÁÁ) *
endDate
ÁÁ+ 2
,
ÁÁ2 3
string
ÁÁ4 :
?
ÁÁ: ;
searchTitle
ÁÁ< G
,
ÁÁG H
string
ÁÁI O
?
ÁÁO P
status
ÁÁQ W
,
ÁÁW X
int
ÁÁY \
page
ÁÁ] a
,
ÁÁa b
int
ÁÁc f
pageSize
ÁÁg o
)
ÁÁo p
{
ËË 	
var
ÈÈ 
query
ÈÈ 
=
ÈÈ 
_context
ÈÈ  
.
ÈÈ  !

Objectives
ÈÈ! +
.
ÍÍ 
Include
ÍÍ 
(
ÍÍ 
o
ÍÍ 
=>
ÍÍ 
o
ÍÍ 
.
ÍÍ  
	CreatedBy
ÍÍ  )
)
ÍÍ) *
.
ÎÎ 
Include
ÎÎ 
(
ÎÎ 
o
ÎÎ 
=>
ÎÎ 
o
ÎÎ 
.
ÎÎ  

AssignedTo
ÎÎ  *
)
ÎÎ* +
.
ÏÏ 
Include
ÏÏ 
(
ÏÏ 
o
ÏÏ 
=>
ÏÏ 
o
ÏÏ 
.
ÏÏ  

KeyResults
ÏÏ  *
)
ÏÏ* +
.
ÌÌ 
AsQueryable
ÌÌ 
(
ÌÌ 
)
ÌÌ 
;
ÌÌ 
if
ÔÔ 
(
ÔÔ 
	startDate
ÔÔ 
.
ÔÔ 
HasValue
ÔÔ "
)
ÔÔ" #
{
 
query
ÒÒ 
=
ÒÒ 
query
ÒÒ 
.
ÒÒ 
Where
ÒÒ #
(
ÒÒ# $
o
ÒÒ$ %
=>
ÒÒ& (
o
ÒÒ) *
.
ÒÒ* +
	StartDate
ÒÒ+ 4
>=
ÒÒ5 7
	startDate
ÒÒ8 A
.
ÒÒA B
Value
ÒÒB G
)
ÒÒG H
;
ÒÒH I
}
ÚÚ 
if
ÙÙ 
(
ÙÙ 
endDate
ÙÙ 
.
ÙÙ 
HasValue
ÙÙ  
)
ÙÙ  !
{
ıı 
query
ˆˆ 
=
ˆˆ 
query
ˆˆ 
.
ˆˆ 
Where
ˆˆ #
(
ˆˆ# $
o
ˆˆ$ %
=>
ˆˆ& (
o
ˆˆ) *
.
ˆˆ* +
EndDate
ˆˆ+ 2
<=
ˆˆ3 5
endDate
ˆˆ6 =
.
ˆˆ= >
Value
ˆˆ> C
)
ˆˆC D
;
ˆˆD E
}
˜˜ 
if
˘˘ 
(
˘˘ 
!
˘˘ 
string
˘˘ 
.
˘˘  
IsNullOrWhiteSpace
˘˘ *
(
˘˘* +
searchTitle
˘˘+ 6
)
˘˘6 7
)
˘˘7 8
{
˙˙ 
var
˚˚ 

searchTerm
˚˚ 
=
˚˚  
searchTitle
˚˚! ,
.
˚˚, -
Trim
˚˚- 1
(
˚˚1 2
)
˚˚2 3
.
˚˚3 4
ToLower
˚˚4 ;
(
˚˚; <
)
˚˚< =
;
˚˚= >
query
¸¸ 
=
¸¸ 
query
¸¸ 
.
¸¸ 
Where
¸¸ #
(
¸¸# $
o
¸¸$ %
=>
¸¸& (
o
¸¸) *
.
¸¸* +
Title
¸¸+ 0
.
¸¸0 1
ToLower
¸¸1 8
(
¸¸8 9
)
¸¸9 :
.
¸¸: ;
Contains
¸¸; C
(
¸¸C D

searchTerm
¸¸D N
)
¸¸N O
||
¸¸P R
o
˝˝( )
.
˝˝) *
Description
˝˝* 5
.
˝˝5 6
ToLower
˝˝6 =
(
˝˝= >
)
˝˝> ?
.
˝˝? @
Contains
˝˝@ H
(
˝˝H I

searchTerm
˝˝I S
)
˝˝S T
)
˝˝T U
;
˝˝U V
}
˛˛ 
if
ÄÄ 
(
ÄÄ 
!
ÄÄ 
string
ÄÄ 
.
ÄÄ  
IsNullOrWhiteSpace
ÄÄ *
(
ÄÄ* +
status
ÄÄ+ 1
)
ÄÄ1 2
&&
ÄÄ3 5
Enum
ÄÄ6 :
.
ÄÄ: ;
TryParse
ÄÄ; C
<
ÄÄC D
ObjectiveStatus
ÄÄD S
>
ÄÄS T
(
ÄÄT U
status
ÄÄU [
,
ÄÄ[ \
true
ÄÄ] a
,
ÄÄa b
out
ÄÄc f
var
ÄÄg j

statusEnum
ÄÄk u
)
ÄÄu v
)
ÄÄv w
{
ÅÅ 
query
ÇÇ 
=
ÇÇ 
query
ÇÇ 
.
ÇÇ 
Where
ÇÇ #
(
ÇÇ# $
o
ÇÇ$ %
=>
ÇÇ& (
o
ÇÇ) *
.
ÇÇ* +
Status
ÇÇ+ 1
==
ÇÇ2 4

statusEnum
ÇÇ5 ?
)
ÇÇ? @
;
ÇÇ@ A
}
ÉÉ 
var
ÖÖ 

objectives
ÖÖ 
=
ÖÖ 
await
ÖÖ "
query
ÖÖ# (
.
ÜÜ 
OrderByDescending
ÜÜ "
(
ÜÜ" #
o
ÜÜ# $
=>
ÜÜ% '
o
ÜÜ( )
.
ÜÜ) *
	CreatedAt
ÜÜ* 3
)
ÜÜ3 4
.
áá 
Skip
áá 
(
áá 
(
áá 
page
áá 
-
áá 
$num
áá 
)
áá  
*
áá! "
pageSize
áá# +
)
áá+ ,
.
àà 
Take
àà 
(
àà 
pageSize
àà 
)
àà 
.
ââ 
ToListAsync
ââ 
(
ââ 
)
ââ 
;
ââ 
return
ãã 

objectives
ãã 
.
ãã 
Select
ãã $
(
ãã$ %
MapToObjectiveDTO
ãã% 6
)
ãã6 7
;
ãã7 8
}
åå 	
public
éé 
async
éé 
Task
éé 
<
éé 
int
éé 
>
éé -
GetFilteredObjectivesCountAsync
éé >
(
éé> ?
DateTime
èè 
?
èè 
	startDate
èè 
,
èè  
DateTime
èè! )
?
èè) *
endDate
èè+ 2
,
èè2 3
string
èè4 :
?
èè: ;
searchTitle
èè< G
,
èèG H
string
èèI O
?
èèO P
status
èèQ W
)
èèW X
{
êê 	
var
ëë 
query
ëë 
=
ëë 
_context
ëë  
.
ëë  !

Objectives
ëë! +
.
ëë+ ,
AsQueryable
ëë, 7
(
ëë7 8
)
ëë8 9
;
ëë9 :
if
ìì 
(
ìì 
	startDate
ìì 
.
ìì 
HasValue
ìì "
)
ìì" #
{
îî 
query
ïï 
=
ïï 
query
ïï 
.
ïï 
Where
ïï #
(
ïï# $
o
ïï$ %
=>
ïï& (
o
ïï) *
.
ïï* +
	StartDate
ïï+ 4
>=
ïï5 7
	startDate
ïï8 A
.
ïïA B
Value
ïïB G
)
ïïG H
;
ïïH I
}
ññ 
if
òò 
(
òò 
endDate
òò 
.
òò 
HasValue
òò  
)
òò  !
{
ôô 
query
öö 
=
öö 
query
öö 
.
öö 
Where
öö #
(
öö# $
o
öö$ %
=>
öö& (
o
öö) *
.
öö* +
EndDate
öö+ 2
<=
öö3 5
endDate
öö6 =
.
öö= >
Value
öö> C
)
ööC D
;
ööD E
}
õõ 
if
ùù 
(
ùù 
!
ùù 
string
ùù 
.
ùù  
IsNullOrWhiteSpace
ùù *
(
ùù* +
searchTitle
ùù+ 6
)
ùù6 7
)
ùù7 8
{
ûû 
var
üü 

searchTerm
üü 
=
üü  
searchTitle
üü! ,
.
üü, -
Trim
üü- 1
(
üü1 2
)
üü2 3
.
üü3 4
ToLower
üü4 ;
(
üü; <
)
üü< =
;
üü= >
query
†† 
=
†† 
query
†† 
.
†† 
Where
†† #
(
††# $
o
††$ %
=>
††& (
o
††) *
.
††* +
Title
††+ 0
.
††0 1
ToLower
††1 8
(
††8 9
)
††9 :
.
††: ;
Contains
††; C
(
††C D

searchTerm
††D N
)
††N O
||
††P R
o
°°( )
.
°°) *
Description
°°* 5
.
°°5 6
ToLower
°°6 =
(
°°= >
)
°°> ?
.
°°? @
Contains
°°@ H
(
°°H I

searchTerm
°°I S
)
°°S T
)
°°T U
;
°°U V
}
¢¢ 
if
§§ 
(
§§ 
!
§§ 
string
§§ 
.
§§  
IsNullOrWhiteSpace
§§ *
(
§§* +
status
§§+ 1
)
§§1 2
&&
§§3 5
Enum
§§6 :
.
§§: ;
TryParse
§§; C
<
§§C D
ObjectiveStatus
§§D S
>
§§S T
(
§§T U
status
§§U [
,
§§[ \
true
§§] a
,
§§a b
out
§§c f
var
§§g j

statusEnum
§§k u
)
§§u v
)
§§v w
{
•• 
query
¶¶ 
=
¶¶ 
query
¶¶ 
.
¶¶ 
Where
¶¶ #
(
¶¶# $
o
¶¶$ %
=>
¶¶& (
o
¶¶) *
.
¶¶* +
Status
¶¶+ 1
==
¶¶2 4

statusEnum
¶¶5 ?
)
¶¶? @
;
¶¶@ A
}
ßß 
return
©© 
await
©© 
query
©© 
.
©© 

CountAsync
©© )
(
©©) *
)
©©* +
;
©©+ ,
}
™™ 	
public
≠≠ 
async
≠≠ 
Task
≠≠ 
<
≠≠ 
IEnumerable
≠≠ %
<
≠≠% &
ObjectiveDTO
≠≠& 2
>
≠≠2 3
>
≠≠3 4@
2GetObjectivesPendingManagerCompletionApprovalAsync
≠≠5 g
(
≠≠g h
)
≠≠h i
{
ÆÆ 	
var
ØØ 
pendingObjectives
ØØ !
=
ØØ" #
await
ØØ$ )"
_objectiveRepository
ØØ* >
.
ØØ> ?4
&GetObjectivesPendingAdminApprovalAsync
ØØ? e
(
ØØe f
)
ØØf g
;
ØØg h
return
∞∞ 
pendingObjectives
∞∞ $
.
∞∞$ %
Select
∞∞% +
(
∞∞+ ,
MapToObjectiveDTO
∞∞, =
)
∞∞= >
;
∞∞> ?
}
±± 	
public
≥≥ 
async
≥≥ 
Task
≥≥ 
<
≥≥ 
bool
≥≥ 
>
≥≥ 4
&ApproveManagerObjectiveCompletionAsync
≥≥  F
(
≥≥F G
int
≥≥G J
objectiveId
≥≥K V
,
≥≥V W
int
≥≥X [
adminId
≥≥\ c
,
≥≥c d
bool
≥≥e i

isApproved
≥≥j t
,
≥≥t u
string
≥≥v |
approvalNotes≥≥} ä
)≥≥ä ã
{
¥¥ 	
if
∂∂ 
(
∂∂ 
objectiveId
∂∂ 
<=
∂∂ 
$num
∂∂  
)
∂∂  !
throw
∑∑ 
new
∑∑ 
ArgumentException
∑∑ +
(
∑∑+ ,
$str
∑∑, U
)
∑∑U V
;
∑∑V W
if
∏∏ 
(
∏∏ 
adminId
∏∏ 
<=
∏∏ 
$num
∏∏ 
)
∏∏ 
throw
ππ 
new
ππ 
ArgumentException
ππ +
(
ππ+ ,
$str
ππ, Q
)
ππQ R
;
ππR S
if
ªª 
(
ªª 
!
ªª 
string
ªª 
.
ªª 
IsNullOrEmpty
ªª %
(
ªª% &
approvalNotes
ªª& 3
)
ªª3 4
&&
ªª5 7
approvalNotes
ªª8 E
.
ªªE F
Length
ªªF L
>
ªªM N
$num
ªªO R
)
ªªR S
throw
ºº 
new
ºº 
ArgumentException
ºº +
(
ºº+ ,
$str
ºº, Z
)
ººZ [
;
ºº[ \
var
øø 
admin
øø 
=
øø 
await
øø 
_userRepository
øø -
.
øø- .
GetUserByIdAsync
øø. >
(
øø> ?
adminId
øø? F
)
øøF G
;
øøG H
if
¿¿ 
(
¿¿ 
admin
¿¿ 
==
¿¿ 
null
¿¿ 
||
¿¿  
!
¿¿! "
admin
¿¿" '
.
¿¿' (
IsActive
¿¿( 0
||
¿¿1 3
admin
¿¿4 9
.
¿¿9 :
Role
¿¿: >
!=
¿¿? A
Role
¿¿B F
.
¿¿F G
Admin
¿¿G L
)
¿¿L M
throw
¡¡ 
new
¡¡ 
ArgumentException
¡¡ +
(
¡¡+ ,
$str
¡¡, A
)
¡¡A B
;
¡¡B C
try
√√ 
{
ƒƒ 
var
≈≈ 
success
≈≈ 
=
≈≈ 
await
≈≈ #"
_objectiveRepository
≈≈$ 8
.
≈≈8 9-
ApproveObjectiveCompletionAsync
≈≈9 X
(
≈≈X Y
objectiveId
≈≈Y d
,
≈≈d e

isApproved
≈≈f p
,
≈≈p q
approvalNotes
≈≈r 
)≈≈ Ä
;≈≈Ä Å
if
«« 
(
«« 
success
«« 
)
«« 
{
»» 
var
…… 
	objective
…… !
=
……" #
await
……$ )"
_objectiveRepository
……* >
.
……> ?#
GetObjectiveByIdAsync
……? T
(
……T U
objectiveId
……U `
)
……` a
;
……a b
if
   
(
   
	objective
   !
?
  ! "
.
  " #

AssignedTo
  # -
!=
  . 0
null
  1 5
)
  5 6
{
ÀÀ 
try
ÕÕ 
{
ŒŒ 
await
œœ !
_emailService
œœ" /
.
œœ/ 0-
SendObjectiveApprovalEmailAsync
œœ0 O
(
œœO P
	objective
––  )
.
––) *

AssignedTo
––* 4
.
––4 5
Email
––5 :
,
––: ;
	objective
——  )
.
——) *

AssignedTo
——* 4
.
——4 5
FullName
——5 =
,
——= >
	objective
““  )
.
““) *
Title
““* /
,
““/ 0

isApproved
””  *
,
””* +
approvalNotes
‘‘  -
)
’’ 
;
’’ 
}
÷÷ 
catch
◊◊ 
(
◊◊ 
	Exception
◊◊ (
ex
◊◊) +
)
◊◊+ ,
{
ÿÿ 
Console
ŸŸ #
.
ŸŸ# $
	WriteLine
ŸŸ$ -
(
ŸŸ- .
$"
ŸŸ. 0
$str
ŸŸ0 Z
{
ŸŸZ [
ex
ŸŸ[ ]
.
ŸŸ] ^
Message
ŸŸ^ e
}
ŸŸe f
"
ŸŸf g
)
ŸŸg h
;
ŸŸh i
}
⁄⁄ 
}
€€ 
}
‹‹ 
return
ﬁﬁ 
success
ﬁﬁ 
;
ﬁﬁ 
}
ﬂﬂ 
catch
‡‡ 
(
‡‡ '
InvalidOperationException
‡‡ ,
)
‡‡, -
{
·· 
throw
‚‚ 
;
‚‚ 
}
„„ 
catch
‰‰ 
(
‰‰ 
	Exception
‰‰ 
ex
‰‰ 
)
‰‰  
{
ÂÂ 
throw
ÊÊ 
new
ÊÊ '
InvalidOperationException
ÊÊ 3
(
ÊÊ3 4
$"
ÊÊ4 6
$str
ÊÊ6 g
{
ÊÊg h
ex
ÊÊh j
.
ÊÊj k
Message
ÊÊk r
}
ÊÊr s
"
ÊÊs t
)
ÊÊt u
;
ÊÊu v
}
ÁÁ 
}
ËË 	
public
ÍÍ 
async
ÍÍ 
Task
ÍÍ 
<
ÍÍ 
IEnumerable
ÍÍ %
<
ÍÍ% &
ObjectiveDTO
ÍÍ& 2
>
ÍÍ2 3
>
ÍÍ3 41
#GetCompletedObjectivesForAdminAsync
ÍÍ5 X
(
ÍÍX Y
int
ÍÍY \
adminId
ÍÍ] d
)
ÍÍd e
{
ÎÎ 	
if
ÌÌ 
(
ÌÌ 
adminId
ÌÌ 
<=
ÌÌ 
$num
ÌÌ 
)
ÌÌ 
throw
ÓÓ 
new
ÓÓ 
ArgumentException
ÓÓ +
(
ÓÓ+ ,
$str
ÓÓ, Q
)
ÓÓQ R
;
ÓÓR S
var
 !
completedObjectives
 #
=
$ %
await
& +
_context
, 4
.
4 5

Objectives
5 ?
.
ÒÒ 
Include
ÒÒ 
(
ÒÒ 
o
ÒÒ 
=>
ÒÒ 
o
ÒÒ 
.
ÒÒ  
	CreatedBy
ÒÒ  )
)
ÒÒ) *
.
ÚÚ 
Include
ÚÚ 
(
ÚÚ 
o
ÚÚ 
=>
ÚÚ 
o
ÚÚ 
.
ÚÚ  

AssignedTo
ÚÚ  *
)
ÚÚ* +
.
ÛÛ 
Include
ÛÛ 
(
ÛÛ 
o
ÛÛ 
=>
ÛÛ 
o
ÛÛ 
.
ÛÛ  

KeyResults
ÛÛ  *
)
ÛÛ* +
.
ÙÙ 
ThenInclude
ÙÙ 
(
ÙÙ 
kr
ÙÙ 
=>
ÙÙ  "
kr
ÙÙ# %
.
ÙÙ% &

AssignedTo
ÙÙ& 0
)
ÙÙ0 1
.
ıı 
Where
ıı 
(
ıı 
o
ıı 
=>
ıı 
o
ıı 
.
ıı 
CreatedById
ıı )
==
ıı* ,
adminId
ıı- 4
&&
ıı5 7
o
ıı8 9
.
ıı9 :
IsAdminApproved
ıı: I
&&
ııJ L
o
ııM N
.
ııN O
Status
ııO U
==
ııV X
ObjectiveStatus
ııY h
.
ııh i
	Completed
ııi r
)
ıır s
.
ˆˆ 
OrderByDescending
ˆˆ "
(
ˆˆ" #
o
ˆˆ# $
=>
ˆˆ% '
o
ˆˆ( )
.
ˆˆ) *
	UpdatedAt
ˆˆ* 3
)
ˆˆ3 4
.
˜˜ 
ToListAsync
˜˜ 
(
˜˜ 
)
˜˜ 
;
˜˜ 
return
˘˘ !
completedObjectives
˘˘ &
.
˘˘& '
Select
˘˘' -
(
˘˘- .
MapToObjectiveDTO
˘˘. ?
)
˘˘? @
;
˘˘@ A
}
˙˙ 	
public
˝˝ 
async
˝˝ 
Task
˝˝ 
<
˝˝ 
bool
˝˝ 
>
˝˝ ;
-ApproveProgressUpdateWithObjectiveImpactAsync
˝˝  M
(
˝˝M N
int
˝˝N Q
progressUpdateId
˝˝R b
,
˝˝b c
int
˝˝d g
adminId
˝˝h o
,
˝˝o p
string
˝˝q w
?
˝˝w x
comments˝˝y Å
)˝˝Å Ç
{
˛˛ 	
if
ÄÄ 
(
ÄÄ 
progressUpdateId
ÄÄ  
<=
ÄÄ! #
$num
ÄÄ$ %
)
ÄÄ% &
throw
ÅÅ 
new
ÅÅ 
ArgumentException
ÅÅ +
(
ÅÅ+ ,
$str
ÅÅ, [
)
ÅÅ[ \
;
ÅÅ\ ]
if
ÇÇ 
(
ÇÇ 
adminId
ÇÇ 
<=
ÇÇ 
$num
ÇÇ 
)
ÇÇ 
throw
ÉÉ 
new
ÉÉ 
ArgumentException
ÉÉ +
(
ÉÉ+ ,
$str
ÉÉ, Q
)
ÉÉQ R
;
ÉÉR S
var
ÖÖ 
progressUpdate
ÖÖ 
=
ÖÖ  
await
ÖÖ! &'
_progressUpdateRepository
ÖÖ' @
.
ÖÖ@ A(
GetProgressUpdateByIdAsync
ÖÖA [
(
ÖÖ[ \
progressUpdateId
ÖÖ\ l
)
ÖÖl m
;
ÖÖm n
if
ÜÜ 
(
ÜÜ 
progressUpdate
ÜÜ 
==
ÜÜ !
null
ÜÜ" &
)
ÜÜ& '
throw
áá 
new
áá 
ArgumentException
áá +
(
áá+ ,
$str
áá, H
)
ááH I
;
ááI J
if
ââ 
(
ââ 
progressUpdate
ââ 
.
ââ 
Status
ââ %
!=
ââ& (
UpdateStatus
ââ) 5
.
ââ5 6
Pending
ââ6 =
)
ââ= >
throw
ää 
new
ää 
ArgumentException
ää +
(
ää+ ,
$str
ää, V
)
ääV W
;
ääW X
var
åå 
	keyResult
åå 
=
åå 
await
åå !"
_keyResultRepository
åå" 6
.
åå6 7#
GetKeyResultByIdAsync
åå7 L
(
ååL M
progressUpdate
ååM [
.
åå[ \
KeyResultId
åå\ g
)
ååg h
;
ååh i
if
çç 
(
çç 
	keyResult
çç 
==
çç 
null
çç !
)
çç! "
throw
éé 
new
éé 
ArgumentException
éé +
(
éé+ ,
$str
éé, N
)
ééN O
;
ééO P
try
êê 
{
ëë 
progressUpdate
ìì 
.
ìì 
Status
ìì %
=
ìì& '
UpdateStatus
ìì( 4
.
ìì4 5
Approved
ìì5 =
;
ìì= >
progressUpdate
îî 
.
îî 
ApprovedById
îî +
=
îî, -
adminId
îî. 5
;
îî5 6
progressUpdate
ïï 
.
ïï 
ApprovalDate
ïï +
=
ïï, -
DateTime
ïï. 6
.
ïï6 7
UtcNow
ïï7 =
;
ïï= >
if
óó 
(
óó 
!
óó 
string
óó 
.
óó 
IsNullOrEmpty
óó )
(
óó) *
comments
óó* 2
)
óó2 3
)
óó3 4
{
òò 
progressUpdate
ôô "
.
ôô" #
Comments
ôô# +
=
ôô, -
comments
ôô. 6
;
ôô6 7
}
öö 
var
ùù 
allUpdatesForKR
ùù #
=
ùù$ %
await
ùù& +'
_progressUpdateRepository
ùù, E
.
ùùE F0
"GetProgressUpdatesByKeyResultAsync
ùùF h
(
ùùh i
progressUpdate
ùùi w
.
ùùw x
KeyResultIdùùx É
)ùùÉ Ñ
;ùùÑ Ö
var
ûû 
approvedUpdates
ûû #
=
ûû$ %
allUpdatesForKR
ûû& 5
.
ûû5 6
Where
ûû6 ;
(
ûû; <
pu
ûû< >
=>
ûû? A
pu
ûûB D
.
ûûD E
Status
ûûE K
==
ûûL N
UpdateStatus
ûûO [
.
ûû[ \
Approved
ûû\ d
||
ûûe g
pu
ûûh j
.
ûûj k
ProgressUpdateId
ûûk {
==
ûû| ~
progressUpdateIdûû è
)ûûè ê
;ûûê ë
var
üü  
totalApprovedValue
üü &
=
üü' (
approvedUpdates
üü) 8
.
üü8 9
Sum
üü9 <
(
üü< =
pu
üü= ?
=>
üü@ B
pu
üüC E
.
üüE F
CurrentValue
üüF R
)
üüR S
;
üüS T
	keyResult
°° 
.
°° 
CurrentValue
°° &
=
°°' ( 
totalApprovedValue
°°) ;
;
°°; <
if
££ 
(
££ 
	keyResult
££ 
.
££ 
CurrentValue
££ *
>=
££+ -
	keyResult
££. 7
.
££7 8
TargetValue
££8 C
)
££C D
{
§§ 
	keyResult
•• 
.
•• 
Status
•• $
=
••% &
KRStatus
••' /
.
••/ 0
	Completed
••0 9
;
••9 :
}
¶¶ 
else
ßß 
if
ßß 
(
ßß 
	keyResult
ßß "
.
ßß" #
CurrentValue
ßß# /
>
ßß0 1
$num
ßß2 3
)
ßß3 4
{
®® 
	keyResult
©© 
.
©© 
Status
©© $
=
©©% &
KRStatus
©©' /
.
©©/ 0

InProgress
©©0 :
;
©©: ;
}
™™ 
var
≠≠ 
	objective
≠≠ 
=
≠≠ 
await
≠≠  %"
_objectiveRepository
≠≠& :
.
≠≠: ;#
GetObjectiveByIdAsync
≠≠; P
(
≠≠P Q
	keyResult
≠≠Q Z
.
≠≠Z [
ObjectiveId
≠≠[ f
)
≠≠f g
;
≠≠g h
if
ÆÆ 
(
ÆÆ 
	objective
ÆÆ 
!=
ÆÆ  
null
ÆÆ! %
)
ÆÆ% &
{
ØØ 
var
±± 
allKeyResults
±± %
=
±±& '
await
±±( -"
_keyResultRepository
±±. B
.
±±B C+
GetKeyResultsByObjectiveAsync
±±C `
(
±±` a
	objective
±±a j
.
±±j k
ObjectiveId
±±k v
)
±±v w
;
±±w x
var
≤≤ 
completedKRs
≤≤ $
=
≤≤% &
allKeyResults
≤≤' 4
.
≤≤4 5
Count
≤≤5 :
(
≤≤: ;
kr
≤≤; =
=>
≤≤> @
kr
≤≤A C
.
≤≤C D
Status
≤≤D J
==
≤≤K M
KRStatus
≤≤N V
.
≤≤V W
	Completed
≤≤W `
)
≤≤` a
;
≤≤a b
var
≥≥ 
objectiveProgress
≥≥ )
=
≥≥* +
allKeyResults
≥≥, 9
.
≥≥9 :
Any
≥≥: =
(
≥≥= >
)
≥≥> ?
?
≥≥@ A
(
≥≥B C
double
≥≥C I
)
≥≥I J
completedKRs
≥≥J V
/
≥≥W X
allKeyResults
≥≥Y f
.
≥≥f g
Count
≥≥g l
(
≥≥l m
)
≥≥m n
*
≥≥o p
$num
≥≥q t
:
≥≥u v
$num
≥≥w x
;
≥≥x y
if
∂∂ 
(
∂∂ 
objectiveProgress
∂∂ )
>=
∂∂* ,
$num
∂∂- 0
)
∂∂0 1
{
∑∑ 
	objective
∏∏ !
.
∏∏! "
Status
∏∏" (
=
∏∏) *
ObjectiveStatus
∏∏+ :
.
∏∏: ;
Active
∏∏; A
;
∏∏A B
}
ππ 
else
∫∫ 
if
∫∫ 
(
∫∫ 
objectiveProgress
∫∫ .
>
∫∫/ 0
$num
∫∫1 2
)
∫∫2 3
{
ªª 
	objective
ºº !
.
ºº! "
Status
ºº" (
=
ºº) *
ObjectiveStatus
ºº+ :
.
ºº: ;
Active
ºº; A
;
ººA B
}
ΩΩ 
await
øø "
_objectiveRepository
øø .
.
øø. /"
UpdateObjectiveAsync
øø/ C
(
øøC D
	objective
øøD M
)
øøM N
;
øøN O
}
¿¿ 
await
¬¬ '
_progressUpdateRepository
¬¬ /
.
¬¬/ 0'
UpdateProgressUpdateAsync
¬¬0 I
(
¬¬I J
progressUpdate
¬¬J X
)
¬¬X Y
;
¬¬Y Z
await
√√ "
_keyResultRepository
√√ *
.
√√* +"
UpdateKeyResultAsync
√√+ ?
(
√√? @
	keyResult
√√@ I
)
√√I J
;
√√J K
try
∆∆ 
{
«« 
await
»» "
_notificationService
»» .
.
»». //
!NotifyProgressUpdateApprovalAsync
»»/ P
(
»»P Q
progressUpdateId
»»Q a
,
»»a b
progressUpdate
»»c q
.
»»q r
UpdatedById
»»r }
,
»»} ~
true»» É
)»»É Ñ
;»»Ñ Ö
}
…… 
catch
   
(
   
	Exception
    
ex
  ! #
)
  # $
{
ÀÀ 
Console
ÃÃ 
.
ÃÃ 
	WriteLine
ÃÃ %
(
ÃÃ% &
$"
ÃÃ& (
$str
ÃÃ( W
{
ÃÃW X
ex
ÃÃX Z
.
ÃÃZ [
Message
ÃÃ[ b
}
ÃÃb c
"
ÃÃc d
)
ÃÃd e
;
ÃÃe f
}
ÕÕ 
return
œœ 
true
œœ 
;
œœ 
}
–– 
catch
—— 
(
—— 
	Exception
—— 
ex
—— 
)
——  
{
““ 
throw
”” 
new
”” '
InvalidOperationException
”” 3
(
””3 4
$"
””4 6
$str
””6 Y
{
””Y Z
ex
””Z \
.
””\ ]
Message
””] d
}
””d e
"
””e f
)
””f g
;
””g h
}
‘‘ 
}
’’ 	
public
◊◊ 
async
◊◊ 
Task
◊◊ 
<
◊◊ 
IEnumerable
◊◊ %
<
◊◊% &
ObjectiveDTO
◊◊& 2
>
◊◊2 3
>
◊◊3 4>
0GetObjectivesRequiringAdminProgressApprovalAsync
◊◊5 e
(
◊◊e f
int
◊◊f i
adminId
◊◊j q
)
◊◊q r
{
ÿÿ 	
if
⁄⁄ 
(
⁄⁄ 
adminId
⁄⁄ 
<=
⁄⁄ 
$num
⁄⁄ 
)
⁄⁄ 
throw
€€ 
new
€€ 
ArgumentException
€€ +
(
€€+ ,
$str
€€, Q
)
€€Q R
;
€€R S
var
ﬁﬁ +
objectivesWithPendingProgress
ﬁﬁ -
=
ﬁﬁ. /
await
ﬁﬁ0 5
_context
ﬁﬁ6 >
.
ﬁﬁ> ?

Objectives
ﬁﬁ? I
.
ﬂﬂ 
Include
ﬂﬂ 
(
ﬂﬂ 
o
ﬂﬂ 
=>
ﬂﬂ 
o
ﬂﬂ 
.
ﬂﬂ  
	CreatedBy
ﬂﬂ  )
)
ﬂﬂ) *
.
‡‡ 
Include
‡‡ 
(
‡‡ 
o
‡‡ 
=>
‡‡ 
o
‡‡ 
.
‡‡  

AssignedTo
‡‡  *
)
‡‡* +
.
·· 
Include
·· 
(
·· 
o
·· 
=>
·· 
o
·· 
.
··  

KeyResults
··  *
)
··* +
.
‚‚ 
ThenInclude
‚‚ 
(
‚‚ 
kr
‚‚ 
=>
‚‚  "
kr
‚‚# %
.
‚‚% &
ProgressUpdates
‚‚& 5
)
‚‚5 6
.
„„ 
Where
„„ 
(
„„ 
o
„„ 
=>
„„ 
o
„„ 
.
„„ 
CreatedById
„„ )
==
„„* ,
adminId
„„- 4
&&
„„5 7
o
‰‰ 
.
‰‰ 

KeyResults
‰‰ '
.
‰‰' (
Any
‰‰( +
(
‰‰+ ,
kr
‰‰, .
=>
‰‰/ 1
kr
‰‰2 4
.
‰‰4 5
ProgressUpdates
‰‰5 D
.
‰‰D E
Any
‰‰E H
(
‰‰H I
pu
‰‰I K
=>
‰‰L N
pu
‰‰O Q
.
‰‰Q R
Status
‰‰R X
==
‰‰Y [
UpdateStatus
‰‰\ h
.
‰‰h i
Pending
‰‰i p
)
‰‰p q
)
‰‰q r
)
‰‰r s
.
ÂÂ 
OrderByDescending
ÂÂ "
(
ÂÂ" #
o
ÂÂ# $
=>
ÂÂ% '
o
ÂÂ( )
.
ÂÂ) *
	UpdatedAt
ÂÂ* 3
)
ÂÂ3 4
.
ÊÊ 
ToListAsync
ÊÊ 
(
ÊÊ 
)
ÊÊ 
;
ÊÊ 
return
ËË +
objectivesWithPendingProgress
ËË 0
.
ËË0 1
Select
ËË1 7
(
ËË7 8
MapToObjectiveDTO
ËË8 I
)
ËËI J
;
ËËJ K
}
ÈÈ 	
private
ÏÏ 
static
ÏÏ 
string
ÏÏ '
GenerateTemporaryPassword
ÏÏ 7
(
ÏÏ7 8
)
ÏÏ8 9
{
ÌÌ 	
var
ÓÓ 
random
ÓÓ 
=
ÓÓ 
new
ÓÓ 
Random
ÓÓ #
(
ÓÓ# $
)
ÓÓ$ %
;
ÓÓ% &
return
ÔÔ 
random
ÔÔ 
.
ÔÔ 
Next
ÔÔ 
(
ÔÔ 
$num
ÔÔ %
,
ÔÔ% &
$num
ÔÔ' -
)
ÔÔ- .
.
ÔÔ. /
ToString
ÔÔ/ 7
(
ÔÔ7 8
)
ÔÔ8 9
;
ÔÔ9 :
}
 	
private
ÚÚ 
UserDTO
ÚÚ 
MapToUserDTO
ÚÚ $
(
ÚÚ$ %
User
ÚÚ% )
user
ÚÚ* .
)
ÚÚ. /
{
ÛÛ 	
return
ÙÙ 
new
ÙÙ 
UserDTO
ÙÙ 
{
ıı 
UserId
ˆˆ 
=
ˆˆ 
user
ˆˆ 
.
ˆˆ 
UserId
ˆˆ $
,
ˆˆ$ %
FullName
˜˜ 
=
˜˜ 
user
˜˜ 
.
˜˜  
FullName
˜˜  (
,
˜˜( )
Email
¯¯ 
=
¯¯ 
user
¯¯ 
.
¯¯ 
Email
¯¯ "
,
¯¯" #
Role
˘˘ 
=
˘˘ 
user
˘˘ 
.
˘˘ 
Role
˘˘  
.
˘˘  !
ToString
˘˘! )
(
˘˘) *
)
˘˘* +
,
˘˘+ ,
IsActive
˙˙ 
=
˙˙ 
user
˙˙ 
.
˙˙  
IsActive
˙˙  (
,
˙˙( )!
IsTemporaryPassword
˚˚ #
=
˚˚$ %
user
˚˚& *
.
˚˚* +!
IsTemporaryPassword
˚˚+ >
,
˚˚> ?
DepartmentName
¸¸ 
=
¸¸  
user
¸¸! %
.
¸¸% &

Department
¸¸& 0
?
¸¸0 1
.
¸¸1 2
Name
¸¸2 6
,
¸¸6 7
DesignationTitle
˝˝  
=
˝˝! "
user
˝˝# '
.
˝˝' (
Designation
˝˝( 3
?
˝˝3 4
.
˝˝4 5
Title
˝˝5 :
,
˝˝: ;
	CreatedAt
˛˛ 
=
˛˛ 
user
˛˛  
.
˛˛  !
	CreatedAt
˛˛! *
}
ˇˇ 
;
ˇˇ 
}
ÄÄ 	
private
ÉÉ 
static
ÉÉ 
ObjectiveDTO
ÉÉ #
MapToObjectiveDTO
ÉÉ$ 5
(
ÉÉ5 6
	Objective
ÉÉ6 ?
	objective
ÉÉ@ I
)
ÉÉI J
{
ÑÑ 	
return
ÖÖ 
new
ÖÖ 
ObjectiveDTO
ÖÖ #
{
ÜÜ 
ObjectiveId
áá 
=
áá 
	objective
áá '
.
áá' (
ObjectiveId
áá( 3
,
áá3 4
Title
àà 
=
àà 
	objective
àà !
.
àà! "
Title
àà" '
??
àà( *
$str
àà+ 5
,
àà5 6
Description
ââ 
=
ââ 
	objective
ââ '
.
ââ' (
Description
ââ( 3
??
ââ4 6
$str
ââ7 9
,
ââ9 :
Priority
ää 
=
ää 
	objective
ää $
.
ää$ %
Priority
ää% -
.
ää- .
ToString
ää. 6
(
ää6 7
)
ää7 8
,
ää8 9
	StartDate
ãã 
=
ãã 
	objective
ãã %
.
ãã% &
	StartDate
ãã& /
,
ãã/ 0
EndDate
åå 
=
åå 
	objective
åå #
.
åå# $
EndDate
åå$ +
,
åå+ ,
	CreatedBy
çç 
=
çç 
	objective
çç %
.
çç% &
	CreatedBy
çç& /
?
çç/ 0
.
çç0 1
FullName
çç1 9
??
çç: <
$str
çç= F
,
ççF G

AssignedTo
éé 
=
éé 
	objective
éé &
.
éé& '

AssignedTo
éé' 1
?
éé1 2
.
éé2 3
FullName
éé3 ;
??
éé< >
$str
éé? H
,
ééH I
Status
èè 
=
èè 
	objective
èè "
.
èè" #
Status
èè# )
.
èè) *
ToString
èè* 2
(
èè2 3
)
èè3 4
,
èè4 5 
IsManagerCompleted
êê "
=
êê# $
	objective
êê% .
.
êê. / 
IsManagerCompleted
êê/ A
,
êêA B
IsAdminApproved
ëë 
=
ëë  !
	objective
ëë" +
.
ëë+ ,
IsAdminApproved
ëë, ;
,
ëë; <
	CreatedAt
íí 
=
íí 
	objective
íí %
.
íí% &
	CreatedAt
íí& /
,
íí/ 0

KeyResults
ìì 
=
ìì 
(
ìì 
	objective
ìì '
.
ìì' (

KeyResults
ìì( 2
??
ìì3 5
new
ìì6 9
List
ìì: >
<
ìì> ?
	KeyResult
ìì? H
>
ììH I
(
ììI J
)
ììJ K
)
ììK L
.
îî 
Select
îî 
(
îî 
kr
îî 
=>
îî !
new
îî" %
KeyResultDTO
îî& 2
{
ïï 
KeyResultId
ññ #
=
ññ$ %
kr
ññ& (
.
ññ( )
KeyResultId
ññ) 4
,
ññ4 5
ObjectiveId
óó #
=
óó$ %
kr
óó& (
.
óó( )
ObjectiveId
óó) 4
,
óó4 5
Title
òò 
=
òò 
kr
òò  "
.
òò" #
Title
òò# (
??
òò) +
$str
òò, 6
,
òò6 7

TargetType
ôô "
=
ôô# $
kr
ôô% '
.
ôô' (

TargetType
ôô( 2
.
ôô2 3
ToString
ôô3 ;
(
ôô; <
)
ôô< =
,
ôô= >
TargetValue
öö #
=
öö$ %
kr
öö& (
.
öö( )
TargetValue
öö) 4
,
öö4 5
CurrentValue
õõ $
=
õõ% &
kr
õõ' )
.
õõ) *
CurrentValue
õõ* 6
,
õõ6 7

AssignedTo
úú "
=
úú# $
kr
úú% '
.
úú' (

AssignedTo
úú( 2
?
úú2 3
.
úú3 4
FullName
úú4 <
??
úú= ?
$str
úú@ I
,
úúI J
Status
ùù 
=
ùù  
kr
ùù! #
.
ùù# $
Status
ùù$ *
.
ùù* +
ToString
ùù+ 3
(
ùù3 4
)
ùù4 5
,
ùù5 6
	CreatedAt
ûû !
=
ûû" #
kr
ûû$ &
.
ûû& '
	CreatedAt
ûû' 0
}
üü 
)
üü 
.
üü 
ToList
üü 
(
üü 
)
üü 
}
†† 
;
†† 
}
°° 	
private
££ 
static
££ 
double
££ *
CalculateObjectiveCompletion
££ :
(
££: ;
	Objective
££; D
	objective
££E N
)
££N O
{
§§ 	
if
•• 
(
•• 
	objective
•• 
?
•• 
.
•• 

KeyResults
•• %
==
••& (
null
••) -
||
••. 0
!
••1 2
	objective
••2 ;
.
••; <

KeyResults
••< F
.
••F G
Any
••G J
(
••J K
)
••K L
)
••L M
return
¶¶ 
$num
¶¶ 
;
¶¶ 
var
®® 
completedKRs
®® 
=
®® 
	objective
®® (
.
®®( )

KeyResults
®®) 3
.
®®3 4
Count
®®4 9
(
®®9 :
kr
®®: <
=>
®®= ?
kr
®®@ B
.
®®B C
Status
®®C I
==
®®J L
KRStatus
®®M U
.
®®U V
	Completed
®®V _
)
®®_ `
;
®®` a
return
©© 
(
©© 
double
©© 
)
©© 
completedKRs
©© '
/
©©( )
	objective
©©* 3
.
©©3 4

KeyResults
©©4 >
.
©©> ?
Count
©©? D
*
©©E F
$num
©©G J
;
©©J K
}
™™ 	
}
´´ 
}¨¨ ÙZ
YD:\Training\Micro Project\MicroProject\OKRManagementSystem\Repositories\UserRepository.cs
	namespace 	
OKRManagementSystem
 
. 
Repositories *
{ 
public 

class 
UserRepository 
:  !
IUserRepository" 1
{		 
private

 
readonly

  
ApplicationDbContext

 -
_context

. 6
;

6 7
public 
UserRepository 
(  
ApplicationDbContext 2
context3 :
): ;
{ 	
_context 
= 
context 
; 
} 	
public 
async 
Task 
< 
IEnumerable %
<% &
User& *
>* +
>+ ,
GetAllUsersAsync- =
(= >
)> ?
{ 	
return 
await 
_context !
.! "
Users" '
. 
Include 
( 
u 
=> 
u 
.  

Department  *
)* +
. 
Include 
( 
u 
=> 
u 
.  
Designation  +
)+ ,
. 
Where 
( 
u 
=> 
u 
. 
IsActive &
)& '
. 
OrderByDescending "
(" #
u# $
=>% '
u( )
.) *
	CreatedAt* 3
)3 4
. 
ToListAsync 
( 
) 
; 
} 	
public 
async 
Task 
< 
User 
? 
>  
GetUserByIdAsync! 1
(1 2
int2 5
id6 8
,8 9
bool: >
includeInactive? N
=O P
falseQ V
)V W
{ 

IQueryable 
< 
User 
> 
query 
= 
_context %
.% &
Users& +
. 	
Include	 
( 
u 
=> 
u 
. 

Department "
)" #
. 	
Include	 
( 
u 
=> 
u 
. 
Designation #
)# $
;$ %
if!! 
(!! 
!!! 	
includeInactive!!	 
)!! 
{"" 
query## 
=## 
query## 
.## 
Where## 
(## 
u## 
=>##  
u##! "
.##" #
IsActive### +
)##+ ,
;##, -
}$$ 
return&& 

await&& 
query&& 
.&& 
FirstOrDefaultAsync&& *
(&&* +
u&&+ ,
=>&&- /
u&&0 1
.&&1 2
UserId&&2 8
==&&9 ;
id&&< >
)&&> ?
;&&? @
}'' 
public** 
async** 
Task** 
<** 
User** 
?** 
>**  
GetUserByEmailAsync**! 4
(**4 5
string**5 ;
email**< A
)**A B
{++ 	
return,, 
await,, 
_context,, !
.,,! "
Users,," '
.-- 
Include-- 
(-- 
u-- 
=>-- 
u-- 
.--  

Department--  *
)--* +
... 
Include.. 
(.. 
u.. 
=>.. 
u.. 
...  
Designation..  +
)..+ ,
.// 
FirstOrDefaultAsync// $
(//$ %
u//% &
=>//' )
u//* +
.//+ ,
Email//, 1
==//2 4
email//5 :
.//: ;
ToLower//; B
(//B C
)//C D
&&//E G
u//H I
.//I J
IsActive//J R
)//R S
;//S T
}00 	
public22 
async22 
Task22 
<22 
IEnumerable22 %
<22% &
User22& *
>22* +
>22+ ,
GetUsersByRoleAsync22- @
(22@ A
Role22A E
role22F J
)22J K
{33 	
return44 
await44 
_context44 !
.44! "
Users44" '
.55 
Include55 
(55 
u55 
=>55 
u55 
.55  

Department55  *
)55* +
.66 
Include66 
(66 
u66 
=>66 
u66 
.66  
Designation66  +
)66+ ,
.77 
Where77 
(77 
u77 
=>77 
u77 
.77 
Role77 "
==77# %
role77& *
&&77+ -
u77. /
.77/ 0
IsActive770 8
)778 9
.88 
OrderBy88 
(88 
u88 
=>88 
u88 
.88  
FullName88  (
)88( )
.99 
ToListAsync99 
(99 
)99 
;99 
}:: 	
public<< 
async<< 
Task<< 
<<< 
User<< 
><< 
CreateUserAsync<<  /
(<</ 0
User<<0 4
user<<5 9
)<<9 :
{== 	
user>> 
.>> 
	CreatedAt>> 
=>> 
DateTime>> %
.>>% &
UtcNow>>& ,
;>>, -
user?? 
.?? 
	UpdatedAt?? 
=?? 
DateTime?? %
.??% &
UtcNow??& ,
;??, -
user@@ 
.@@ 
IsActive@@ 
=@@ 
true@@  
;@@  !
_contextBB 
.BB 
UsersBB 
.BB 
AddBB 
(BB 
userBB #
)BB# $
;BB$ %
awaitCC 
_contextCC 
.CC 
SaveChangesAsyncCC +
(CC+ ,
)CC, -
;CC- .
returnEE 
awaitEE -
!GetUserByIdIncludingInactiveAsyncEE :
(EE: ;
userEE; ?
.EE? @
UserIdEE@ F
)EEF G
??EEH J
userEEK O
;EEO P
}FF 	
publicHH 
asyncHH 
TaskHH 
<HH 
UserHH 
>HH 
UpdateUserAsyncHH  /
(HH/ 0
UserHH0 4
userHH5 9
)HH9 :
{II 	
userJJ 
.JJ 
	UpdatedAtJJ 
=JJ 
DateTimeJJ %
.JJ% &
UtcNowJJ& ,
;JJ, -
_contextKK 
.KK 
UsersKK 
.KK 
UpdateKK !
(KK! "
userKK" &
)KK& '
;KK' (
awaitLL 
_contextLL 
.LL 
SaveChangesAsyncLL +
(LL+ ,
)LL, -
;LL- .
returnNN 
awaitNN -
!GetUserByIdIncludingInactiveAsyncNN :
(NN: ;
userNN; ?
.NN? @
UserIdNN@ F
)NNF G
??NNH J
userNNK O
;NNO P
}OO 	
publicRR 
asyncRR 
TaskRR 
<RR 
boolRR 
>RR 
DeleteUserAsyncRR  /
(RR/ 0
intRR0 3
idRR4 6
)RR6 7
{SS 	
tryTT 
{UU 
varVV 
userVV 
=VV 
awaitVV  
_contextVV! )
.VV) *
UsersVV* /
.VV/ 0
	FindAsyncVV0 9
(VV9 :
idVV: <
)VV< =
;VV= >
ifWW 
(WW 
userWW 
==WW 
nullWW  
)WW  !
returnWW" (
falseWW) .
;WW. /
userZZ 
.ZZ 
IsActiveZZ 
=ZZ 
falseZZ  %
;ZZ% &
user[[ 
.[[ 
	UpdatedAt[[ 
=[[  
DateTime[[! )
.[[) *
UtcNow[[* 0
;[[0 1
await]] 
_context]] 
.]] 
SaveChangesAsync]] /
(]]/ 0
)]]0 1
;]]1 2
return^^ 
true^^ 
;^^ 
}__ 
catch`` 
(`` 
	Exception`` 
)`` 
{aa 
returnbb 
falsebb 
;bb 
}cc 
}dd 	
privategg 
asyncgg 
Taskgg 
<gg 
Usergg 
?gg  
>gg  !-
!GetUserByIdIncludingInactiveAsyncgg" C
(ggC D
intggD G
idggH J
)ggJ K
{hh 	
returnii 
awaitii 
_contextii !
.ii! "
Usersii" '
.jj 
Includejj 
(jj 
ujj 
=>jj 
ujj 
.jj  

Departmentjj  *
)jj* +
.kk 
Includekk 
(kk 
ukk 
=>kk 
ukk 
.kk  
Designationkk  +
)kk+ ,
.ll 
FirstOrDefaultAsyncll $
(ll$ %
ull% &
=>ll' )
ull* +
.ll+ ,
UserIdll, 2
==ll3 5
idll6 8
)ll8 9
;ll9 :
}mm 	
publicpp 
asyncpp 
Taskpp 
<pp 
IEnumerablepp %
<pp% &
Userpp& *
>pp* +
>pp+ ,-
!GetAllUsersIncludingInactiveAsyncpp- N
(ppN O
)ppO P
{qq 	
returnrr 
awaitrr 
_contextrr !
.rr! "
Usersrr" '
.ss 
Includess 
(ss 
uss 
=>ss 
uss 
.ss  

Departmentss  *
)ss* +
.tt 
Includett 
(tt 
utt 
=>tt 
utt 
.tt  
Designationtt  +
)tt+ ,
.uu 
OrderByDescendinguu "
(uu" #
uuu# $
=>uu% '
uuu( )
.uu) *
	CreatedAtuu* 3
)uu3 4
.vv 
ToListAsyncvv 
(vv 
)vv 
;vv 
}ww 	
publiczz 
asynczz 
Taskzz 
<zz 
boolzz 
>zz 
ReactivateUserAsynczz  3
(zz3 4
intzz4 7
idzz8 :
)zz: ;
{{{ 	
try|| 
{}} 
var~~ 
user~~ 
=~~ 
await~~  
_context~~! )
.~~) *
Users~~* /
.~~/ 0
	FindAsync~~0 9
(~~9 :
id~~: <
)~~< =
;~~= >
if 
( 
user 
== 
null  
)  !
return" (
false) .
;. /
user
ÅÅ 
.
ÅÅ 
IsActive
ÅÅ 
=
ÅÅ 
true
ÅÅ  $
;
ÅÅ$ %
user
ÇÇ 
.
ÇÇ 
	UpdatedAt
ÇÇ 
=
ÇÇ  
DateTime
ÇÇ! )
.
ÇÇ) *
UtcNow
ÇÇ* 0
;
ÇÇ0 1
await
ÑÑ 
_context
ÑÑ 
.
ÑÑ 
SaveChangesAsync
ÑÑ /
(
ÑÑ/ 0
)
ÑÑ0 1
;
ÑÑ1 2
return
ÖÖ 
true
ÖÖ 
;
ÖÖ 
}
ÜÜ 
catch
áá 
(
áá 
	Exception
áá 
)
áá 
{
àà 
return
ââ 
false
ââ 
;
ââ 
}
ää 
}
ãã 	
}
åå 
}çç àT
cD:\Training\Micro Project\MicroProject\OKRManagementSystem\Repositories\ProgressUpdateRepository.cs
	namespace 	
OKRManagementSystem
 
. 
Repositories *
{ 
public 

class $
ProgressUpdateRepository )
:* +%
IProgressUpdateRepository, E
{		 
private

 
readonly

  
ApplicationDbContext

 -
_context

. 6
;

6 7
public $
ProgressUpdateRepository '
(' ( 
ApplicationDbContext( <
context= D
)D E
{ 	
_context 
= 
context 
; 
} 	
public 
async 
Task 
< 
IEnumerable %
<% &
ProgressUpdate& 4
>4 5
>5 6&
GetAllProgressUpdatesAsync7 Q
(Q R
)R S
{ 	
return 
await 
_context !
.! "
ProgressUpdates" 1
. 
Include 
( 
pu 
=> 
pu !
.! "
	KeyResult" +
)+ ,
. 
Include 
( 
pu 
=> 
pu !
.! "
	UpdatedBy" +
)+ ,
. 
Include 
( 
pu 
=> 
pu !
.! "

ApprovedBy" ,
), -
. 
OrderByDescending "
(" #
pu# %
=>& (
pu) +
.+ ,

UpdateDate, 6
)6 7
. 
ToListAsync 
( 
) 
; 
} 	
public 
async 
Task 
< 
ProgressUpdate (
?( )
>) *&
GetProgressUpdateByIdAsync+ E
(E F
intF I
idJ L
)L M
{ 	
return 
await 
_context !
.! "
ProgressUpdates" 1
. 
Include 
( 
pu 
=> 
pu !
.! "
	UpdatedBy" +
)+ ,
. 
Include 
( 
pu 
=> 
pu !
.! "

ApprovedBy" ,
), -
.   
Include   
(   
pu   
=>   
pu   !
.  ! "
	KeyResult  " +
)  + ,
.!! 
ThenInclude!!  
(!!  !
kr!!! #
=>!!$ &
kr!!' )
.!!) *

AssignedTo!!* 4
)!!4 5
."" 
Include"" 
("" 
pu"" 
=>"" 
pu"" !
.""! "
	KeyResult""" +
)""+ ,
.## 
ThenInclude##  
(##  !
kr##! #
=>##$ &
kr##' )
.##) *
	Objective##* 3
)##3 4
.$$ 
ThenInclude$$ $
($$$ %
o$$% &
=>$$' )
o$$* +
.$$+ ,

AssignedTo$$, 6
)$$6 7
.%% 
FirstOrDefaultAsync%% $
(%%$ %
pu%%% '
=>%%( *
pu%%+ -
.%%- .
ProgressUpdateId%%. >
==%%? A
id%%B D
)%%D E
;%%E F
}&& 	
public(( 
async(( 
Task(( 
<(( 
IEnumerable(( %
<((% &
ProgressUpdate((& 4
>((4 5
>((5 6.
"GetProgressUpdatesByKeyResultAsync((7 Y
(((Y Z
int((Z ]
keyResultId((^ i
)((i j
{)) 	
return** 
await** 
_context** !
.**! "
ProgressUpdates**" 1
.++ 
Include++ 
(++ 
pu++ 
=>++ 
pu++ !
.++! "
	UpdatedBy++" +
)+++ ,
.,, 
Include,, 
(,, 
pu,, 
=>,, 
pu,, !
.,,! "

ApprovedBy,," ,
),,, -
.-- 
Where-- 
(-- 
pu-- 
=>-- 
pu-- 
.--  
KeyResultId--  +
==--, .
keyResultId--/ :
)--: ;
... 
OrderByDescending.. "
(.." #
pu..# %
=>..& (
pu..) +
...+ ,

UpdateDate.., 6
)..6 7
.// 
ToListAsync// 
(// 
)// 
;// 
}00 	
public22 
async22 
Task22 
<22 
IEnumerable22 $
<22$ %
ProgressUpdate22% 3
>223 4
>224 5)
GetProgressUpdatesByUserAsync226 S
(22S T
int22T W
userId22X ^
)22^ _
{33 	
return44 
await44 
_context44 !
.44! "
ProgressUpdates44" 1
.55 
Include55 
(55 
pu55 
=>55 
pu55 !
.55! "
	UpdatedBy55" +
)55+ ,
.66 
Include66 
(66 
pu66 
=>66 
pu66 !
.66! "

ApprovedBy66" ,
)66, -
.77 
Include77 
(77 
pu77 
=>77 
pu77 !
.77! "
	KeyResult77" +
)77+ ,
.88 
ThenInclude88  
(88  !
kr88! #
=>88$ &
kr88' )
.88) *

AssignedTo88* 4
)884 5
.99 
Where99 
(99 
pu99 
=>99 
pu99 
.99  
UpdatedById99  +
==99, .
userId99/ 5
)995 6
.:: 
OrderByDescending:: "
(::" #
pu::# %
=>::& (
pu::) +
.::+ ,

UpdateDate::, 6
)::6 7
.;; 
ToListAsync;; 
(;; 
);; 
;;; 
}<< 	
public??	 
async?? 
Task?? 
<?? 
IEnumerable?? &
<??& '
ProgressUpdate??' 5
>??5 6
>??6 7.
"GetPendingApprovalsForManagerAsync??8 Z
(??Z [
int??[ ^
	managerId??_ h
)??h i
{@@ 	
returnAA 
awaitAA 
_contextAA !
.AA! "
ProgressUpdatesAA" 1
.BB 
IncludeBB 
(BB 
puBB 
=>BB 
puBB !
.BB! "
	UpdatedByBB" +
)BB+ ,
.CC 
IncludeCC 
(CC 
puCC 
=>CC 
puCC !
.CC! "
	KeyResultCC" +
)CC+ ,
.DD 
ThenIncludeDD  
(DD  !
krDD! #
=>DD$ &
krDD' )
.DD) *
	ObjectiveDD* 3
)DD3 4
.EE 
ThenIncludeEE $
(EE$ %
oEE% &
=>EE' )
oEE* +
.EE+ ,

AssignedToEE, 6
)EE6 7
.FF 
WhereFF 
(FF 
puFF 
=>FF 
puFF 
.FF  
StatusFF  &
==FF' )
UpdateStatusFF* 6
.FF6 7
PendingFF7 >
&&FF? A
puGG 
.GG 
	KeyResultGG '
.GG' (
	ObjectiveGG( 1
.GG1 2
AssignedToIdGG2 >
==GG? A
	managerIdGGB K
)GGK L
.HH 
OrderByDescendingHH "
(HH" #
puHH# %
=>HH& (
puHH) +
.HH+ ,

UpdateDateHH, 6
)HH6 7
.II 
ToListAsyncII 
(II 
)II 
;II 
}JJ 	
publicLL 
asyncLL 
TaskLL 
<LL 
ProgressUpdateLL (
>LL( )%
CreateProgressUpdateAsyncLL* C
(LLC D
ProgressUpdateLLD R
progressUpdateLLS a
)LLa b
{MM 	
progressUpdateOO 
.OO 

UpdateDateOO %
=OO& '
DateTimeOO( 0
.OO0 1
UtcNowOO1 7
;OO7 8
progressUpdatePP 
.PP 
StatusPP !
=PP" #
UpdateStatusPP$ 0
.PP0 1
PendingPP1 8
;PP8 9
_contextRR 
.RR 
ProgressUpdatesRR $
.RR$ %
AddRR% (
(RR( )
progressUpdateRR) 7
)RR7 8
;RR8 9
awaitSS 
_contextSS 
.SS 
SaveChangesAsyncSS +
(SS+ ,
)SS, -
;SS- .
returnVV 
awaitVV &
GetProgressUpdateByIdAsyncVV 3
(VV3 4
progressUpdateVV4 B
.VVB C
ProgressUpdateIdVVC S
)VVS T
??VVU W
progressUpdateVVX f
;VVf g
}WW 	
publicYY 
asyncYY 
TaskYY 
<YY 
ProgressUpdateYY (
>YY( )%
UpdateProgressUpdateAsyncYY* C
(YYC D
ProgressUpdateYYD R
progressUpdateYYS a
)YYa b
{ZZ 	
_context[[ 
.[[ 
ProgressUpdates[[ $
.[[$ %
Update[[% +
([[+ ,
progressUpdate[[, :
)[[: ;
;[[; <
await\\ 
_context\\ 
.\\ 
SaveChangesAsync\\ +
(\\+ ,
)\\, -
;\\- .
return]] 
await]] &
GetProgressUpdateByIdAsync]] 3
(]]3 4
progressUpdate]]4 B
.]]B C
ProgressUpdateId]]C S
)]]S T
??]]U W
progressUpdate]]X f
;]]f g
}^^ 	
public`` 
async`` 
Task`` 
<`` 
bool`` 
>`` %
DeleteProgressUpdateAsync``  9
(``9 :
int``: =
id``> @
)``@ A
{aa 	
varbb 
progressUpdatebb 
=bb  
awaitbb! &
_contextbb' /
.bb/ 0
ProgressUpdatesbb0 ?
.bb? @
	FindAsyncbb@ I
(bbI J
idbbJ L
)bbL M
;bbM N
ifcc 
(cc 
progressUpdatecc 
==cc !
nullcc" &
)cc& '
returncc( .
falsecc/ 4
;cc4 5
_contextee 
.ee 
ProgressUpdatesee $
.ee$ %
Removeee% +
(ee+ ,
progressUpdateee, :
)ee: ;
;ee; <
awaitff 
_contextff 
.ff 
SaveChangesAsyncff +
(ff+ ,
)ff, -
;ff- .
returngg 
truegg 
;gg 
}hh 	
}ii 
}jj Ôë
^D:\Training\Micro Project\MicroProject\OKRManagementSystem\Repositories\ObjectiveRepository.cs
	namespace 	
OKRManagementSystem
 
. 
Repositories *
{ 
public 

class 
ObjectiveRepository $
:% & 
IObjectiveRepository' ;
{		 
private

 
readonly

  
ApplicationDbContext

 -
_context

. 6
;

6 7
public 
ObjectiveRepository "
(" # 
ApplicationDbContext# 7
context8 ?
)? @
{ 	
_context 
= 
context 
; 
} 	
public 
async 
Task 
< 
IEnumerable %
<% &
	Objective& /
>/ 0
>0 1!
GetAllObjectivesAsync2 G
(G H
)H I
{ 	
return 
await 
_context !
.! "

Objectives" ,
. 
Include 
( 
o 
=> 
o 
.  
	CreatedBy  )
)) *
. 
Include 
( 
o 
=> 
o 
.  

AssignedTo  *
)* +
. 
Include 
( 
o 
=> 
o 
.  

KeyResults  *
)* +
. 
ThenInclude 
( 
kr 
=>  "
kr# %
.% &

AssignedTo& 0
)0 1
. 
OrderByDescending "
(" #
o# $
=>% '
o( )
.) *
	CreatedAt* 3
)3 4
. 
ToListAsync 
( 
) 
; 
} 	
public 
async 
Task 
< 
	Objective #
?# $
>$ %!
GetObjectiveByIdAsync& ;
(; <
int< ?
id@ B
)B C
{ 	
return 
await 
_context !
.! "

Objectives" ,
.   
Include   
(   
o   
=>   
o   
.    
	CreatedBy    )
)  ) *
.!! 
Include!! 
(!! 
o!! 
=>!! 
o!! 
.!!  

AssignedTo!!  *
)!!* +
."" 
Include"" 
("" 
o"" 
=>"" 
o"" 
.""  

KeyResults""  *
)""* +
.## 
ThenInclude## 
(## 
kr## 
=>##  "
kr### %
.##% &

AssignedTo##& 0
)##0 1
.$$ 
FirstOrDefaultAsync$$ $
($$$ %
o$$% &
=>$$' )
o$$* +
.$$+ ,
ObjectiveId$$, 7
==$$8 :
id$$; =
)$$= >
;$$> ?
}%% 	
public'' 
async'' 
Task'' 
<'' 
IEnumerable'' %
<''% &
	Objective''& /
>''/ 0
>''0 1'
GetObjectivesByCreatorAsync''2 M
(''M N
int''N Q
	creatorId''R [
)''[ \
{(( 	
return)) 
await)) 
_context)) !
.))! "

Objectives))" ,
.** 
Include** 
(** 
o** 
=>** 
o** 
.**  
	CreatedBy**  )
)**) *
.++ 
Include++ 
(++ 
o++ 
=>++ 
o++ 
.++  

AssignedTo++  *
)++* +
.,, 
Include,, 
(,, 
o,, 
=>,, 
o,, 
.,,  

KeyResults,,  *
),,* +
.-- 
Where-- 
(-- 
o-- 
=>-- 
o-- 
.-- 
CreatedById-- )
==--* ,
	creatorId--- 6
)--6 7
... 
OrderByDescending.. "
(.." #
o..# $
=>..% '
o..( )
...) *
	CreatedAt..* 3
)..3 4
.// 
ToListAsync// 
(// 
)// 
;// 
}00 	
public22 
async22 
Task22 
<22 
IEnumerable22 %
<22% &
	Objective22& /
>22/ 0
>220 1(
GetObjectivesByAssigneeAsync222 N
(22N O
int22O R

assigneeId22S ]
)22] ^
{33 	
return44 
await44 
_context44 !
.44! "

Objectives44" ,
.55 
Include55 
(55 
o55 
=>55 
o55 
.55  
	CreatedBy55  )
)55) *
.66 
Include66 
(66 
o66 
=>66 
o66 
.66  

AssignedTo66  *
)66* +
.77 
Include77 
(77 
o77 
=>77 
o77 
.77  

KeyResults77  *
)77* +
.88 
ThenInclude88 
(88 
kr88 
=>88  "
kr88# %
.88% &

AssignedTo88& 0
)880 1
.99 
Where99 
(99 
o99 
=>99 
o99 
.99 
AssignedToId99 *
==99+ -

assigneeId99. 8
)998 9
.:: 
OrderByDescending:: "
(::" #
o::# $
=>::% '
o::( )
.::) *
	CreatedAt::* 3
)::3 4
.;; 
ToListAsync;; 
(;; 
);; 
;;; 
}<< 	
public>> 
async>> 
Task>> 
<>> 
	Objective>> #
>>># $ 
CreateObjectiveAsync>>% 9
(>>9 :
	Objective>>: C
	objective>>D M
)>>M N
{?? 	
	objective@@ 
.@@ 
	CreatedAt@@ 
=@@  !
DateTime@@" *
.@@* +
UtcNow@@+ 1
;@@1 2
	objectiveAA 
.AA 
	UpdatedAtAA 
=AA  !
DateTimeAA" *
.AA* +
UtcNowAA+ 1
;AA1 2
_contextCC 
.CC 

ObjectivesCC 
.CC  
AddCC  #
(CC# $
	objectiveCC$ -
)CC- .
;CC. /
awaitDD 
_contextDD 
.DD 
SaveChangesAsyncDD +
(DD+ ,
)DD, -
;DD- .
returnEE 
	objectiveEE 
;EE 
}FF 	
publicHH 
asyncHH 
TaskHH 
<HH 
	ObjectiveHH #
>HH# $ 
UpdateObjectiveAsyncHH% 9
(HH9 :
	ObjectiveHH: C
	objectiveHHD M
)HHM N
{II 	
	objectiveJJ 
.JJ 
	UpdatedAtJJ 
=JJ  !
DateTimeJJ" *
.JJ* +
UtcNowJJ+ 1
;JJ1 2
_contextKK 
.KK 

ObjectivesKK 
.KK  
UpdateKK  &
(KK& '
	objectiveKK' 0
)KK0 1
;KK1 2
awaitLL 
_contextLL 
.LL 
SaveChangesAsyncLL +
(LL+ ,
)LL, -
;LL- .
returnMM 
	objectiveMM 
;MM 
}NN 	
publicPP 
asyncPP 
TaskPP 
<PP 
boolPP 
>PP  
DeleteObjectiveAsyncPP  4
(PP4 5
intPP5 8
idPP9 ;
)PP; <
{QQ 	
varRR 
	objectiveRR 
=RR 
awaitRR !!
GetObjectiveByIdAsyncRR" 7
(RR7 8
idRR8 :
)RR: ;
;RR; <
ifSS 
(SS 
	objectiveSS 
==SS 
nullSS !
)SS! "
returnSS# )
falseSS* /
;SS/ 0
_contextUU 
.UU 

ObjectivesUU 
.UU  
RemoveUU  &
(UU& '
	objectiveUU' 0
)UU0 1
;UU1 2
awaitVV 
_contextVV 
.VV 
SaveChangesAsyncVV +
(VV+ ,
)VV, -
;VV- .
returnWW 
trueWW 
;WW 
}XX 	
public[[ 
async[[ 
Task[[ 
<[[ 
IEnumerable[[ %
<[[% &
	Objective[[& /
>[[/ 0
>[[0 1.
"GetActiveObjectivesByAssigneeAsync[[2 T
([[T U
int[[U X

assigneeId[[Y c
)[[c d
{\\ 	
return]] 
await]] 
_context]] !
.]]! "

Objectives]]" ,
.^^ 
Include^^ 
(^^ 
o^^ 
=>^^ 
o^^ 
.^^  
	CreatedBy^^  )
)^^) *
.__ 
Include__ 
(__ 
o__ 
=>__ 
o__ 
.__  

AssignedTo__  *
)__* +
.`` 
Include`` 
(`` 
o`` 
=>`` 
o`` 
.``  

KeyResults``  *
)``* +
.aa 
ThenIncludeaa 
(aa 
kraa 
=>aa  "
kraa# %
.aa% &

AssignedToaa& 0
)aa0 1
.bb 
Wherebb 
(bb 
obb 
=>bb 
obb 
.bb 
AssignedToIdbb *
==bb+ -

assigneeIdbb. 8
&&bb9 ;
!cc 
(cc 
occ 
.cc 
IsManagerCompletedcc 1
&&cc2 4
occ5 6
.cc6 7
IsAdminApprovedcc7 F
)ccF G
)ccG H
.dd 
OrderByDescendingdd "
(dd" #
odd# $
=>dd% '
odd( )
.dd) *
	CreatedAtdd* 3
)dd3 4
.ee 
ToListAsyncee 
(ee 
)ee 
;ee 
}ff 	
publicii 
asyncii 
Taskii 
<ii 
IEnumerableii %
<ii% &
	Objectiveii& /
>ii/ 0
>ii0 1.
"GetCompletedObjectivesHistoryAsyncii2 T
(iiT U
intiiU X

assigneeIdiiY c
)iic d
{jj 	
returnkk 
awaitkk 
_contextkk !
.kk! "

Objectiveskk" ,
.ll 
Includell 
(ll 
oll 
=>ll 
oll 
.ll  
	CreatedByll  )
)ll) *
.mm 
Includemm 
(mm 
omm 
=>mm 
omm 
.mm  

AssignedTomm  *
)mm* +
.nn 
Includenn 
(nn 
onn 
=>nn 
onn 
.nn  

KeyResultsnn  *
)nn* +
.oo 
ThenIncludeoo 
(oo 
kroo 
=>oo  "
kroo# %
.oo% &

AssignedTooo& 0
)oo0 1
.pp 
Wherepp 
(pp 
opp 
=>pp 
opp 
.pp 
AssignedToIdpp *
==pp+ -

assigneeIdpp. 8
&&pp9 ;
oqq 
.qq 
IsManagerCompletedqq /
&&qq0 2
oqq3 4
.qq4 5
IsAdminApprovedqq5 D
)qqD E
.rr 
OrderByDescendingrr "
(rr" #
orr# $
=>rr% '
orr( )
.rr) *
	UpdatedAtrr* 3
)rr3 4
.ss 
ToListAsyncss 
(ss 
)ss 
;ss 
}tt 	
publicww 
asyncww 
Taskww 
<ww 
IEnumerableww %
<ww% &
	Objectiveww& /
>ww/ 0
>ww0 12
&GetObjectivesPendingAdminApprovalAsyncww2 X
(wwX Y
)wwY Z
{xx 	
returnyy 
awaityy 
_contextyy !
.yy! "

Objectivesyy" ,
.zz 
Includezz 
(zz 
ozz 
=>zz 
ozz 
.zz  
	CreatedByzz  )
)zz) *
.{{ 
Include{{ 
({{ 
o{{ 
=>{{ 
o{{ 
.{{  

AssignedTo{{  *
){{* +
.|| 
Include|| 
(|| 
o|| 
=>|| 
o|| 
.||  

KeyResults||  *
)||* +
.}} 
ThenInclude}} 
(}} 
kr}} 
=>}}  "
kr}}# %
.}}% &

AssignedTo}}& 0
)}}0 1
.~~ 
Where~~ 
(~~ 
o~~ 
=>~~ 
o~~ 
.~~ 
IsManagerCompleted~~ 0
&&~~1 3
!~~4 5
o~~5 6
.~~6 7
IsAdminApproved~~7 F
)~~F G
. 
OrderByDescending "
(" #
o# $
=>% '
o( )
.) *
	UpdatedAt* 3
)3 4
.
ÄÄ 
ToListAsync
ÄÄ 
(
ÄÄ 
)
ÄÄ 
;
ÄÄ 
}
ÅÅ 	
public
ÑÑ 
async
ÑÑ 
Task
ÑÑ 
<
ÑÑ 
bool
ÑÑ 
>
ÑÑ ,
SubmitObjectiveCompletionAsync
ÑÑ  >
(
ÑÑ> ?
int
ÑÑ? B
objectiveId
ÑÑC N
,
ÑÑN O
string
ÑÑP V
completionNotes
ÑÑW f
)
ÑÑf g
{
ÖÖ 	
var
ÜÜ 
	objective
ÜÜ 
=
ÜÜ 
await
ÜÜ !
_context
ÜÜ" *
.
ÜÜ* +

Objectives
ÜÜ+ 5
.
ÜÜ5 6
	FindAsync
ÜÜ6 ?
(
ÜÜ? @
objectiveId
ÜÜ@ K
)
ÜÜK L
;
ÜÜL M
if
áá 
(
áá 
	objective
áá 
==
áá 
null
áá !
)
áá! "
return
áá# )
false
áá* /
;
áá/ 0
var
ää 

keyResults
ää 
=
ää 
await
ää "
_context
ää# +
.
ää+ ,

KeyResults
ää, 6
.
ãã 
Where
ãã 
(
ãã 
kr
ãã 
=>
ãã 
kr
ãã 
.
ãã  
ObjectiveId
ãã  +
==
ãã, .
objectiveId
ãã/ :
)
ãã: ;
.
åå 
ToListAsync
åå 
(
åå 
)
åå 
;
åå 
if
éé 
(
éé 

keyResults
éé 
.
éé 
Any
éé 
(
éé 
)
éé  
&&
éé! #
!
éé$ %

keyResults
éé% /
.
éé/ 0
All
éé0 3
(
éé3 4
kr
éé4 6
=>
éé7 9
kr
éé: <
.
éé< =
Status
éé= C
==
ééD F
KRStatus
ééG O
.
ééO P
	Completed
ééP Y
)
ééY Z
)
ééZ [
{
èè 
throw
êê 
new
êê '
InvalidOperationException
êê 3
(
êê3 4
$strêê4 Å
)êêÅ Ç
;êêÇ É
}
ëë 
	objective
ìì 
.
ìì  
IsManagerCompleted
ìì (
=
ìì) *
true
ìì+ /
;
ìì/ 0
	objective
îî 
.
îî 
	UpdatedAt
îî 
=
îî  !
DateTime
îî" *
.
îî* +
UtcNow
îî+ 1
;
îî1 2
if
ññ 
(
ññ 
!
ññ 
string
ññ 
.
ññ 
IsNullOrEmpty
ññ %
(
ññ% &
completionNotes
ññ& 5
)
ññ5 6
)
ññ6 7
{
óó 
	objective
òò 
.
òò 
Description
òò %
+=
òò& (
$"
òò) +
$str
òò+ J
{
òòJ K
completionNotes
òòK Z
}
òòZ [
$str
òò[ \
"
òò\ ]
;
òò] ^
}
ôô 
await
õõ 
_context
õõ 
.
õõ 
SaveChangesAsync
õõ +
(
õõ+ ,
)
õõ, -
;
õõ- .
return
úú 
true
úú 
;
úú 
}
ùù 	
public
†† 
async
†† 
Task
†† 
<
†† 
bool
†† 
>
†† -
ApproveObjectiveCompletionAsync
††  ?
(
††? @
int
††@ C
objectiveId
††D O
,
††O P
bool
††Q U

isApproved
††V `
,
††` a
string
††b h
approvalNotes
††i v
)
††v w
{
°° 	
var
¢¢ 
	objective
¢¢ 
=
¢¢ 
await
¢¢ !
_context
¢¢" *
.
¢¢* +

Objectives
¢¢+ 5
.
¢¢5 6
	FindAsync
¢¢6 ?
(
¢¢? @
objectiveId
¢¢@ K
)
¢¢K L
;
¢¢L M
if
££ 
(
££ 
	objective
££ 
==
££ 
null
££ !
)
££! "
return
££# )
false
££* /
;
££/ 0
if
•• 
(
•• 
!
•• 
	objective
•• 
.
••  
IsManagerCompleted
•• -
)
••- .
{
¶¶ 
throw
ßß 
new
ßß '
InvalidOperationException
ßß 3
(
ßß3 4
$str
ßß4 r
)
ßßr s
;
ßßs t
}
®® 
if
™™ 
(
™™ 

isApproved
™™ 
)
™™ 
{
´´ 
	objective
¨¨ 
.
¨¨ 
IsAdminApproved
¨¨ )
=
¨¨* +
true
¨¨, 0
;
¨¨0 1
	objective
≠≠ 
.
≠≠ 
Status
≠≠  
=
≠≠! "
ObjectiveStatus
≠≠# 2
.
≠≠2 3
	Completed
≠≠3 <
;
≠≠< =
}
ÆÆ 
else
ØØ 
{
∞∞ 
	objective
≤≤ 
.
≤≤  
IsManagerCompleted
≤≤ ,
=
≤≤- .
false
≤≤/ 4
;
≤≤4 5
}
≥≥ 
	objective
µµ 
.
µµ 
	UpdatedAt
µµ 
=
µµ  !
DateTime
µµ" *
.
µµ* +
UtcNow
µµ+ 1
;
µµ1 2
if
∏∏ 
(
∏∏ 
!
∏∏ 
string
∏∏ 
.
∏∏ 
IsNullOrEmpty
∏∏ %
(
∏∏% &
approvalNotes
∏∏& 3
)
∏∏3 4
)
∏∏4 5
{
ππ 
	objective
∫∫ 
.
∫∫ 
Description
∫∫ %
+=
∫∫& (
$"
∫∫) +
$str
∫∫+ F
{
∫∫F G
approvalNotes
∫∫G T
}
∫∫T U
$str
∫∫U V
"
∫∫V W
;
∫∫W X
}
ªª 
await
ΩΩ 
_context
ΩΩ 
.
ΩΩ 
SaveChangesAsync
ΩΩ +
(
ΩΩ+ ,
)
ΩΩ, -
;
ΩΩ- .
return
ææ 
true
ææ 
;
ææ 
}
øø 	
}
¿¿ 
}¡¡ ƒ*
aD:\Training\Micro Project\MicroProject\OKRManagementSystem\Repositories\NotificationRepository.cs
	namespace 	
OKRManagementSystem
 
. 
Repositories *
{ 
public 

class "
NotificationRepository '
:( )#
INotificationRepository* A
{		 
private

 
readonly

  
ApplicationDbContext

 -
_context

. 6
;

6 7
public "
NotificationRepository %
(% & 
ApplicationDbContext& :
context; B
)B C
{ 	
_context 
= 
context 
; 
} 	
public 
async 
Task 
< 
IEnumerable %
<% &
Notification& 2
>2 3
>3 4'
GetNotificationsByUserAsync5 P
(P Q
intQ T
userIdU [
)[ \
{ 	
return 
await 
_context !
.! "
Notifications" /
. 
Where 
( 
n 
=> 
n 
. 
RecipientId )
==* ,
userId- 3
)3 4
. 
OrderByDescending "
(" #
n# $
=>% '
n( )
.) *
	CreatedAt* 3
)3 4
. 
ToListAsync 
( 
) 
; 
} 	
public 
async 
Task 
< 
IEnumerable %
<% &
Notification& 2
>2 3
>3 4-
!GetUnreadNotificationsByUserAsync5 V
(V W
intW Z
userId[ a
)a b
{ 	
return 
await 
_context !
.! "
Notifications" /
. 
Where 
( 
n 
=> 
n 
. 
RecipientId )
==* ,
userId- 3
&&4 6
!7 8
n8 9
.9 :
IsRead: @
)@ A
. 
OrderByDescending "
(" #
n# $
=>% '
n( )
.) *
	CreatedAt* 3
)3 4
. 
ToListAsync 
( 
) 
; 
} 	
public!! 
async!! 
Task!! 
<!! 
Notification!! &
>!!& '#
CreateNotificationAsync!!( ?
(!!? @
Notification!!@ L
notification!!M Y
)!!Y Z
{"" 	
notification## 
.## 
	CreatedAt## "
=### $
DateTime##% -
.##- .
UtcNow##. 4
;##4 5
_context%% 
.%% 
Notifications%% "
.%%" #
Add%%# &
(%%& '
notification%%' 3
)%%3 4
;%%4 5
await&& 
_context&& 
.&& 
SaveChangesAsync&& +
(&&+ ,
)&&, -
;&&- .
return'' 
notification'' 
;''  
}(( 	
public** 
async** 
Task** 
<** 
Notification** &
>**& '
MarkAsReadAsync**( 7
(**7 8
int**8 ;
notificationId**< J
)**J K
{++ 	
var,, 
notification,, 
=,, 
await,, $
_context,,% -
.,,- .
Notifications,,. ;
.-- 
FirstOrDefaultAsync-- $
(--$ %
n--% &
=>--' )
n--* +
.--+ ,
NotificationId--, :
==--; =
notificationId--> L
)--L M
;--M N
if// 
(// 
notification// 
!=// 
null//  $
)//$ %
{00 
notification11 
.11 
IsRead11 #
=11$ %
true11& *
;11* +
await22 
_context22 
.22 
SaveChangesAsync22 /
(22/ 0
)220 1
;221 2
}33 
return55 
notification55 
!55  
;55  !
}66 	
public88 
async88 
Task88 
<88 
bool88 
>88 #
DeleteNotificationAsync88  7
(887 8
int888 ;
id88< >
)88> ?
{99 	
var:: 
notification:: 
=:: 
await:: $
_context::% -
.::- .
Notifications::. ;
.;; 
FirstOrDefaultAsync;; $
(;;$ %
n;;% &
=>;;' )
n;;* +
.;;+ ,
NotificationId;;, :
==;;; =
id;;> @
);;@ A
;;;A B
if== 
(== 
notification== 
==== 
null==  $
)==$ %
return==& ,
false==- 2
;==2 3
_context?? 
.?? 
Notifications?? "
.??" #
Remove??# )
(??) *
notification??* 6
)??6 7
;??7 8
await@@ 
_context@@ 
.@@ 
SaveChangesAsync@@ +
(@@+ ,
)@@, -
;@@- .
returnAA 
trueAA 
;AA 
}BB 	
}CC 
}DD ºÄ
`D:\Training\Micro Project\MicroProject\OKRManagementSystem\Repositories\ManagerTeamRepository.cs
	namespace 	
OKRManagementSystem
 
. 
Repositories *
{ 
public		 

class		 !
ManagerTeamRepository		 &
:		' ("
IManagerTeamRepository		) ?
{

 
private 
readonly  
ApplicationDbContext -
_context. 6
;6 7
public !
ManagerTeamRepository $
($ % 
ApplicationDbContext% 9
context: A
)A B
{ 	
_context 
= 
context 
; 
} 	
public 
async 
Task 
< 
IEnumerable %
<% &
ManagerTeam& 1
>1 2
>2 3,
 GetAllActiveTeamAssignmentsAsync4 T
(T U
)U V
{ 	
return 
await 
_context !
.! "
ManagerTeams" .
. 
Include 
( 
mt 
=> 
mt !
.! "
Manager" )
)) *
. 
ThenInclude  
(  !
m! "
=># %
m& '
.' (

Department( 2
)2 3
. 
Include 
( 
mt 
=> 
mt !
.! "
Manager" )
)) *
. 
ThenInclude  
(  !
m! "
=># %
m& '
.' (
Designation( 3
)3 4
. 
Include 
( 
mt 
=> 
mt !
.! "
Employee" *
)* +
. 
ThenInclude  
(  !
e! "
=># %
e& '
.' (

Department( 2
)2 3
. 
Include 
( 
mt 
=> 
mt !
.! "
Employee" *
)* +
. 
ThenInclude  
(  !
e! "
=># %
e& '
.' (
Designation( 3
)3 4
. 
Include 
( 
mt 
=> 
mt !
.! "
AssignedByAdmin" 1
)1 2
. 
Where 
( 
mt 
=> 
mt 
.  
IsActive  (
)( )
. 
OrderBy 
( 
mt 
=> 
mt !
.! "
Manager" )
.) *
FullName* 2
)2 3
.   
ThenBy   
(   
mt   
=>   
mt    
.    !
Employee  ! )
.  ) *
FullName  * 2
)  2 3
.!! 
ToListAsync!! 
(!! 
)!! 
;!! 
}"" 	
public$$ 
async$$ 
Task$$ 
<$$ 
IEnumerable$$ %
<$$% &
ManagerTeam$$& 1
>$$1 2
>$$2 3#
GetTeamByManagerIdAsync$$4 K
($$K L
int$$L O
	managerId$$P Y
)$$Y Z
{%% 	
return&& 
await&& 
_context&& !
.&&! "
ManagerTeams&&" .
.'' 
Include'' 
('' 
mt'' 
=>'' 
mt'' !
.''! "
Employee''" *
)''* +
.(( 
ThenInclude((  
(((  !
e((! "
=>((# %
e((& '
.((' (

Department((( 2
)((2 3
.)) 
Include)) 
()) 
mt)) 
=>)) 
mt)) !
.))! "
Employee))" *
)))* +
.** 
ThenInclude**  
(**  !
e**! "
=>**# %
e**& '
.**' (
Designation**( 3
)**3 4
.++ 
Include++ 
(++ 
mt++ 
=>++ 
mt++ !
.++! "
AssignedByAdmin++" 1
)++1 2
.,, 
Where,, 
(,, 
mt,, 
=>,, 
mt,, 
.,,  
	ManagerId,,  )
==,,* ,
	managerId,,- 6
&&,,7 9
mt,,: <
.,,< =
IsActive,,= E
),,E F
.-- 
OrderBy-- 
(-- 
mt-- 
=>-- 
mt-- !
.--! "
Employee--" *
.--* +
FullName--+ 3
)--3 4
... 
ToListAsync.. 
(.. 
).. 
;.. 
}// 	
public11 
async11 
Task11 
<11 
IEnumerable11 %
<11% &
ManagerTeam11& 1
>111 2
>112 3(
GetManagersByEmployeeIdAsync114 P
(11P Q
int11Q T

employeeId11U _
)11_ `
{22 	
return33 
await33 
_context33 !
.33! "
ManagerTeams33" .
.44 
Include44 
(44 
mt44 
=>44 
mt44 !
.44! "
Manager44" )
)44) *
.55 
ThenInclude55  
(55  !
m55! "
=>55# %
m55& '
.55' (

Department55( 2
)552 3
.66 
Include66 
(66 
mt66 
=>66 
mt66 !
.66! "
Manager66" )
)66) *
.77 
ThenInclude77  
(77  !
m77! "
=>77# %
m77& '
.77' (
Designation77( 3
)773 4
.88 
Include88 
(88 
mt88 
=>88 
mt88 !
.88! "
AssignedByAdmin88" 1
)881 2
.99 
Where99 
(99 
mt99 
=>99 
mt99 
.99  

EmployeeId99  *
==99+ -

employeeId99. 8
&&999 ;
mt99< >
.99> ?
IsActive99? G
)99G H
.:: 
OrderBy:: 
(:: 
mt:: 
=>:: 
mt:: !
.::! "
Manager::" )
.::) *
FullName::* 2
)::2 3
.;; 
ToListAsync;; 
(;; 
);; 
;;; 
}<< 	
public>> 
async>> 
Task>> 
<>> 
ManagerTeam>> %
?>>% &
>>>& '#
GetManagerTeamByIdAsync>>( ?
(>>? @
int>>@ C
managerTeamId>>D Q
)>>Q R
{?? 	
return@@ 
await@@ 
_context@@ !
.@@! "
ManagerTeams@@" .
.AA 
IncludeAA 
(AA 
mtAA 
=>AA 
mtAA !
.AA! "
ManagerAA" )
)AA) *
.BB 
IncludeBB 
(BB 
mtBB 
=>BB 
mtBB !
.BB! "
EmployeeBB" *
)BB* +
.CC 
IncludeCC 
(CC 
mtCC 
=>CC 
mtCC !
.CC! "
AssignedByAdminCC" 1
)CC1 2
.DD 
FirstOrDefaultAsyncDD $
(DD$ %
mtDD% '
=>DD( *
mtDD+ -
.DD- .
ManagerTeamIdDD. ;
==DD< >
managerTeamIdDD? L
)DDL M
;DDM N
}EE 	
publicGG 
asyncGG 
TaskGG 
<GG 
boolGG 
>GG ,
 IsEmployeeAssignedToManagerAsyncGG  @
(GG@ A
intGGA D
	managerIdGGE N
,GGN O
intGGP S

employeeIdGGT ^
)GG^ _
{HH 	
returnII 
awaitII 
_contextII !
.II! "
ManagerTeamsII" .
.JJ 
AnyAsyncJJ 
(JJ 
mtJJ 
=>JJ 
mtJJ  "
.JJ" #
	ManagerIdJJ# ,
==JJ- /
	managerIdJJ0 9
&&JJ: <
mtKK !
.KK! "

EmployeeIdKK" ,
==KK- /

employeeIdKK0 :
&&KK; =
mtLL !
.LL! "
IsActiveLL" *
)LL* +
;LL+ ,
}MM 	
publicOO 
asyncOO 
TaskOO 
<OO 
ManagerTeamOO %
>OO% &%
CreateTeamAssignmentAsyncOO' @
(OO@ A
ManagerTeamOOA L
managerTeamOOM X
)OOX Y
{PP 	
managerTeamQQ 
.QQ 
	CreatedAtQQ !
=QQ" #
DateTimeQQ$ ,
.QQ, -
UtcNowQQ- 3
;QQ3 4
managerTeamRR 
.RR 
	UpdatedAtRR !
=RR" #
DateTimeRR$ ,
.RR, -
UtcNowRR- 3
;RR3 4
managerTeamSS 
.SS 
AssignedDateSS $
=SS% &
DateTimeSS' /
.SS/ 0
UtcNowSS0 6
;SS6 7
managerTeamTT 
.TT 
IsActiveTT  
=TT! "
trueTT# '
;TT' (
_contextVV 
.VV 
ManagerTeamsVV !
.VV! "
AddVV" %
(VV% &
managerTeamVV& 1
)VV1 2
;VV2 3
awaitWW 
_contextWW 
.WW 
SaveChangesAsyncWW +
(WW+ ,
)WW, -
;WW- .
returnYY 
awaitYY #
GetManagerTeamByIdAsyncYY 0
(YY0 1
managerTeamYY1 <
.YY< =
ManagerTeamIdYY= J
)YYJ K
??YYL N
managerTeamYYO Z
;YYZ [
}ZZ 	
public\\ 
async\\ 
Task\\ 
<\\ 
ManagerTeam\\ %
>\\% &%
UpdateTeamAssignmentAsync\\' @
(\\@ A
ManagerTeam\\A L
managerTeam\\M X
)\\X Y
{]] 	
managerTeam^^ 
.^^ 
	UpdatedAt^^ !
=^^" #
DateTime^^$ ,
.^^, -
UtcNow^^- 3
;^^3 4
_context__ 
.__ 
ManagerTeams__ !
.__! "
Update__" (
(__( )
managerTeam__) 4
)__4 5
;__5 6
await`` 
_context`` 
.`` 
SaveChangesAsync`` +
(``+ ,
)``, -
;``- .
returnbb 
awaitbb #
GetManagerTeamByIdAsyncbb 0
(bb0 1
managerTeambb1 <
.bb< =
ManagerTeamIdbb= J
)bbJ K
??bbL N
managerTeambbO Z
;bbZ [
}cc 	
publicee 
asyncee 
Taskee 
<ee 
boolee 
>ee )
DeactivateTeamAssignmentAsyncee  =
(ee= >
intee> A
managerTeamIdeeB O
,eeO P
stringeeQ W
?eeW X
reasoneeY _
)ee_ `
{ff 	
vargg 

assignmentgg 
=gg 
awaitgg "
_contextgg# +
.gg+ ,
ManagerTeamsgg, 8
.gg8 9
	FindAsyncgg9 B
(ggB C
managerTeamIdggC P
)ggP Q
;ggQ R
ifhh 
(hh 

assignmenthh 
==hh 
nullhh "
)hh" #
returnhh$ *
falsehh+ 0
;hh0 1

assignmentjj 
.jj 
IsActivejj 
=jj  !
falsejj" '
;jj' (

assignmentkk 
.kk 
UnassignedDatekk %
=kk& '
DateTimekk( 0
.kk0 1
UtcNowkk1 7
;kk7 8

assignmentll 
.ll 
Notesll 
=ll 
reasonll %
;ll% &

assignmentmm 
.mm 
	UpdatedAtmm  
=mm! "
DateTimemm# +
.mm+ ,
UtcNowmm, 2
;mm2 3
awaitoo 
_contextoo 
.oo 
SaveChangesAsyncoo +
(oo+ ,
)oo, -
;oo- .
returnpp 
truepp 
;pp 
}qq 	
publicss 
asyncss 
Taskss 
<ss 
IEnumerabless %
<ss% &
Userss& *
>ss* +
>ss+ ,'
GetUnassignedEmployeesAsyncss- H
(ssH I
)ssI J
{tt 	
varuu 
assignedEmployeeIdsuu #
=uu$ %
awaituu& +
_contextuu, 4
.uu4 5
ManagerTeamsuu5 A
.vv 
Wherevv 
(vv 
mtvv 
=>vv 
mtvv 
.vv  
IsActivevv  (
)vv( )
.ww 
Selectww 
(ww 
mtww 
=>ww 
mtww  
.ww  !

EmployeeIdww! +
)ww+ ,
.xx 
Distinctxx 
(xx 
)xx 
.yy 
ToListAsyncyy 
(yy 
)yy 
;yy 
return{{ 
await{{ 
_context{{ !
.{{! "
Users{{" '
.|| 
Include|| 
(|| 
u|| 
=>|| 
u|| 
.||  

Department||  *
)||* +
.}} 
Include}} 
(}} 
u}} 
=>}} 
u}} 
.}}  
Designation}}  +
)}}+ ,
.~~ 
Where~~ 
(~~ 
u~~ 
=>~~ 
u~~ 
.~~ 
Role~~ "
==~~# %
Role~~& *
.~~* +
Employee~~+ 3
&&~~4 6
u 
. 
IsActive %
&&& (
!
ÄÄ !
assignedEmployeeIds
ÄÄ /
.
ÄÄ/ 0
Contains
ÄÄ0 8
(
ÄÄ8 9
u
ÄÄ9 :
.
ÄÄ: ;
UserId
ÄÄ; A
)
ÄÄA B
)
ÄÄB C
.
ÅÅ 
OrderBy
ÅÅ 
(
ÅÅ 
u
ÅÅ 
=>
ÅÅ 
u
ÅÅ 
.
ÅÅ  
FullName
ÅÅ  (
)
ÅÅ( )
.
ÇÇ 
ToListAsync
ÇÇ 
(
ÇÇ 
)
ÇÇ 
;
ÇÇ 
}
ÉÉ 	
public
ÖÖ 
async
ÖÖ 
Task
ÖÖ 
<
ÖÖ 
IEnumerable
ÖÖ %
<
ÖÖ% &
User
ÖÖ& *
>
ÖÖ* +
>
ÖÖ+ ,+
GetManagersWithTeamCountAsync
ÖÖ- J
(
ÖÖJ K
)
ÖÖK L
{
ÜÜ 	
return
áá 
await
áá 
_context
áá !
.
áá! "
Users
áá" '
.
àà 
Include
àà 
(
àà 
u
àà 
=>
àà 
u
àà 
.
àà  

Department
àà  *
)
àà* +
.
ââ 
Include
ââ 
(
ââ 
u
ââ 
=>
ââ 
u
ââ 
.
ââ  
Designation
ââ  +
)
ââ+ ,
.
ää 
Include
ää 
(
ää 
u
ää 
=>
ää 
u
ää 
.
ää  
ManagedEmployees
ää  0
.
ää0 1
Where
ää1 6
(
ää6 7
mt
ää7 9
=>
ää: <
mt
ää= ?
.
ää? @
IsActive
ää@ H
)
ääH I
)
ääI J
.
ãã 
Where
ãã 
(
ãã 
u
ãã 
=>
ãã 
u
ãã 
.
ãã 
Role
ãã "
==
ãã# %
Role
ãã& *
.
ãã* +
Manager
ãã+ 2
&&
ãã3 5
u
ãã6 7
.
ãã7 8
IsActive
ãã8 @
)
ãã@ A
.
åå 
OrderBy
åå 
(
åå 
u
åå 
=>
åå 
u
åå 
.
åå  
FullName
åå  (
)
åå( )
.
çç 
ToListAsync
çç 
(
çç 
)
çç 
;
çç 
}
éé 	
public
êê 
async
êê 
Task
êê 
<
êê 
int
êê 
>
êê '
GetTeamSizeByManagerAsync
êê 8
(
êê8 9
int
êê9 <
	managerId
êê= F
)
êêF G
{
ëë 	
return
íí 
await
íí 
_context
íí !
.
íí! "
ManagerTeams
íí" .
.
ìì 

CountAsync
ìì 
(
ìì 
mt
ìì 
=>
ìì !
mt
ìì" $
.
ìì$ %
	ManagerId
ìì% .
==
ìì/ 1
	managerId
ìì2 ;
&&
ìì< >
mt
ìì? A
.
ììA B
IsActive
ììB J
)
ììJ K
;
ììK L
}
îî 	
}
ïï 
}ññ ¬?
^D:\Training\Micro Project\MicroProject\OKRManagementSystem\Repositories\KeyResultRepository.cs
	namespace 	
OKRManagementSystem
 
. 
Repositories *
{ 
public 

class 
KeyResultRepository $
:% & 
IKeyResultRepository' ;
{		 
private

 
readonly

  
ApplicationDbContext

 -
_context

. 6
;

6 7
public 
KeyResultRepository "
(" # 
ApplicationDbContext# 7
context8 ?
)? @
{ 	
_context 
= 
context 
; 
} 	
public 
async 
Task 
< 
IEnumerable %
<% &
	KeyResult& /
>/ 0
>0 1!
GetAllKeyResultsAsync2 G
(G H
)H I
{ 	
return 
await 
_context !
.! "

KeyResults" ,
. 
Include 
( 
kr 
=> 
kr !
.! "
	Objective" +
)+ ,
. 
Include 
( 
kr 
=> 
kr !
.! "

AssignedTo" ,
), -
. 
OrderByDescending "
(" #
kr# %
=>& (
kr) +
.+ ,
	CreatedAt, 5
)5 6
. 
ToListAsync 
( 
) 
; 
} 	
public 
async 
Task 
< 
	KeyResult #
?# $
>$ %!
GetKeyResultByIdAsync& ;
(; <
int< ?
id@ B
)B C
{ 	
return 
await 
_context !
.! "

KeyResults" ,
. 
Include 
( 
kr 
=> 
kr !
.! "
	Objective" +
)+ ,
. 
Include 
( 
kr 
=> 
kr !
.! "

AssignedTo" ,
), -
. 
Include 
( 
kr 
=> 
kr !
.! "
ProgressUpdates" 1
)1 2
.   
ThenInclude   
(   
pu   
=>    "
pu  # %
.  % &
	UpdatedBy  & /
)  / 0
.!! 
Include!! 
(!! 
kr!! 
=>!! 
kr!! !
.!!! "
Comments!!" *
)!!* +
."" 
ThenInclude"" 
("" 
c"" 
=>"" !
c""" #
.""# $
	Commenter""$ -
)""- .
.## 
FirstOrDefaultAsync## $
(##$ %
kr##% '
=>##( *
kr##+ -
.##- .
KeyResultId##. 9
==##: <
id##= ?
)##? @
;##@ A
}$$ 	
public&& 
async&& 
Task&& 
<&& 
IEnumerable&& %
<&&% &
	KeyResult&&& /
>&&/ 0
>&&0 1)
GetKeyResultsByObjectiveAsync&&2 O
(&&O P
int&&P S
objectiveId&&T _
)&&_ `
{'' 	
return(( 
await(( 
_context(( !
.((! "

KeyResults((" ,
.)) 
Include)) 
()) 
kr)) 
=>)) 
kr)) !
.))! "

AssignedTo))" ,
))), -
.** 
Include** 
(** 
kr** 
=>** 
kr** !
.**! "
ProgressUpdates**" 1
)**1 2
.++ 
Where++ 
(++ 
kr++ 
=>++ 
kr++ 
.++  
ObjectiveId++  +
==++, .
objectiveId++/ :
)++: ;
.,, 
OrderBy,, 
(,, 
kr,, 
=>,, 
kr,, !
.,,! "
Title,," '
),,' (
.-- 
ToListAsync-- 
(-- 
)-- 
;-- 
}.. 	
public00 
async00 
Task00 
<00 
IEnumerable00 %
<00% &
	KeyResult00& /
>00/ 0
>000 1(
GetKeyResultsByAssigneeAsync002 N
(00N O
int00O R

assigneeId00S ]
)00] ^
{11 
return22 

await22 
_context22 
.22 

KeyResults22 $
.33 	
Include33	 
(33 
kr33 
=>33 
kr33 
.33 

AssignedTo33 $
)33$ %
.44 	
Include44	 
(44 
kr44 
=>44 
kr44 
.44 
	Objective44 #
)44# $
.55 	
ThenInclude55	 
(55 
o55 
=>55 
o55 
.55 

AssignedTo55 &
)55& '
.66 	
Where66	 
(66 
kr66 
=>66 
kr66 
.66 
AssignedToId66 $
==66% '

assigneeId66( 2
)662 3
.77 	
OrderByDescending77	 
(77 
kr77 
=>77  
kr77! #
.77# $
	CreatedAt77$ -
)77- .
.88 	
ToListAsync88	 
(88 
)88 
;88 
}99 
public<< 
async<< 
Task<< 
<<< 
	KeyResult<< #
><<# $ 
CreateKeyResultAsync<<% 9
(<<9 :
	KeyResult<<: C
	keyResult<<D M
)<<M N
{== 	
	keyResult>> 
.>> 
	CreatedAt>> 
=>>  !
DateTime>>" *
.>>* +
UtcNow>>+ 1
;>>1 2
	keyResult?? 
.?? 
	UpdatedAt?? 
=??  !
DateTime??" *
.??* +
UtcNow??+ 1
;??1 2
_contextAA 
.AA 

KeyResultsAA 
.AA  
AddAA  #
(AA# $
	keyResultAA$ -
)AA- .
;AA. /
awaitBB 
_contextBB 
.BB 
SaveChangesAsyncBB +
(BB+ ,
)BB, -
;BB- .
returnCC 
	keyResultCC 
;CC 
}DD 	
publicFF 
asyncFF 
TaskFF 
<FF 
	KeyResultFF #
>FF# $ 
UpdateKeyResultAsyncFF% 9
(FF9 :
	KeyResultFF: C
	keyResultFFD M
)FFM N
{GG 	
	keyResultHH 
.HH 
	UpdatedAtHH 
=HH  !
DateTimeHH" *
.HH* +
UtcNowHH+ 1
;HH1 2
_contextII 
.II 

KeyResultsII 
.II  
UpdateII  &
(II& '
	keyResultII' 0
)II0 1
;II1 2
awaitJJ 
_contextJJ 
.JJ 
SaveChangesAsyncJJ +
(JJ+ ,
)JJ, -
;JJ- .
returnKK 
	keyResultKK 
;KK 
}LL 	
publicNN 
asyncNN 
TaskNN 
<NN 
boolNN 
>NN  
DeleteKeyResultAsyncNN  4
(NN4 5
intNN5 8
idNN9 ;
)NN; <
{OO 	
varPP 
	keyResultPP 
=PP 
awaitPP !!
GetKeyResultByIdAsyncPP" 7
(PP7 8
idPP8 :
)PP: ;
;PP; <
ifQQ 
(QQ 
	keyResultQQ 
==QQ 
nullQQ !
)QQ! "
returnQQ# )
falseQQ* /
;QQ/ 0
_contextSS 
.SS 

KeyResultsSS 
.SS  
RemoveSS  &
(SS& '
	keyResultSS' 0
)SS0 1
;SS1 2
awaitTT 
_contextTT 
.TT 
SaveChangesAsyncTT +
(TT+ ,
)TT, -
;TT- .
returnUU 
trueUU 
;UU 
}VV 	
}WW 
}XX å
eD:\Training\Micro Project\MicroProject\OKRManagementSystem\Repositories\Interfaces\IUserRepository.cs
	namespace 	
OKRManagementSystem
 
. 
Repositories *
.* +

Interfaces+ 5
{ 
public 

	interface 
IUserRepository $
{ 
Task 
< 
IEnumerable 
< 
User 
> 
> 
GetAllUsersAsync  0
(0 1
)1 2
;2 3
Task 
< 
User 
? 
> 
GetUserByIdAsync $
($ %
int% (
id) +
,+ ,
bool- 1
includeInactive2 A
=B C
falseD I
)I J
;J K
Task		 
<		 
User		 
?		 
>		 
GetUserByEmailAsync		 '
(		' (
string		( .
email		/ 4
)		4 5
;		5 6
Task

 
<

 
User

 
>

 
CreateUserAsync

 "
(

" #
User

# '
user

( ,
)

, -
;

- .
Task 
< 
User 
> 
UpdateUserAsync "
(" #
User# '
user( ,
), -
;- .
Task 
< 
bool 
> 
DeleteUserAsync "
(" #
int# &
id' )
)) *
;* +
Task 
< 
IEnumerable 
< 
User 
> 
> 
GetUsersByRoleAsync  3
(3 4
Role4 8
role9 =
)= >
;> ?
} 
} £
oD:\Training\Micro Project\MicroProject\OKRManagementSystem\Repositories\Interfaces\IProgressUpdateRepository.cs
	namespace 	
OKRManagementSystem
 
. 
Repositories *
.* +

Interfaces+ 5
{ 
public 

	interface %
IProgressUpdateRepository .
{ 
Task 
< 
IEnumerable 
< 
ProgressUpdate '
>' (
>( )&
GetAllProgressUpdatesAsync* D
(D E
)E F
;F G
Task 
< 
ProgressUpdate 
? 
> &
GetProgressUpdateByIdAsync 8
(8 9
int9 <
id= ?
)? @
;@ A
Task		 
<		 
IEnumerable		 
<		 
ProgressUpdate		 '
>		' (
>		( ).
"GetProgressUpdatesByKeyResultAsync		* L
(		L M
int		M P
keyResultId		Q \
)		\ ]
;		] ^
Task

 
<

 
IEnumerable

 
<

 
ProgressUpdate

 '
>

' (
>

( ))
GetProgressUpdatesByUserAsync

* G
(

G H
int

H K
userId

L R
)

R S
;

S T
Task 
< 
IEnumerable 
< 
ProgressUpdate '
>' (
>( ).
"GetPendingApprovalsForManagerAsync* L
(L M
intM P
	managerIdQ Z
)Z [
;[ \
Task 
< 
ProgressUpdate 
> %
CreateProgressUpdateAsync 6
(6 7
ProgressUpdate7 E
progressUpdateF T
)T U
;U V
Task 
< 
ProgressUpdate 
> %
UpdateProgressUpdateAsync 6
(6 7
ProgressUpdate7 E
progressUpdateF T
)T U
;U V
Task 
< 
bool 
> %
DeleteProgressUpdateAsync ,
(, -
int- 0
id1 3
)3 4
;4 5
} 
} È
jD:\Training\Micro Project\MicroProject\OKRManagementSystem\Repositories\Interfaces\IObjectiveRepository.cs
	namespace 	
OKRManagementSystem
 
. 
Repositories *
.* +

Interfaces+ 5
{ 
public 

	interface  
IObjectiveRepository )
{ 
Task 
< 
IEnumerable 
< 
	Objective "
>" #
># $!
GetAllObjectivesAsync% :
(: ;
); <
;< =
Task		 
<		 
	Objective		 
?		 
>		 !
GetObjectiveByIdAsync		 .
(		. /
int		/ 2
id		3 5
)		5 6
;		6 7
Task

 
<

 
IEnumerable

 
<

 
	Objective

 "
>

" #
>

# $'
GetObjectivesByCreatorAsync

% @
(

@ A
int

A D
	creatorId

E N
)

N O
;

O P
Task 
< 
IEnumerable 
< 
	Objective "
>" #
># $(
GetObjectivesByAssigneeAsync% A
(A B
intB E

assigneeIdF P
)P Q
;Q R
Task 
< 
	Objective 
>  
CreateObjectiveAsync ,
(, -
	Objective- 6
	objective7 @
)@ A
;A B
Task 
< 
	Objective 
>  
UpdateObjectiveAsync ,
(, -
	Objective- 6
	objective7 @
)@ A
;A B
Task 
< 
bool 
>  
DeleteObjectiveAsync '
(' (
int( +
id, .
). /
;/ 0
Task 
< 
IEnumerable 
< 
	Objective "
>" #
># $.
"GetActiveObjectivesByAssigneeAsync% G
(G H
intH K

assigneeIdL V
)V W
;W X
Task 
< 
IEnumerable 
< 
	Objective "
>" #
># $.
"GetCompletedObjectivesHistoryAsync% G
(G H
intH K

assigneeIdL V
)V W
;W X
Task 
< 
IEnumerable 
< 
	Objective "
>" #
># $2
&GetObjectivesPendingAdminApprovalAsync% K
(K L
)L M
;M N
Task 
< 
bool 
> *
SubmitObjectiveCompletionAsync 1
(1 2
int2 5
objectiveId6 A
,A B
stringC I
completionNotesJ Y
)Y Z
;Z [
Task 
< 
bool 
> +
ApproveObjectiveCompletionAsync 2
(2 3
int3 6
objectiveId7 B
,B C
boolD H

isApprovedI S
,S T
stringU [
approvalNotes\ i
)i j
;j k
} 
} ¡
mD:\Training\Micro Project\MicroProject\OKRManagementSystem\Repositories\Interfaces\INotificationRepository.cs
	namespace 	
OKRManagementSystem
 
. 
Repositories *
.* +

Interfaces+ 5
{ 
public 

	interface #
INotificationRepository ,
{ 
Task 
< 
IEnumerable 
< 
Notification %
>% &
>& ''
GetNotificationsByUserAsync( C
(C D
intD G
userIdH N
)N O
;O P
Task 
< 
IEnumerable 
< 
Notification %
>% &
>& '-
!GetUnreadNotificationsByUserAsync( I
(I J
intJ M
userIdN T
)T U
;U V
Task		 
<		 
Notification		 
>		 #
CreateNotificationAsync		 2
(		2 3
Notification		3 ?
notification		@ L
)		L M
;		M N
Task

 
<

 
Notification

 
>

 
MarkAsReadAsync

 *
(

* +
int

+ .
notificationId

/ =
)

= >
;

> ?
Task 
< 
bool 
> #
DeleteNotificationAsync *
(* +
int+ .
id/ 1
)1 2
;2 3
} 
} ™
lD:\Training\Micro Project\MicroProject\OKRManagementSystem\Repositories\Interfaces\IManagerTeamRepository.cs
	namespace 	
OKRManagementSystem
 
. 
Repositories *
.* +

Interfaces+ 5
{ 
public 

	interface "
IManagerTeamRepository +
{ 
Task 
< 
IEnumerable 
< 
ManagerTeam $
>$ %
>% &,
 GetAllActiveTeamAssignmentsAsync' G
(G H
)H I
;I J
Task		 
<		 
IEnumerable		 
<		 
ManagerTeam		 $
>		$ %
>		% &#
GetTeamByManagerIdAsync		' >
(		> ?
int		? B
	managerId		C L
)		L M
;		M N
Task

 
<

 
IEnumerable

 
<

 
ManagerTeam

 $
>

$ %
>

% &(
GetManagersByEmployeeIdAsync

' C
(

C D
int

D G

employeeId

H R
)

R S
;

S T
Task 
< 
ManagerTeam 
? 
> #
GetManagerTeamByIdAsync 2
(2 3
int3 6
managerTeamId7 D
)D E
;E F
Task 
< 
bool 
> ,
 IsEmployeeAssignedToManagerAsync 3
(3 4
int4 7
	managerId8 A
,A B
intC F

employeeIdG Q
)Q R
;R S
Task 
< 
ManagerTeam 
> %
CreateTeamAssignmentAsync 3
(3 4
ManagerTeam4 ?
managerTeam@ K
)K L
;L M
Task 
< 
ManagerTeam 
> %
UpdateTeamAssignmentAsync 3
(3 4
ManagerTeam4 ?
managerTeam@ K
)K L
;L M
Task 
< 
bool 
> )
DeactivateTeamAssignmentAsync 0
(0 1
int1 4
managerTeamId5 B
,B C
stringD J
?J K
reasonL R
)R S
;S T
Task 
< 
IEnumerable 
< 
User 
> 
> '
GetUnassignedEmployeesAsync  ;
(; <
)< =
;= >
Task 
< 
IEnumerable 
< 
User 
> 
> )
GetManagersWithTeamCountAsync  =
(= >
)> ?
;? @
Task 
< 
int 
> %
GetTeamSizeByManagerAsync +
(+ ,
int, /
	managerId0 9
)9 :
;: ;
} 
} ƒ
jD:\Training\Micro Project\MicroProject\OKRManagementSystem\Repositories\Interfaces\IKeyResultRepository.cs
	namespace 	
OKRManagementSystem
 
. 
Repositories *
.* +

Interfaces+ 5
{ 
public 

	interface  
IKeyResultRepository )
{ 
Task 
< 
IEnumerable 
< 
	KeyResult "
>" #
># $!
GetAllKeyResultsAsync% :
(: ;
); <
;< =
Task 
< 
	KeyResult 
? 
> !
GetKeyResultByIdAsync .
(. /
int/ 2
id3 5
)5 6
;6 7
Task		 
<		 
IEnumerable		 
<		 
	KeyResult		 "
>		" #
>		# $)
GetKeyResultsByObjectiveAsync		% B
(		B C
int		C F
objectiveId		G R
)		R S
;		S T
Task

 
<

 
IEnumerable

 
<

 
	KeyResult

 "
>

" #
>

# $(
GetKeyResultsByAssigneeAsync

% A
(

A B
int

B E

assigneeId

F P
)

P Q
;

Q R
Task 
< 
	KeyResult 
>  
CreateKeyResultAsync ,
(, -
	KeyResult- 6
	keyResult7 @
)@ A
;A B
Task 
< 
	KeyResult 
>  
UpdateKeyResultAsync ,
(, -
	KeyResult- 6
	keyResult7 @
)@ A
;A B
Task 
< 
bool 
>  
DeleteKeyResultAsync '
(' (
int( +
id, .
). /
;/ 0
} 
} ø

nD:\Training\Micro Project\MicroProject\OKRManagementSystem\Repositories\Interfaces\IAdminProgressRepository.cs
	namespace 	
OKRManagementSystem
 
. 
Repositories *
.* +

Interfaces+ 5
{ 
public 

	interface $
IAdminProgressRepository -
{ 
Task 
< 
IEnumerable 
< 
AdminProgress &
>& '
>' (-
!GetPendingObjectivesForAdminAsync) J
(J K
intK N
adminIdO V
)V W
;W X
Task 
< 
AdminProgress 
> $
CreateAdminProgressAsync 4
(4 5
AdminProgress5 B
adminProgressC P
)P Q
;Q R
Task		 
<		 
AdminProgress		 
>		 $
UpdateAdminProgressAsync		 4
(		4 5
AdminProgress		5 B
adminProgress		C P
)		P Q
;		Q R
Task

 
<

 
AdminProgress

 
?

 
>

 ,
 GetAdminProgressByObjectiveAsync

 =
(

= >
int

> A
adminId

B I
,

I J
int

K N
objectiveId

O Z
)

Z [
;

[ \
} 
} Œ$
bD:\Training\Micro Project\MicroProject\OKRManagementSystem\Repositories\AdminProgressRepository.cs
	namespace 	
OKRManagementSystem
 
. 
Repositories *
{ 
public 

class #
AdminProgressRepository (
:) *$
IAdminProgressRepository+ C
{		 
private

 
readonly

  
ApplicationDbContext

 -
_context

. 6
;

6 7
public #
AdminProgressRepository &
(& ' 
ApplicationDbContext' ;
context< C
)C D
{ 	
_context 
= 
context 
; 
} 	
public 
async 
Task 
< 
IEnumerable %
<% &
AdminProgress& 3
>3 4
>4 5-
!GetPendingObjectivesForAdminAsync6 W
(W X
intX [
adminId\ c
)c d
{ 	
return 
await 
_context !
.! "
AdminProgresses" 1
. 
Include 
( 
ap 
=> 
ap !
.! "
	Objective" +
)+ ,
. 
ThenInclude  
(  !
o! "
=># %
o& '
.' (

AssignedTo( 2
)2 3
. 
Include 
( 
ap 
=> 
ap !
.! "
	Objective" +
)+ ,
. 
ThenInclude  
(  !
o! "
=># %
o& '
.' (

KeyResults( 2
)2 3
. 
Where 
( 
ap 
=> 
ap 
.  
AdminId  '
==( *
adminId+ 2
&&3 5
ap6 8
.8 9
Status9 ?
==@ B
AdminProgressStatusC V
.V W
PendingW ^
)^ _
. 
OrderByDescending "
(" #
ap# %
=>& (
ap) +
.+ ,
	CreatedAt, 5
)5 6
. 
ToListAsync 
( 
) 
; 
} 	
public 
async 
Task 
< 
AdminProgress '
>' ($
CreateAdminProgressAsync) A
(A B
AdminProgressB O
adminProgressP ]
)] ^
{ 	
_context 
. 
AdminProgresses $
.$ %
Add% (
(( )
adminProgress) 6
)6 7
;7 8
await   
_context   
.   
SaveChangesAsync   +
(  + ,
)  , -
;  - .
return!! 
adminProgress!!  
;!!  !
}"" 	
public$$ 
async$$ 
Task$$ 
<$$ 
AdminProgress$$ '
>$$' ($
UpdateAdminProgressAsync$$) A
($$A B
AdminProgress$$B O
adminProgress$$P ]
)$$] ^
{%% 	
_context&& 
.&& 
AdminProgresses&& $
.&&$ %
Update&&% +
(&&+ ,
adminProgress&&, 9
)&&9 :
;&&: ;
await'' 
_context'' 
.'' 
SaveChangesAsync'' +
(''+ ,
)'', -
;''- .
return(( 
adminProgress((  
;((  !
})) 	
public++ 
async++ 
Task++ 
<++ 
AdminProgress++ '
?++' (
>++( ),
 GetAdminProgressByObjectiveAsync++* J
(++J K
int++K N
adminId++O V
,++V W
int++X [
objectiveId++\ g
)++g h
{,, 	
return-- 
await-- 
_context-- !
.--! "
AdminProgresses--" 1
... 
Include.. 
(.. 
ap.. 
=>.. 
ap.. !
...! "
	Objective.." +
)..+ ,
.// 
ThenInclude//  
(//  !
o//! "
=>//# %
o//& '
.//' (

AssignedTo//( 2
)//2 3
.00 
FirstOrDefaultAsync00 $
(00$ %
ap00% '
=>00( *
ap00+ -
.00- .
AdminId00. 5
==006 8
adminId009 @
&&00A C
ap00D F
.00F G
ObjectiveId00G R
==00S U
objectiveId00V a
)00a b
;00b c
}11 	
}22 
}33 —r
ED:\Training\Micro Project\MicroProject\OKRManagementSystem\Program.cs
var 
builder 
= 
WebApplication 
. 
CreateBuilder *
(* +
args+ /
)/ 0
;0 1
builder 
. 
Services 
. 
AddControllers 
(  
)  !
;! "
builder 
. 
Services 
. 
AddDbContext 
<  
ApplicationDbContext 2
>2 3
(3 4
options4 ;
=>< >
options 
. 
UseMySql 
( 
builder 
. 
Configuration *
.* +
GetConnectionString+ >
(> ?
$str? R
)R S
,S T
ServerVersionU b
.b c

AutoDetectc m
(m n
buildern u
.u v
Configuration	v É
.
É Ñ!
GetConnectionString
Ñ ó
(
ó ò
$str
ò ´
)
´ ¨
)
¨ ≠
)
≠ Æ
)
Æ Ø
;
Ø ∞
var 
jwtSettings 
= 
builder 
. 
Configuration '
.' (

GetSection( 2
(2 3
$str3 @
)@ A
;A B
var 
	secretKey 
= 
Encoding 
. 
ASCII 
. 
GetBytes '
(' (
jwtSettings( 3
[3 4
$str4 ?
]? @
!@ A
)A B
;B C
builder 
. 
Services 
. 
AddAuthentication "
(" #
options# *
=>+ -
{ 
options 
. %
DefaultAuthenticateScheme !
=" #
JwtBearerDefaults$ 5
.5 6 
AuthenticationScheme6 J
;J K
options 
. "
DefaultChallengeScheme 
=  
JwtBearerDefaults! 2
.2 3 
AuthenticationScheme3 G
;G H
} 
) 
.   
AddJwtBearer   
(   
options   
=>   
{!! 
options"" 
."" %
TokenValidationParameters"" !
=""" #
new""$ '%
TokenValidationParameters""( A
{## 
ValidateIssuer$$ 
=$$ 
true$$ 
,$$ 
ValidIssuer%% 
=%% 
builder%% 
.%% 
Configuration%% '
[%%' (
$str%%( <
]%%< =
,%%= >
ValidateAudience&& 
=&& 
true&& 
,&& 
ValidAudience'' 
='' 
builder'' 
.'' 
Configuration'' )
['') *
$str''* @
]''@ A
,''A B$
ValidateIssuerSigningKey(( 
=(( 
true(( #
,((# $
IssuerSigningKey)) 
=)) 
new))  
SymmetricSecurityKey)) /
())/ 0
Encoding))0 8
.))8 9
ASCII))9 >
.))> ?
GetBytes))? G
())G H
builder))H O
.))O P
Configuration))P ]
[))] ^
$str))^ u
]))u v
)))v w
)))w x
,))x y
ValidateLifetime** 
=** 
true** 
,** 
	ClockSkew++ 
=++ 
TimeSpan++ 
.++ 
Zero++ 
,++ 
RoleClaimType,, 
=,, 

ClaimTypes,, 
.,, 
Role,, #
,,,# $
NameClaimType-- 
=-- 

ClaimTypes-- 
.-- 
NameIdentifier-- -
}.. 
;.. 
}// 
)// 
;// 
builder11 
.11 
Services11 
.11 
AddAuthorization11 !
(11! "
)11" #
;11# $
builder44 
.44 
Services44 
.44 
	AddScoped44 
<44 
IUserRepository44 *
,44* +
UserRepository44, :
>44: ;
(44; <
)44< =
;44= >
builder55 
.55 
Services55 
.55 
	AddScoped55 
<55  
IObjectiveRepository55 /
,55/ 0
ObjectiveRepository551 D
>55D E
(55E F
)55F G
;55G H
builder66 
.66 
Services66 
.66 
	AddScoped66 
<66  
IKeyResultRepository66 /
,66/ 0
KeyResultRepository661 D
>66D E
(66E F
)66F G
;66G H
builder77 
.77 
Services77 
.77 
	AddScoped77 
<77 %
IProgressUpdateRepository77 4
,774 5$
ProgressUpdateRepository776 N
>77N O
(77O P
)77P Q
;77Q R
builder88 
.88 
Services88 
.88 
	AddScoped88 
<88 #
INotificationRepository88 2
,882 3"
NotificationRepository884 J
>88J K
(88K L
)88L M
;88M N
builder99 
.99 
Services99 
.99 
	AddScoped99 
<99 "
IManagerTeamRepository99 1
,991 2!
ManagerTeamRepository993 H
>99H I
(99I J
)99J K
;99K L
builder:: 
.:: 
Services:: 
.:: 
	AddScoped:: 
<:: $
IAdminProgressRepository:: 3
,::3 4#
AdminProgressRepository::5 L
>::L M
(::M N
)::N O
;::O P
builder== 
.== 
Services== 
.== 
	AddScoped== 
<== 
IAuthService== '
,==' (
AuthService==) 4
>==4 5
(==5 6
)==6 7
;==7 8
builder>> 
.>> 
Services>> 
.>> 
	AddScoped>> 
<>> 
IAdminService>> (
,>>( )
AdminService>>* 6
>>>6 7
(>>7 8
)>>8 9
;>>9 :
builder?? 
.?? 
Services?? 
.?? 
	AddScoped?? 
<?? 
IManagerService?? *
,??* +
ManagerService??, :
>??: ;
(??; <
)??< =
;??= >
builder@@ 
.@@ 
Services@@ 
.@@ 
	AddScoped@@ 
<@@ 
IEmployeeService@@ +
,@@+ ,
EmployeeService@@- <
>@@< =
(@@= >
)@@> ?
;@@? @
builderAA 
.AA 
ServicesAA 
.AA 
	AddScopedAA 
<AA  
INotificationServiceAA /
,AA/ 0
NotificationServiceAA1 D
>AAD E
(AAE F
)AAF G
;AAG H
builderBB 
.BB 
ServicesBB 
.BB 
	AddScopedBB 
<BB 
IEmailServiceBB (
,BB( )
EmailServiceBB* 6
>BB6 7
(BB7 8
)BB8 9
;BB9 :
builderCC 
.CC 
ServicesCC 
.CC 
	AddScopedCC 
<CC 
IOtpServiceCC &
,CC& '

OtpServiceCC( 2
>CC2 3
(CC3 4
)CC4 5
;CC5 6
builderEE 
.EE 
ServicesEE 
.EE 
	AddScopedEE 
<EE "
ITeamManagementServiceEE 1
,EE1 2!
TeamManagementServiceEE3 H
>EEH I
(EEI J
)EEJ K
;EEK L
builderFF 
.FF 
ServicesFF 
.FF 
	AddScopedFF 
<FF "
IManagerTeamRepositoryFF 1
,FF1 2!
ManagerTeamRepositoryFF3 H
>FFH I
(FFI J
)FFJ K
;FFK L
stringII 
hashedPasswordII 
=II 
BCryptII 
.II 
NetII "
.II" #
BCryptII# )
.II) *
HashPasswordII* 6
(II6 7
$strII7 B
)IIB C
;IIC D
ConsoleKK 
.KK 
	WriteLineKK 
(KK 
$strKK )
)KK) *
;KK* +
ConsoleLL 
.LL 
	WriteLineLL 
(LL 
hashedPasswordLL  
)LL  !
;LL! "
builderNN 
.NN 
ServicesNN 
.NN 
AddCorsNN 
(NN 
optionsNN  
=>NN! #
{OO 
optionsPP 
.PP 
	AddPolicyPP 
(PP 
$strPP %
,PP% &
policyPP' -
=>PP. 0
{QQ 
policyRR 
.RR 
WithOriginsRR 
(RR 
$strRR 2
,RR2 3
$strRR4 L
)RRL M
.SS 
AllowAnyHeaderSS 
(SS 
)SS 
.TT 
AllowAnyMethodTT 
(TT 
)TT 
.UU 
AllowCredentialsUU 
(UU 
)UU 
;UU  
}VV 
)VV 
;VV 
}WW 
)WW 
;WW 
builderZZ 
.ZZ 
ServicesZZ 
.ZZ #
AddEndpointsApiExplorerZZ (
(ZZ( )
)ZZ) *
;ZZ* +
builder[[ 
.[[ 
Services[[ 
.[[ 
AddSwaggerGen[[ 
([[ 
c[[  
=>[[! #
{\\ 
c]] 
.]] 

SwaggerDoc]] 
(]] 
$str]] 
,]] 
new]] 
OpenApiInfo]] &
{]]' (
Title]]) .
=]]/ 0
$str]]1 L
,]]L M
Version]]N U
=]]V W
$str]]X \
}]]] ^
)]]^ _
;]]_ `
c`` 
.`` !
AddSecurityDefinition`` 
(`` 
$str`` $
,``$ %
new``& )!
OpenApiSecurityScheme``* ?
{aa 
Descriptionbb 
=bb 
$str	bb ç
,
bbç é
Namecc 
=cc 
$strcc 
,cc 
Indd 

=dd 
ParameterLocationdd 
.dd 
Headerdd %
,dd% &
Typeee 
=ee 
SecuritySchemeTypeee !
.ee! "
ApiKeyee" (
,ee( )
Schemeff 
=ff 
$strff 
}gg 
)gg 
;gg 
cii 
.ii "
AddSecurityRequirementii 
(ii 
newii  &
OpenApiSecurityRequirementii! ;
{jj 
{kk 
newll !
OpenApiSecuritySchemell )
{mm 
	Referencenn 
=nn 
newnn  #
OpenApiReferencenn$ 4
{oo 
Typepp 
=pp 
ReferenceTypepp ,
.pp, -
SecuritySchemepp- ;
,pp; <
Idqq 
=qq 
$strqq %
}rr 
}ss 
,ss 
Arraytt 
.tt 
Emptytt 
<tt 
stringtt "
>tt" #
(tt# $
)tt$ %
}uu 
}vv 
)vv 
;vv 
}ww 
)ww 
;ww 
varyy 
appyy 
=yy 	
builderyy
 
.yy 
Buildyy 
(yy 
)yy 
;yy 
if|| 
(|| 
app|| 
.|| 
Environment|| 
.|| 
IsDevelopment|| !
(||! "
)||" #
)||# $
{}} 
app~~ 
.~~ 

UseSwagger~~ 
(~~ 
)~~ 
;~~ 
app 
. 
UseSwaggerUI 
( 
c 
=> 
{
ÄÄ 
c
ÅÅ 	
.
ÅÅ	 

SwaggerEndpoint
ÅÅ
 
(
ÅÅ 
$str
ÅÅ 4
,
ÅÅ4 5
$str
ÅÅ6 T
)
ÅÅT U
;
ÅÅU V
c
ÇÇ 	
.
ÇÇ	 

RoutePrefix
ÇÇ
 
=
ÇÇ 
$str
ÇÇ !
;
ÇÇ! "
}
ÉÉ 
)
ÉÉ 
;
ÉÉ 
}ÑÑ 
appáá 
.
áá 
UseMiddleware
áá 
<
áá %
ErrorHandlingMiddleware
áá )
>
áá) *
(
áá* +
)
áá+ ,
;
áá, -
appââ 
.
ââ !
UseHttpsRedirection
ââ 
(
ââ 
)
ââ 
;
ââ 
appãã 
.
ãã 
UseCors
ãã 
(
ãã 
$str
ãã 
)
ãã 
;
ãã 
appçç 
.
çç 
UseAuthentication
çç 
(
çç 
)
çç 
;
çç 
appéé 
.
éé 
UseAuthorization
éé 
(
éé 
)
éé 
;
éé 
appêê 
.
êê 
UseMiddleware
êê 
<
êê &
AuthenticationMiddleware
êê *
>
êê* +
(
êê+ ,
)
êê, -
;
êê- .
appíí 
.
íí 
MapControllers
íí 
(
íí 
)
íí 
;
íí 
appîî 
.
îî 
Services
îî 
.
îî 
CreateScope
îî 
(
îî 
)
îî 
.
îî 
ServiceProvider
îî *
.
îî* + 
GetRequiredService
îî+ =
<
îî= >"
ApplicationDbContext
îî> R
>
îîR S
(
îîS T
)
îîT U
.
îîU V
Database
îîV ^
.
îî^ _
Migrate
îî_ f
(
îîf g
)
îîg h
;
îîh i
appóó 
.
óó 
MapGet
óó 

(
óó
 
$str
óó 
,
óó 
(
óó 
)
óó 
=>
óó 
Results
óó #
.
óó# $
Ok
óó$ &
(
óó& '
new
óó' *
{
óó+ ,
status
óó- 3
=
óó4 5
$str
óó6 ?
,
óó? @
	timestamp
óóA J
=
óóK L
DateTime
óóM U
.
óóU V
UtcNow
óóV \
}
óó] ^
)
óó^ _
)
óó_ `
;
óó` a
appöö 
.
öö 
MapGet
öö 

(
öö
 
$str
öö 
,
öö 
(
öö 
)
öö 
=>
öö 
Results
öö 
.
öö 
Redirect
öö &
(
öö& '
$str
öö' 1
)
öö1 2
)
öö2 3
;
öö3 4
appúú 
.
úú 
Run
úú 
(
úú 
)
úú 	
;
úú	 
˝5
ID:\Training\Micro Project\MicroProject\OKRManagementSystem\Models\User.cs
	namespace 	
OKRManagementSystem
 
. 
Models $
{ 
public 

class 
User 
{ 
[ 	
Key	 
] 
public 
int 
UserId 
{ 
get 
;  
set! $
;$ %
}& '
[

 	
Required

	 
,

 
	MaxLength

 
(

 
$num

  
)

  !
]

! "
public 
string 
FullName 
{  
get! $
;$ %
set& )
;) *
}+ ,
=- .
string/ 5
.5 6
Empty6 ;
;; <
[ 	
Required	 
, 
EmailAddress 
]  
public 
string 
Email 
{ 
get !
;! "
set# &
;& '
}( )
=* +
string, 2
.2 3
Empty3 8
;8 9
[ 	
Required	 
] 
public 
string 
PasswordHash "
{# $
get% (
;( )
set* -
;- .
}/ 0
=1 2
string3 9
.9 :
Empty: ?
;? @
public 
Role 
Role 
{ 
get 
; 
set  #
;# $
}% &
=' (
Role) -
.- .
Employee. 6
;6 7
public 
bool 
IsActive 
{ 
get "
;" #
set$ '
;' (
}) *
=+ ,
true- 1
;1 2
public 
bool 
IsTemporaryPassword '
{( )
get* -
;- .
set/ 2
;2 3
}4 5
=6 7
false8 =
;= >
public 
int 
? 
DepartmentId  
{! "
get# &
;& '
set( +
;+ ,
}- .
public 
virtual 

Department !
?! "

Department# -
{. /
get0 3
;3 4
set5 8
;8 9
}: ;
public 
int 
? 
DesignationId !
{" #
get$ '
;' (
set) ,
;, -
}. /
public 
virtual 
Designation "
?" #
Designation$ /
{0 1
get2 5
;5 6
set7 :
;: ;
}< =
public 
DateTime 
	CreatedAt !
{" #
get$ '
;' (
set) ,
;, -
}. /
=0 1
DateTime2 :
.: ;
UtcNow; A
;A B
public 
DateTime 
	UpdatedAt !
{" #
get$ '
;' (
set) ,
;, -
}. /
=0 1
DateTime2 :
.: ;
UtcNow; A
;A B
public"" 
virtual"" 
ICollection"" "
<""" #
	Objective""# ,
>"", -
CreatedObjectives"". ?
{""@ A
get""B E
;""E F
set""G J
;""J K
}""L M
=""N O
new""P S
List""T X
<""X Y
	Objective""Y b
>""b c
(""c d
)""d e
;""e f
public## 
virtual## 
ICollection## "
<##" #
	Objective### ,
>##, -
AssignedObjectives##. @
{##A B
get##C F
;##F G
set##H K
;##K L
}##M N
=##O P
new##Q T
List##U Y
<##Y Z
	Objective##Z c
>##c d
(##d e
)##e f
;##f g
public$$ 
virtual$$ 
ICollection$$ "
<$$" #
	KeyResult$$# ,
>$$, -
AssignedKeyResults$$. @
{$$A B
get$$C F
;$$F G
set$$H K
;$$K L
}$$M N
=$$O P
new$$Q T
List$$U Y
<$$Y Z
	KeyResult$$Z c
>$$c d
($$d e
)$$e f
;$$f g
public%% 
virtual%% 
ICollection%% "
<%%" #
ProgressUpdate%%# 1
>%%1 2
ProgressUpdates%%3 B
{%%C D
get%%E H
;%%H I
set%%J M
;%%M N
}%%O P
=%%Q R
new%%S V
List%%W [
<%%[ \
ProgressUpdate%%\ j
>%%j k
(%%k l
)%%l m
;%%m n
public&& 
virtual&& 
ICollection&& "
<&&" #
Comment&&# *
>&&* +
Comments&&, 4
{&&5 6
get&&7 :
;&&: ;
set&&< ?
;&&? @
}&&A B
=&&C D
new&&E H
List&&I M
<&&M N
Comment&&N U
>&&U V
(&&V W
)&&W X
;&&X Y
public'' 
virtual'' 
ICollection'' "
<''" #
Notification''# /
>''/ 0
Notifications''1 >
{''? @
get''A D
;''D E
set''F I
;''I J
}''K L
=''M N
new''O R
List''S W
<''W X
Notification''X d
>''d e
(''e f
)''f g
;''g h
public)) 
virtual)) 
ICollection)) "
<))" #
ManagerTeam))# .
>)). /
ManagedEmployees))0 @
{))A B
get))C F
;))F G
set))H K
;))K L
}))M N
=))O P
new))Q T
List))U Y
<))Y Z
ManagerTeam))Z e
>))e f
())f g
)))g h
;))h i
public** 
virtual** 
ICollection** "
<**" #
ManagerTeam**# .
>**. /
ManagerAssignments**0 B
{**C D
get**E H
;**H I
set**J M
;**M N
}**O P
=**Q R
new**S V
List**W [
<**[ \
ManagerTeam**\ g
>**g h
(**h i
)**i j
;**j k
public-- 
virtual-- 
ICollection-- "
<--" #
ManagerTeam--# .
>--. /"
TeamAssignmentsCreated--0 F
{--G H
get--I L
;--L M
set--N Q
;--Q R
}--S T
=--U V
new--W Z
List--[ _
<--_ `
ManagerTeam--` k
>--k l
(--l m
)--m n
;--n o
}.. 
}// ”
ID:\Training\Micro Project\MicroProject\OKRManagementSystem\Models\Role.cs
	namespace 	
OKRManagementSystem
 
. 
Models $
{ 
public 

enum 
Role 
{ 
Admin 
= 
$num 
, 
Manager 
= 
$num 
, 
Employee		 
=		 
$num		 
}

 
} ‰
SD:\Training\Micro Project\MicroProject\OKRManagementSystem\Models\ProgressUpdate.cs
	namespace 	
OKRManagementSystem
 
. 
Models $
{ 
public 

enum 
UpdateStatus 
{ 
Pending 
= 
$num 
, 
Approved		 
=		 
$num		 
,		 
Rejected

 
=

 
$num

 
} 
public 

class 
ProgressUpdate 
{ 
[ 	
Key	 
] 
public 
int 
ProgressUpdateId #
{$ %
get& )
;) *
set+ .
;. /
}0 1
[ 	
Required	 
] 
public 
int 
KeyResultId 
{  
get! $
;$ %
set& )
;) *
}+ ,
[ 	
Required	 
] 
public 
int 
UpdatedById 
{  
get! $
;$ %
set& )
;) *
}+ ,
[ 	
Required	 
] 
public 
DateTime 

UpdateDate "
{# $
get% (
;( )
set* -
;- .
}/ 0
[ 	
Required	 
] 
public 
double 
CurrentValue "
{# $
get% (
;( )
set* -
;- .
}/ 0
[ 	
	MaxLength	 
( 
$num 
) 
] 
public 
string 
Comments 
{  
get! $
;$ %
set& )
;) *
}+ ,
=- .
string/ 5
.5 6
Empty6 ;
;; <
public!! 
UpdateStatus!! 
Status!! "
{!!# $
get!!% (
;!!( )
set!!* -
;!!- .
}!!/ 0
=!!1 2
UpdateStatus!!3 ?
.!!? @
Pending!!@ G
;!!G H
public## 
int## 
?## 
ApprovedById##  
{##! "
get### &
;##& '
set##( +
;##+ ,
}##- .
public%% 
DateTime%% 
?%% 
ApprovalDate%% %
{%%& '
get%%( +
;%%+ ,
set%%- 0
;%%0 1
}%%2 3
[(( 	

ForeignKey((	 
((( 
$str(( !
)((! "
]((" #
public)) 
virtual)) 
	KeyResult))  
	KeyResult))! *
{))+ ,
get))- 0
;))0 1
set))2 5
;))5 6
}))7 8
=))9 :
null)); ?
!))? @
;))@ A
[++ 	

ForeignKey++	 
(++ 
$str++ !
)++! "
]++" #
public,, 
virtual,, 
User,, 
	UpdatedBy,, %
{,,& '
get,,( +
;,,+ ,
set,,- 0
;,,0 1
},,2 3
=,,4 5
null,,6 :
!,,: ;
;,,; <
[.. 	

ForeignKey..	 
(.. 
$str.. "
).." #
]..# $
public// 
virtual// 
User// 
?// 

ApprovedBy// '
{//( )
get//* -
;//- .
set/// 2
;//2 3
}//4 5
}00 
}11 Ã
TD:\Training\Micro Project\MicroProject\OKRManagementSystem\Models\OtpVerification.cs
	namespace 	
OKRManagementSystem
 
. 
Models $
{ 
public 

class 
OtpVerification  
{ 
[ 	
Key	 
] 
public		 
int		 
OtpId		 
{		 
get		 
;		 
set		  #
;		# $
}		% &
[ 	
Required	 
, 
EmailAddress 
]  
public 
string 
Email 
{ 
get !
;! "
set# &
;& '
}( )
=* +
string, 2
.2 3
Empty3 8
;8 9
[ 	
Required	 
, 
	MaxLength 
( 
$num 
) 
]  
public 
string 
OtpCode 
{ 
get  #
;# $
set% (
;( )
}* +
=, -
string. 4
.4 5
Empty5 :
;: ;
public 
OtpType 
Type 
{ 
get !
;! "
set# &
;& '
}( )
public 
DateTime 
	ExpiresAt !
{" #
get$ '
;' (
set) ,
;, -
}. /
public 
bool 
IsUsed 
{ 
get  
;  !
set" %
;% &
}' (
=) *
false+ 0
;0 1
public 
DateTime 
	CreatedAt !
{" #
get$ '
;' (
set) ,
;, -
}. /
=0 1
DateTime2 :
.: ;
UtcNow; A
;A B
} 
public 

enum 
OtpType 
{ 
PasswordReset 
, 
EmailVerification 
} 
} ´&
ND:\Training\Micro Project\MicroProject\OKRManagementSystem\Models\Objective.cs
	namespace 	
OKRManagementSystem
 
. 
Models $
{ 
public 

enum 
ObjectiveStatus 
{ 
Planned 
= 
$num 
, 
Active		 
=		 
$num		 
,		 
	Completed

 
=

 
$num

 
,

 
Archived 
= 
$num 
} 
public 

class 
	Objective 
{ 
[ 	
Key	 
] 
public 
int 
ObjectiveId 
{  
get! $
;$ %
set& )
;) *
}+ ,
[ 	
Required	 
] 
[ 	
	MaxLength	 
( 
$num 
) 
] 
public 
string 
Title 
{ 
get !
;! "
set# &
;& '
}( )
=* +
string, 2
.2 3
Empty3 8
;8 9
[ 	
	MaxLength	 
( 
$num 
) 
] 
public 
string 
Description !
{" #
get$ '
;' (
set) ,
;, -
}. /
=0 1
string2 8
.8 9
Empty9 >
;> ?
[ 	
Required	 
] 
public 
DateTime 
	StartDate !
{" #
get$ '
;' (
set) ,
;, -
}. /
[ 	
Required	 
] 
public 
DateTime 
EndDate 
{  !
get" %
;% &
set' *
;* +
}, -
[   	
Required  	 
]   
public!! 
int!! 
CreatedById!! 
{!!  
get!!! $
;!!$ %
set!!& )
;!!) *
}!!+ ,
[## 	
Required##	 
]## 
public$$ 
int$$ 
AssignedToId$$ 
{$$  !
get$$" %
;$$% &
set$$' *
;$$* +
}$$, -
public&& 
ObjectiveStatus&& 
Status&& %
{&&& '
get&&( +
;&&+ ,
set&&- 0
;&&0 1
}&&2 3
=&&4 5
ObjectiveStatus&&6 E
.&&E F
Planned&&F M
;&&M N
public(( 
DateTime(( 
	CreatedAt(( !
{((" #
get(($ '
;((' (
set(() ,
;((, -
}((. /
=((0 1
DateTime((2 :
.((: ;
UtcNow((; A
;((A B
public** 
DateTime** 
	UpdatedAt** !
{**" #
get**$ '
;**' (
set**) ,
;**, -
}**. /
=**0 1
DateTime**2 :
.**: ;
UtcNow**; A
;**A B
public++ 
Priority++ 
Priority++  
{++! "
get++# &
;++& '
set++( +
;+++ ,
}++- .
=++/ 0
Priority++1 9
.++9 :
Medium++: @
;++@ A
[-- 	

ForeignKey--	 
(-- 
$str-- !
)--! "
]--" #
public.. 
virtual.. 
User.. 
	CreatedBy.. %
{..& '
get..( +
;..+ ,
set..- 0
;..0 1
}..2 3
=..4 5
null..6 :
!..: ;
;..; <
[00 	

ForeignKey00	 
(00 
$str00 "
)00" #
]00# $
public11 
virtual11 
User11 

AssignedTo11 &
{11' (
get11) ,
;11, -
set11. 1
;111 2
}113 4
=115 6
null117 ;
!11; <
;11< =
public33 
virtual33 
ICollection33 "
<33" #
	KeyResult33# ,
>33, -

KeyResults33. 8
{339 :
get33; >
;33> ?
set33@ C
;33C D
}33E F
=33G H
new33I L
List33M Q
<33Q R
	KeyResult33R [
>33[ \
(33\ ]
)33] ^
;33^ _
public77 

bool77 
IsManagerCompleted77 "
{77# $
get77% (
;77( )
set77* -
;77- .
}77/ 0
=771 2
false773 8
;778 9
public<< 

bool<< 
IsAdminApproved<< 
{<<  !
get<<" %
;<<% &
set<<' *
;<<* +
}<<, -
=<<. /
false<<0 5
;<<5 6
}>> 
}?? é
QD:\Training\Micro Project\MicroProject\OKRManagementSystem\Models\Notification.cs
	namespace 	
OKRManagementSystem
 
. 
Models $
{ 
public 

class 
Notification 
{ 
[ 	
Key	 
] 
public		 
int		 
NotificationId		 !
{		" #
get		$ '
;		' (
set		) ,
;		, -
}		. /
[ 	
Required	 
] 
public 
int 
RecipientId 
{  
get! $
;$ %
set& )
;) *
}+ ,
[ 	
Required	 
] 
[ 	
	MaxLength	 
( 
$num 
) 
] 
public 
string 
Message 
{ 
get  #
;# $
set% (
;( )
}* +
=, -
string. 4
.4 5
Empty5 :
;: ;
public 
DateTime 
	CreatedAt !
{" #
get$ '
;' (
set) ,
;, -
}. /
=0 1
DateTime2 :
.: ;
UtcNow; A
;A B
public 
bool 
IsRead 
{ 
get  
;  !
set" %
;% &
}' (
=) *
false+ 0
;0 1
public 
int 
? 
RelatedEntityId #
{$ %
get& )
;) *
set+ .
;. /
}0 1
[ 	

ForeignKey	 
( 
$str !
)! "
]" #
public 
virtual 
User 
	Recipient %
{& '
get( +
;+ ,
set- 0
;0 1
}2 3
=4 5
null6 :
!: ;
;; <
} 
} Ã
PD:\Training\Micro Project\MicroProject\OKRManagementSystem\Models\ManagerTeam.cs
	namespace 	
OKRManagementSystem
 
. 
Models $
{ 
public 

class 
ManagerTeam 
{ 
[		 	
Key			 
]		 
public

 
int

 
ManagerTeamId

  
{

! "
get

# &
;

& '
set

( +
;

+ ,
}

- .
[ 	
Required	 
] 
[ 	

ForeignKey	 
( 
$str 
) 
] 
public 
int 
	ManagerId 
{ 
get "
;" #
set$ '
;' (
}) *
public 
virtual 
User 
Manager #
{$ %
get& )
;) *
set+ .
;. /
}0 1
=2 3
null4 8
!8 9
;9 :
[ 	
Required	 
] 
[ 	

ForeignKey	 
( 
$str 
) 
]  
public 
int 

EmployeeId 
{ 
get  #
;# $
set% (
;( )
}* +
public 
virtual 
User 
Employee $
{% &
get' *
;* +
set, /
;/ 0
}1 2
=3 4
null5 9
!9 :
;: ;
[ 	
Required	 
] 
public 
DateTime 
AssignedDate $
{% &
get' *
;* +
set, /
;/ 0
}1 2
public 
DateTime 
? 
UnassignedDate '
{( )
get* -
;- .
set/ 2
;2 3
}4 5
[ 	
Required	 
] 
public 
bool 
IsActive 
{ 
get "
;" #
set$ '
;' (
}) *
=+ ,
true- 1
;1 2
public 
string 
? 
Notes 
{ 
get "
;" #
set$ '
;' (
}) *
public   
DateTime   
	CreatedAt   !
{  " #
get  $ '
;  ' (
set  ) ,
;  , -
}  . /
=  0 1
DateTime  2 :
.  : ;
UtcNow  ; A
;  A B
public!! 
DateTime!! 
	UpdatedAt!! !
{!!" #
get!!$ '
;!!' (
set!!) ,
;!!, -
}!!. /
=!!0 1
DateTime!!2 :
.!!: ;
UtcNow!!; A
;!!A B
[## 	

ForeignKey##	 
(## 
$str##  
)##  !
]##! "
public$$ 
int$$ 
AssignedByAdminId$$ $
{$$% &
get$$' *
;$$* +
set$$, /
;$$/ 0
}$$1 2
public%% 
virtual%% 
User%% 
AssignedByAdmin%% +
{%%, -
get%%. 1
;%%1 2
set%%3 6
;%%6 7
}%%8 9
=%%: ;
null%%< @
!%%@ A
;%%A B
}&& 
}'' (
ND:\Training\Micro Project\MicroProject\OKRManagementSystem\Models\KeyResult.cs
	namespace 	
OKRManagementSystem
 
. 
Models $
{ 
public 

enum 

TargetType 
{ 
Number 
= 
$num 
, 

Percentage		 
=		 
$num		 
}

 
public 

enum 
KRStatus 
{ 

NotStarted 
= 
$num 
, 

InProgress 
= 
$num 
, 
	Completed 
= 
$num 
} 
public 

enum 
Priority 
{ 
Low 
= 
$num 
, 
Medium 
= 
$num 
, 
High 
= 
$num 
, 
Critical 
= 
$num 
} 
public 

class 
	KeyResult 
{ 
[ 	
Key	 
] 
public 
int 
KeyResultId 
{  
get! $
;$ %
set& )
;) *
}+ ,
[ 	
Required	 
] 
public 
int 
ObjectiveId 
{  
get! $
;$ %
set& )
;) *
}+ ,
[!! 	
Required!!	 
]!! 
["" 	
	MaxLength""	 
("" 
$num"" 
)"" 
]"" 
public## 
string## 
Title## 
{## 
get## !
;##! "
set### &
;##& '
}##( )
=##* +
string##, 2
.##2 3
Empty##3 8
;##8 9
public$$ 
Priority$$ 
Priority$$  
{$$! "
get$$# &
;$$& '
set$$( +
;$$+ ,
}$$- .
=$$/ 0
Priority$$1 9
.$$9 :
Medium$$: @
;$$@ A
[%% 	
Required%%	 
]%% 
public&& 

TargetType&& 

TargetType&& $
{&&% &
get&&' *
;&&* +
set&&, /
;&&/ 0
}&&1 2
[(( 	
Required((	 
](( 
public)) 
double)) 
TargetValue)) !
{))" #
get))$ '
;))' (
set))) ,
;)), -
})). /
public++ 
double++ 
CurrentValue++ "
{++# $
get++% (
;++( )
set++* -
;++- .
}++/ 0
=++1 2
$num++3 4
;++4 5
[-- 	
Required--	 
]-- 
public.. 
int.. 
AssignedToId.. 
{..  !
get.." %
;..% &
set..' *
;..* +
}.., -
public00 
KRStatus00 
Status00 
{00  
get00! $
;00$ %
set00& )
;00) *
}00+ ,
=00- .
KRStatus00/ 7
.007 8

NotStarted008 B
;00B C
public22 
DateTime22 
	CreatedAt22 !
{22" #
get22$ '
;22' (
set22) ,
;22, -
}22. /
=220 1
DateTime222 :
.22: ;
UtcNow22; A
;22A B
public44 
DateTime44 
	UpdatedAt44 !
{44" #
get44$ '
;44' (
set44) ,
;44, -
}44. /
=440 1
DateTime442 :
.44: ;
UtcNow44; A
;44A B
[77 	

ForeignKey77	 
(77 
$str77 !
)77! "
]77" #
public88 
virtual88 
	Objective88  
	Objective88! *
{88+ ,
get88- 0
;880 1
set882 5
;885 6
}887 8
=889 :
null88; ?
!88? @
;88@ A
[:: 	

ForeignKey::	 
(:: 
$str:: "
)::" #
]::# $
public;; 
virtual;; 
User;; 

AssignedTo;; &
{;;' (
get;;) ,
;;;, -
set;;. 1
;;;1 2
};;3 4
=;;5 6
null;;7 ;
!;;; <
;;;< =
public== 
virtual== 
ICollection== "
<==" #
ProgressUpdate==# 1
>==1 2
ProgressUpdates==3 B
{==C D
get==E H
;==H I
set==J M
;==M N
}==O P
===Q R
new==S V
List==W [
<==[ \
ProgressUpdate==\ j
>==j k
(==k l
)==l m
;==m n
public>> 
virtual>> 
ICollection>> "
<>>" #
Comment>># *
>>>* +
Comments>>, 4
{>>5 6
get>>7 :
;>>: ;
set>>< ?
;>>? @
}>>A B
=>>C D
new>>E H
List>>I M
<>>M N
Comment>>N U
>>>U V
(>>V W
)>>W X
;>>X Y
}?? 
}@@ ¨
PD:\Training\Micro Project\MicroProject\OKRManagementSystem\Models\Designation.cs
	namespace 	
OKRManagementSystem
 
. 
Models $
{ 
public 

class 
Designation 
{ 
[ 	
Key	 
] 
public		 
int		 
DesignationId		  
{		! "
get		# &
;		& '
set		( +
;		+ ,
}		- .
[ 	
Required	 
, 
	MaxLength 
( 
$num  
)  !
]! "
public 
string 
Title 
{ 
get !
;! "
set# &
;& '
}( )
=* +
string, 2
.2 3
Empty3 8
;8 9
[ 	
	MaxLength	 
( 
$num 
) 
] 
public 
string 
? 
Description "
{# $
get% (
;( )
set* -
;- .
}/ 0
public 
bool 
IsActive 
{ 
get "
;" #
set$ '
;' (
}) *
=+ ,
true- 1
;1 2
public 
DateTime 
	CreatedAt !
{" #
get$ '
;' (
set) ,
;, -
}. /
=0 1
DateTime2 :
.: ;
UtcNow; A
;A B
public 
virtual 
ICollection "
<" #
User# '
>' (
Users) .
{/ 0
get1 4
;4 5
set6 9
;9 :
}; <
== >
new? B
ListC G
<G H
UserH L
>L M
(M N
)N O
;O P
} 
} ®
OD:\Training\Micro Project\MicroProject\OKRManagementSystem\Models\Department.cs
	namespace 	
OKRManagementSystem
 
. 
Models $
{ 
public 

class 

Department 
{ 
[ 	
Key	 
] 
public 
int 
DepartmentId 
{  !
get" %
;% &
set' *
;* +
}, -
[

 	
Required

	 
,

 
	MaxLength

 
(

 
$num

  
)

  !
]

! "
public 
string 
Name 
{ 
get  
;  !
set" %
;% &
}' (
=) *
string+ 1
.1 2
Empty2 7
;7 8
[ 	
	MaxLength	 
( 
$num 
) 
] 
public 
string 
? 
Description "
{# $
get% (
;( )
set* -
;- .
}/ 0
public 
bool 
IsActive 
{ 
get "
;" #
set$ '
;' (
}) *
=+ ,
true- 1
;1 2
public 
DateTime 
	CreatedAt !
{" #
get$ '
;' (
set) ,
;, -
}. /
=0 1
DateTime2 :
.: ;
UtcNow; A
;A B
public 
virtual 
ICollection "
<" #
User# '
>' (
Users) .
{/ 0
get1 4
;4 5
set6 9
;9 :
}; <
== >
new? B
ListC G
<G H
UserH L
>L M
(M N
)N O
;O P
} 
} ∑
LD:\Training\Micro Project\MicroProject\OKRManagementSystem\Models\Comment.cs
	namespace 	
OKRManagementSystem
 
. 
Models $
{ 
public 

class 
Comment 
{ 
[ 	
Key	 
] 
public		 
int		 
	CommentId		 
{		 
get		 "
;		" #
set		$ '
;		' (
}		) *
[ 	
Required	 
] 
public 
int 
KeyResultId 
{  
get! $
;$ %
set& )
;) *
}+ ,
[ 	
Required	 
] 
public 
int 
CommenterId 
{  
get! $
;$ %
set& )
;) *
}+ ,
[ 	
Required	 
] 
[ 	
	MaxLength	 
( 
$num 
) 
] 
public 
string 
CommentText !
{" #
get$ '
;' (
set) ,
;, -
}. /
=0 1
string2 8
.8 9
Empty9 >
;> ?
public 
DateTime 
CommentDate #
{$ %
get& )
;) *
set+ .
;. /
}0 1
=2 3
DateTime4 <
.< =
UtcNow= C
;C D
[ 	

ForeignKey	 
( 
$str !
)! "
]" #
public 
virtual 
	KeyResult  
	KeyResult! *
{+ ,
get- 0
;0 1
set2 5
;5 6
}7 8
=9 :
null; ?
!? @
;@ A
[ 	

ForeignKey	 
( 
$str !
)! "
]" #
public 
virtual 
User 
	Commenter %
{& '
get( +
;+ ,
set- 0
;0 1
}2 3
=4 5
null6 :
!: ;
;; <
} 
} Æ
RD:\Training\Micro Project\MicroProject\OKRManagementSystem\Models\AdminProgress.cs
	namespace 	
OKRManagementSystem
 
. 
Models $
{ 
public 

class 
AdminProgress 
{ 
[ 	
Key	 
] 
public 
int 
AdminProgressId "
{# $
get% (
;( )
set* -
;- .
}/ 0
public

 
int

 
AdminId

 
{

 
get

  
;

  !
set

" %
;

% &
}

' (
public 
virtual 
User 
Admin !
{" #
get$ '
;' (
set) ,
;, -
}. /
=0 1
null2 6
!6 7
;7 8
public 
int 
ObjectiveId 
{  
get! $
;$ %
set& )
;) *
}+ ,
public 
virtual 
	Objective  
	Objective! *
{+ ,
get- 0
;0 1
set2 5
;5 6
}7 8
=9 :
null; ?
!? @
;@ A
public 
AdminProgressStatus "
Status# )
{* +
get, /
;/ 0
set1 4
;4 5
}6 7
=8 9
AdminProgressStatus: M
.M N
PendingN U
;U V
public 
string 
? 
Comments 
{  !
get" %
;% &
set' *
;* +
}, -
public 
DateTime 
? 
ApprovalDate %
{& '
get( +
;+ ,
set- 0
;0 1
}2 3
public 
DateTime 
	CreatedAt !
{" #
get$ '
;' (
set) ,
;, -
}. /
=0 1
DateTime2 :
.: ;
UtcNow; A
;A B
} 
public 

enum 
AdminProgressStatus #
{ 
Pending 
, 
Approved 
, 
NeedsRevision 
} 
} áµ
iD:\Training\Micro Project\MicroProject\OKRManagementSystem\Migrations\20250917070434_InitialMigrations.cs
	namespace		 	
OKRManagementSystem		
 
.		 

Migrations		 (
{

 
public 

partial 
class 
InitialMigrations *
:+ ,
	Migration- 6
{ 
	protected 
override 
void 
Up  "
(" #
MigrationBuilder# 3
migrationBuilder4 D
)D E
{ 	
migrationBuilder 
. 
AlterDatabase *
(* +
)+ ,
. 

Annotation 
( 
$str +
,+ ,
$str- 6
)6 7
;7 8
migrationBuilder 
. 
CreateTable (
(( )
name 
: 
$str #
,# $
columns 
: 
table 
=> !
new" %
{ 
DepartmentId  
=! "
table# (
.( )
Column) /
</ 0
int0 3
>3 4
(4 5
type5 9
:9 :
$str; @
,@ A
nullableB J
:J K
falseL Q
)Q R
. 

Annotation #
(# $
$str$ C
,C D(
MySqlValueGenerationStrategyE a
.a b
IdentityColumnb p
)p q
,q r
Name 
= 
table  
.  !
Column! '
<' (
string( .
>. /
(/ 0
type0 4
:4 5
$str6 D
,D E
	maxLengthF O
:O P
$numQ T
,T U
nullableV ^
:^ _
false` e
)e f
. 

Annotation #
(# $
$str$ 3
,3 4
$str5 >
)> ?
,? @
Description 
=  !
table" '
.' (
Column( .
<. /
string/ 5
>5 6
(6 7
type7 ;
:; <
$str= K
,K L
	maxLengthM V
:V W
$numX [
,[ \
nullable] e
:e f
trueg k
)k l
. 

Annotation #
(# $
$str$ 3
,3 4
$str5 >
)> ?
,? @
IsActive 
= 
table $
.$ %
Column% +
<+ ,
bool, 0
>0 1
(1 2
type2 6
:6 7
$str8 D
,D E
nullableF N
:N O
falseP U
)U V
,V W
	CreatedAt 
= 
table  %
.% &
Column& ,
<, -
DateTime- 5
>5 6
(6 7
type7 ;
:; <
$str= J
,J K
nullableL T
:T U
falseV [
)[ \
}   
,   
constraints!! 
:!! 
table!! "
=>!!# %
{"" 
table## 
.## 

PrimaryKey## $
(##$ %
$str##% 5
,##5 6
x##7 8
=>##9 ;
x##< =
.##= >
DepartmentId##> J
)##J K
;##K L
}$$ 
)$$ 
.%% 

Annotation%% 
(%% 
$str%% +
,%%+ ,
$str%%- 6
)%%6 7
;%%7 8
migrationBuilder'' 
.'' 
CreateTable'' (
(''( )
name(( 
:(( 
$str(( $
,(($ %
columns)) 
:)) 
table)) 
=>)) !
new))" %
{** 
DesignationId++ !
=++" #
table++$ )
.++) *
Column++* 0
<++0 1
int++1 4
>++4 5
(++5 6
type++6 :
:++: ;
$str++< A
,++A B
nullable++C K
:++K L
false++M R
)++R S
.,, 

Annotation,, #
(,,# $
$str,,$ C
,,,C D(
MySqlValueGenerationStrategy,,E a
.,,a b
IdentityColumn,,b p
),,p q
,,,q r
Title-- 
=-- 
table-- !
.--! "
Column--" (
<--( )
string--) /
>--/ 0
(--0 1
type--1 5
:--5 6
$str--7 E
,--E F
	maxLength--G P
:--P Q
$num--R U
,--U V
nullable--W _
:--_ `
false--a f
)--f g
... 

Annotation.. #
(..# $
$str..$ 3
,..3 4
$str..5 >
)..> ?
,..? @
Description// 
=//  !
table//" '
.//' (
Column//( .
<//. /
string/// 5
>//5 6
(//6 7
type//7 ;
://; <
$str//= K
,//K L
	maxLength//M V
://V W
$num//X [
,//[ \
nullable//] e
://e f
true//g k
)//k l
.00 

Annotation00 #
(00# $
$str00$ 3
,003 4
$str005 >
)00> ?
,00? @
IsActive11 
=11 
table11 $
.11$ %
Column11% +
<11+ ,
bool11, 0
>110 1
(111 2
type112 6
:116 7
$str118 D
,11D E
nullable11F N
:11N O
false11P U
)11U V
,11V W
	CreatedAt22 
=22 
table22  %
.22% &
Column22& ,
<22, -
DateTime22- 5
>225 6
(226 7
type227 ;
:22; <
$str22= J
,22J K
nullable22L T
:22T U
false22V [
)22[ \
}33 
,33 
constraints44 
:44 
table44 "
=>44# %
{55 
table66 
.66 

PrimaryKey66 $
(66$ %
$str66% 6
,666 7
x668 9
=>66: <
x66= >
.66> ?
DesignationId66? L
)66L M
;66M N
}77 
)77 
.88 

Annotation88 
(88 
$str88 +
,88+ ,
$str88- 6
)886 7
;887 8
migrationBuilder:: 
.:: 
CreateTable:: (
(::( )
name;; 
:;; 
$str;; (
,;;( )
columns<< 
:<< 
table<< 
=><< !
new<<" %
{== 
OtpId>> 
=>> 
table>> !
.>>! "
Column>>" (
<>>( )
int>>) ,
>>>, -
(>>- .
type>>. 2
:>>2 3
$str>>4 9
,>>9 :
nullable>>; C
:>>C D
false>>E J
)>>J K
.?? 

Annotation?? #
(??# $
$str??$ C
,??C D(
MySqlValueGenerationStrategy??E a
.??a b
IdentityColumn??b p
)??p q
,??q r
Email@@ 
=@@ 
table@@ !
.@@! "
Column@@" (
<@@( )
string@@) /
>@@/ 0
(@@0 1
type@@1 5
:@@5 6
$str@@7 A
,@@A B
nullable@@C K
:@@K L
false@@M R
)@@R S
.AA 

AnnotationAA #
(AA# $
$strAA$ 3
,AA3 4
$strAA5 >
)AA> ?
,AA? @
OtpCodeBB 
=BB 
tableBB #
.BB# $
ColumnBB$ *
<BB* +
stringBB+ 1
>BB1 2
(BB2 3
typeBB3 7
:BB7 8
$strBB9 E
,BBE F
	maxLengthBBG P
:BBP Q
$numBBR S
,BBS T
nullableBBU ]
:BB] ^
falseBB_ d
)BBd e
.CC 

AnnotationCC #
(CC# $
$strCC$ 3
,CC3 4
$strCC5 >
)CC> ?
,CC? @
TypeDD 
=DD 
tableDD  
.DD  !
ColumnDD! '
<DD' (
intDD( +
>DD+ ,
(DD, -
typeDD- 1
:DD1 2
$strDD3 8
,DD8 9
nullableDD: B
:DDB C
falseDDD I
)DDI J
,DDJ K
	ExpiresAtEE 
=EE 
tableEE  %
.EE% &
ColumnEE& ,
<EE, -
DateTimeEE- 5
>EE5 6
(EE6 7
typeEE7 ;
:EE; <
$strEE= J
,EEJ K
nullableEEL T
:EET U
falseEEV [
)EE[ \
,EE\ ]
IsUsedFF 
=FF 
tableFF "
.FF" #
ColumnFF# )
<FF) *
boolFF* .
>FF. /
(FF/ 0
typeFF0 4
:FF4 5
$strFF6 B
,FFB C
nullableFFD L
:FFL M
falseFFN S
)FFS T
,FFT U
	CreatedAtGG 
=GG 
tableGG  %
.GG% &
ColumnGG& ,
<GG, -
DateTimeGG- 5
>GG5 6
(GG6 7
typeGG7 ;
:GG; <
$strGG= J
,GGJ K
nullableGGL T
:GGT U
falseGGV [
)GG[ \
}HH 
,HH 
constraintsII 
:II 
tableII "
=>II# %
{JJ 
tableKK 
.KK 

PrimaryKeyKK $
(KK$ %
$strKK% :
,KK: ;
xKK< =
=>KK> @
xKKA B
.KKB C
OtpIdKKC H
)KKH I
;KKI J
}LL 
)LL 
.MM 

AnnotationMM 
(MM 
$strMM +
,MM+ ,
$strMM- 6
)MM6 7
;MM7 8
migrationBuilderOO 
.OO 
CreateTableOO (
(OO( )
namePP 
:PP 
$strPP 
,PP 
columnsQQ 
:QQ 
tableQQ 
=>QQ !
newQQ" %
{RR 
UserIdSS 
=SS 
tableSS "
.SS" #
ColumnSS# )
<SS) *
intSS* -
>SS- .
(SS. /
typeSS/ 3
:SS3 4
$strSS5 :
,SS: ;
nullableSS< D
:SSD E
falseSSF K
)SSK L
.TT 

AnnotationTT #
(TT# $
$strTT$ C
,TTC D(
MySqlValueGenerationStrategyTTE a
.TTa b
IdentityColumnTTb p
)TTp q
,TTq r
FullNameUU 
=UU 
tableUU $
.UU$ %
ColumnUU% +
<UU+ ,
stringUU, 2
>UU2 3
(UU3 4
typeUU4 8
:UU8 9
$strUU: H
,UUH I
	maxLengthUUJ S
:UUS T
$numUUU X
,UUX Y
nullableUUZ b
:UUb c
falseUUd i
)UUi j
.VV 

AnnotationVV #
(VV# $
$strVV$ 3
,VV3 4
$strVV5 >
)VV> ?
,VV? @
EmailWW 
=WW 
tableWW !
.WW! "
ColumnWW" (
<WW( )
stringWW) /
>WW/ 0
(WW0 1
typeWW1 5
:WW5 6
$strWW7 E
,WWE F
nullableWWG O
:WWO P
falseWWQ V
)WWV W
.XX 

AnnotationXX #
(XX# $
$strXX$ 3
,XX3 4
$strXX5 >
)XX> ?
,XX? @
PasswordHashYY  
=YY! "
tableYY# (
.YY( )
ColumnYY) /
<YY/ 0
stringYY0 6
>YY6 7
(YY7 8
typeYY8 <
:YY< =
$strYY> H
,YYH I
nullableYYJ R
:YYR S
falseYYT Y
)YYY Z
.ZZ 

AnnotationZZ #
(ZZ# $
$strZZ$ 3
,ZZ3 4
$strZZ5 >
)ZZ> ?
,ZZ? @
Role[[ 
=[[ 
table[[  
.[[  !
Column[[! '
<[[' (
int[[( +
>[[+ ,
([[, -
type[[- 1
:[[1 2
$str[[3 8
,[[8 9
nullable[[: B
:[[B C
false[[D I
)[[I J
,[[J K
IsActive\\ 
=\\ 
table\\ $
.\\$ %
Column\\% +
<\\+ ,
bool\\, 0
>\\0 1
(\\1 2
type\\2 6
:\\6 7
$str\\8 D
,\\D E
nullable\\F N
:\\N O
false\\P U
)\\U V
,\\V W
IsTemporaryPassword]] '
=]]( )
table]]* /
.]]/ 0
Column]]0 6
<]]6 7
bool]]7 ;
>]]; <
(]]< =
type]]= A
:]]A B
$str]]C O
,]]O P
nullable]]Q Y
:]]Y Z
false]][ `
)]]` a
,]]a b
DepartmentId^^  
=^^! "
table^^# (
.^^( )
Column^^) /
<^^/ 0
int^^0 3
>^^3 4
(^^4 5
type^^5 9
:^^9 :
$str^^; @
,^^@ A
nullable^^B J
:^^J K
true^^L P
)^^P Q
,^^Q R
DesignationId__ !
=__" #
table__$ )
.__) *
Column__* 0
<__0 1
int__1 4
>__4 5
(__5 6
type__6 :
:__: ;
$str__< A
,__A B
nullable__C K
:__K L
true__M Q
)__Q R
,__R S
	CreatedAt`` 
=`` 
table``  %
.``% &
Column``& ,
<``, -
DateTime``- 5
>``5 6
(``6 7
type``7 ;
:``; <
$str``= J
,``J K
nullable``L T
:``T U
false``V [
)``[ \
,``\ ]
	UpdatedAtaa 
=aa 
tableaa  %
.aa% &
Columnaa& ,
<aa, -
DateTimeaa- 5
>aa5 6
(aa6 7
typeaa7 ;
:aa; <
$straa= J
,aaJ K
nullableaaL T
:aaT U
falseaaV [
)aa[ \
}bb 
,bb 
constraintscc 
:cc 
tablecc "
=>cc# %
{dd 
tableee 
.ee 

PrimaryKeyee $
(ee$ %
$stree% /
,ee/ 0
xee1 2
=>ee3 5
xee6 7
.ee7 8
UserIdee8 >
)ee> ?
;ee? @
tableff 
.ff 

ForeignKeyff $
(ff$ %
namegg 
:gg 
$strgg A
,ggA B
columnhh 
:hh 
xhh  !
=>hh" $
xhh% &
.hh& '
DepartmentIdhh' 3
,hh3 4
principalTableii &
:ii& '
$strii( 5
,ii5 6
principalColumnjj '
:jj' (
$strjj) 7
,jj7 8
onDeletekk  
:kk  !
ReferentialActionkk" 3
.kk3 4
SetNullkk4 ;
)kk; <
;kk< =
tablell 
.ll 

ForeignKeyll $
(ll$ %
namemm 
:mm 
$strmm C
,mmC D
columnnn 
:nn 
xnn  !
=>nn" $
xnn% &
.nn& '
DesignationIdnn' 4
,nn4 5
principalTableoo &
:oo& '
$stroo( 6
,oo6 7
principalColumnpp '
:pp' (
$strpp) 8
,pp8 9
onDeleteqq  
:qq  !
ReferentialActionqq" 3
.qq3 4
SetNullqq4 ;
)qq; <
;qq< =
}rr 
)rr 
.ss 

Annotationss 
(ss 
$strss +
,ss+ ,
$strss- 6
)ss6 7
;ss7 8
migrationBuilderuu 
.uu 
CreateTableuu (
(uu( )
namevv 
:vv 
$strvv $
,vv$ %
columnsww 
:ww 
tableww 
=>ww !
newww" %
{xx 
ManagerTeamIdyy !
=yy" #
tableyy$ )
.yy) *
Columnyy* 0
<yy0 1
intyy1 4
>yy4 5
(yy5 6
typeyy6 :
:yy: ;
$stryy< A
,yyA B
nullableyyC K
:yyK L
falseyyM R
)yyR S
.zz 

Annotationzz #
(zz# $
$strzz$ C
,zzC D(
MySqlValueGenerationStrategyzzE a
.zza b
IdentityColumnzzb p
)zzp q
,zzq r
	ManagerId{{ 
={{ 
table{{  %
.{{% &
Column{{& ,
<{{, -
int{{- 0
>{{0 1
({{1 2
type{{2 6
:{{6 7
$str{{8 =
,{{= >
nullable{{? G
:{{G H
false{{I N
){{N O
,{{O P

EmployeeId|| 
=||  
table||! &
.||& '
Column||' -
<||- .
int||. 1
>||1 2
(||2 3
type||3 7
:||7 8
$str||9 >
,||> ?
nullable||@ H
:||H I
false||J O
)||O P
,||P Q
AssignedDate}}  
=}}! "
table}}# (
.}}( )
Column}}) /
<}}/ 0
DateTime}}0 8
>}}8 9
(}}9 :
type}}: >
:}}> ?
$str}}@ M
,}}M N
nullable}}O W
:}}W X
false}}Y ^
)}}^ _
,}}_ `
UnassignedDate~~ "
=~~# $
table~~% *
.~~* +
Column~~+ 1
<~~1 2
DateTime~~2 :
>~~: ;
(~~; <
type~~< @
:~~@ A
$str~~B O
,~~O P
nullable~~Q Y
:~~Y Z
true~~[ _
)~~_ `
,~~` a
IsActive 
= 
table $
.$ %
Column% +
<+ ,
bool, 0
>0 1
(1 2
type2 6
:6 7
$str8 D
,D E
nullableF N
:N O
falseP U
)U V
,V W
Notes
ÄÄ 
=
ÄÄ 
table
ÄÄ !
.
ÄÄ! "
Column
ÄÄ" (
<
ÄÄ( )
string
ÄÄ) /
>
ÄÄ/ 0
(
ÄÄ0 1
type
ÄÄ1 5
:
ÄÄ5 6
$str
ÄÄ7 A
,
ÄÄA B
nullable
ÄÄC K
:
ÄÄK L
true
ÄÄM Q
)
ÄÄQ R
.
ÅÅ 

Annotation
ÅÅ #
(
ÅÅ# $
$str
ÅÅ$ 3
,
ÅÅ3 4
$str
ÅÅ5 >
)
ÅÅ> ?
,
ÅÅ? @
	CreatedAt
ÇÇ 
=
ÇÇ 
table
ÇÇ  %
.
ÇÇ% &
Column
ÇÇ& ,
<
ÇÇ, -
DateTime
ÇÇ- 5
>
ÇÇ5 6
(
ÇÇ6 7
type
ÇÇ7 ;
:
ÇÇ; <
$str
ÇÇ= J
,
ÇÇJ K
nullable
ÇÇL T
:
ÇÇT U
false
ÇÇV [
)
ÇÇ[ \
,
ÇÇ\ ]
	UpdatedAt
ÉÉ 
=
ÉÉ 
table
ÉÉ  %
.
ÉÉ% &
Column
ÉÉ& ,
<
ÉÉ, -
DateTime
ÉÉ- 5
>
ÉÉ5 6
(
ÉÉ6 7
type
ÉÉ7 ;
:
ÉÉ; <
$str
ÉÉ= J
,
ÉÉJ K
nullable
ÉÉL T
:
ÉÉT U
false
ÉÉV [
)
ÉÉ[ \
,
ÉÉ\ ]
AssignedByAdminId
ÑÑ %
=
ÑÑ& '
table
ÑÑ( -
.
ÑÑ- .
Column
ÑÑ. 4
<
ÑÑ4 5
int
ÑÑ5 8
>
ÑÑ8 9
(
ÑÑ9 :
type
ÑÑ: >
:
ÑÑ> ?
$str
ÑÑ@ E
,
ÑÑE F
nullable
ÑÑG O
:
ÑÑO P
false
ÑÑQ V
)
ÑÑV W
}
ÖÖ 
,
ÖÖ 
constraints
ÜÜ 
:
ÜÜ 
table
ÜÜ "
=>
ÜÜ# %
{
áá 
table
àà 
.
àà 

PrimaryKey
àà $
(
àà$ %
$str
àà% 6
,
àà6 7
x
àà8 9
=>
àà: <
x
àà= >
.
àà> ?
ManagerTeamId
àà? L
)
ààL M
;
ààM N
table
ââ 
.
ââ 

ForeignKey
ââ $
(
ââ$ %
name
ää 
:
ää 
$str
ää G
,
ääG H
column
ãã 
:
ãã 
x
ãã  !
=>
ãã" $
x
ãã% &
.
ãã& '
AssignedByAdminId
ãã' 8
,
ãã8 9
principalTable
åå &
:
åå& '
$str
åå( /
,
åå/ 0
principalColumn
çç '
:
çç' (
$str
çç) 1
,
çç1 2
onDelete
éé  
:
éé  !
ReferentialAction
éé" 3
.
éé3 4
Restrict
éé4 <
)
éé< =
;
éé= >
table
èè 
.
èè 

ForeignKey
èè $
(
èè$ %
name
êê 
:
êê 
$str
êê @
,
êê@ A
column
ëë 
:
ëë 
x
ëë  !
=>
ëë" $
x
ëë% &
.
ëë& '

EmployeeId
ëë' 1
,
ëë1 2
principalTable
íí &
:
íí& '
$str
íí( /
,
íí/ 0
principalColumn
ìì '
:
ìì' (
$str
ìì) 1
,
ìì1 2
onDelete
îî  
:
îî  !
ReferentialAction
îî" 3
.
îî3 4
Restrict
îî4 <
)
îî< =
;
îî= >
table
ïï 
.
ïï 

ForeignKey
ïï $
(
ïï$ %
name
ññ 
:
ññ 
$str
ññ ?
,
ññ? @
column
óó 
:
óó 
x
óó  !
=>
óó" $
x
óó% &
.
óó& '
	ManagerId
óó' 0
,
óó0 1
principalTable
òò &
:
òò& '
$str
òò( /
,
òò/ 0
principalColumn
ôô '
:
ôô' (
$str
ôô) 1
,
ôô1 2
onDelete
öö  
:
öö  !
ReferentialAction
öö" 3
.
öö3 4
Restrict
öö4 <
)
öö< =
;
öö= >
}
õõ 
)
õõ 
.
úú 

Annotation
úú 
(
úú 
$str
úú +
,
úú+ ,
$str
úú- 6
)
úú6 7
;
úú7 8
migrationBuilder
ûû 
.
ûû 
CreateTable
ûû (
(
ûû( )
name
üü 
:
üü 
$str
üü %
,
üü% &
columns
†† 
:
†† 
table
†† 
=>
†† !
new
††" %
{
°° 
NotificationId
¢¢ "
=
¢¢# $
table
¢¢% *
.
¢¢* +
Column
¢¢+ 1
<
¢¢1 2
int
¢¢2 5
>
¢¢5 6
(
¢¢6 7
type
¢¢7 ;
:
¢¢; <
$str
¢¢= B
,
¢¢B C
nullable
¢¢D L
:
¢¢L M
false
¢¢N S
)
¢¢S T
.
££ 

Annotation
££ #
(
££# $
$str
££$ C
,
££C D*
MySqlValueGenerationStrategy
££E a
.
££a b
IdentityColumn
££b p
)
££p q
,
££q r
RecipientId
§§ 
=
§§  !
table
§§" '
.
§§' (
Column
§§( .
<
§§. /
int
§§/ 2
>
§§2 3
(
§§3 4
type
§§4 8
:
§§8 9
$str
§§: ?
,
§§? @
nullable
§§A I
:
§§I J
false
§§K P
)
§§P Q
,
§§Q R
Message
•• 
=
•• 
table
•• #
.
••# $
Column
••$ *
<
••* +
string
••+ 1
>
••1 2
(
••2 3
type
••3 7
:
••7 8
$str
••9 G
,
••G H
	maxLength
••I R
:
••R S
$num
••T W
,
••W X
nullable
••Y a
:
••a b
false
••c h
)
••h i
.
¶¶ 

Annotation
¶¶ #
(
¶¶# $
$str
¶¶$ 3
,
¶¶3 4
$str
¶¶5 >
)
¶¶> ?
,
¶¶? @
	CreatedAt
ßß 
=
ßß 
table
ßß  %
.
ßß% &
Column
ßß& ,
<
ßß, -
DateTime
ßß- 5
>
ßß5 6
(
ßß6 7
type
ßß7 ;
:
ßß; <
$str
ßß= J
,
ßßJ K
nullable
ßßL T
:
ßßT U
false
ßßV [
)
ßß[ \
,
ßß\ ]
IsRead
®® 
=
®® 
table
®® "
.
®®" #
Column
®®# )
<
®®) *
bool
®®* .
>
®®. /
(
®®/ 0
type
®®0 4
:
®®4 5
$str
®®6 B
,
®®B C
nullable
®®D L
:
®®L M
false
®®N S
)
®®S T
,
®®T U
RelatedEntityId
©© #
=
©©$ %
table
©©& +
.
©©+ ,
Column
©©, 2
<
©©2 3
int
©©3 6
>
©©6 7
(
©©7 8
type
©©8 <
:
©©< =
$str
©©> C
,
©©C D
nullable
©©E M
:
©©M N
true
©©O S
)
©©S T
}
™™ 
,
™™ 
constraints
´´ 
:
´´ 
table
´´ "
=>
´´# %
{
¨¨ 
table
≠≠ 
.
≠≠ 

PrimaryKey
≠≠ $
(
≠≠$ %
$str
≠≠% 7
,
≠≠7 8
x
≠≠9 :
=>
≠≠; =
x
≠≠> ?
.
≠≠? @
NotificationId
≠≠@ N
)
≠≠N O
;
≠≠O P
table
ÆÆ 
.
ÆÆ 

ForeignKey
ÆÆ $
(
ÆÆ$ %
name
ØØ 
:
ØØ 
$str
ØØ B
,
ØØB C
column
∞∞ 
:
∞∞ 
x
∞∞  !
=>
∞∞" $
x
∞∞% &
.
∞∞& '
RecipientId
∞∞' 2
,
∞∞2 3
principalTable
±± &
:
±±& '
$str
±±( /
,
±±/ 0
principalColumn
≤≤ '
:
≤≤' (
$str
≤≤) 1
,
≤≤1 2
onDelete
≥≥  
:
≥≥  !
ReferentialAction
≥≥" 3
.
≥≥3 4
Cascade
≥≥4 ;
)
≥≥; <
;
≥≥< =
}
¥¥ 
)
¥¥ 
.
µµ 

Annotation
µµ 
(
µµ 
$str
µµ +
,
µµ+ ,
$str
µµ- 6
)
µµ6 7
;
µµ7 8
migrationBuilder
∑∑ 
.
∑∑ 
CreateTable
∑∑ (
(
∑∑( )
name
∏∏ 
:
∏∏ 
$str
∏∏ "
,
∏∏" #
columns
ππ 
:
ππ 
table
ππ 
=>
ππ !
new
ππ" %
{
∫∫ 
ObjectiveId
ªª 
=
ªª  !
table
ªª" '
.
ªª' (
Column
ªª( .
<
ªª. /
int
ªª/ 2
>
ªª2 3
(
ªª3 4
type
ªª4 8
:
ªª8 9
$str
ªª: ?
,
ªª? @
nullable
ªªA I
:
ªªI J
false
ªªK P
)
ªªP Q
.
ºº 

Annotation
ºº #
(
ºº# $
$str
ºº$ C
,
ººC D*
MySqlValueGenerationStrategy
ººE a
.
ººa b
IdentityColumn
ººb p
)
ººp q
,
ººq r
Title
ΩΩ 
=
ΩΩ 
table
ΩΩ !
.
ΩΩ! "
Column
ΩΩ" (
<
ΩΩ( )
string
ΩΩ) /
>
ΩΩ/ 0
(
ΩΩ0 1
type
ΩΩ1 5
:
ΩΩ5 6
$str
ΩΩ7 E
,
ΩΩE F
	maxLength
ΩΩG P
:
ΩΩP Q
$num
ΩΩR U
,
ΩΩU V
nullable
ΩΩW _
:
ΩΩ_ `
false
ΩΩa f
)
ΩΩf g
.
ææ 

Annotation
ææ #
(
ææ# $
$str
ææ$ 3
,
ææ3 4
$str
ææ5 >
)
ææ> ?
,
ææ? @
Description
øø 
=
øø  !
table
øø" '
.
øø' (
Column
øø( .
<
øø. /
string
øø/ 5
>
øø5 6
(
øø6 7
type
øø7 ;
:
øø; <
$str
øø= L
,
øøL M
	maxLength
øøN W
:
øøW X
$num
øøY ]
,
øø] ^
nullable
øø_ g
:
øøg h
false
øøi n
)
øøn o
.
¿¿ 

Annotation
¿¿ #
(
¿¿# $
$str
¿¿$ 3
,
¿¿3 4
$str
¿¿5 >
)
¿¿> ?
,
¿¿? @
	StartDate
¡¡ 
=
¡¡ 
table
¡¡  %
.
¡¡% &
Column
¡¡& ,
<
¡¡, -
DateTime
¡¡- 5
>
¡¡5 6
(
¡¡6 7
type
¡¡7 ;
:
¡¡; <
$str
¡¡= J
,
¡¡J K
nullable
¡¡L T
:
¡¡T U
false
¡¡V [
)
¡¡[ \
,
¡¡\ ]
EndDate
¬¬ 
=
¬¬ 
table
¬¬ #
.
¬¬# $
Column
¬¬$ *
<
¬¬* +
DateTime
¬¬+ 3
>
¬¬3 4
(
¬¬4 5
type
¬¬5 9
:
¬¬9 :
$str
¬¬; H
,
¬¬H I
nullable
¬¬J R
:
¬¬R S
false
¬¬T Y
)
¬¬Y Z
,
¬¬Z [
CreatedById
√√ 
=
√√  !
table
√√" '
.
√√' (
Column
√√( .
<
√√. /
int
√√/ 2
>
√√2 3
(
√√3 4
type
√√4 8
:
√√8 9
$str
√√: ?
,
√√? @
nullable
√√A I
:
√√I J
false
√√K P
)
√√P Q
,
√√Q R
AssignedToId
ƒƒ  
=
ƒƒ! "
table
ƒƒ# (
.
ƒƒ( )
Column
ƒƒ) /
<
ƒƒ/ 0
int
ƒƒ0 3
>
ƒƒ3 4
(
ƒƒ4 5
type
ƒƒ5 9
:
ƒƒ9 :
$str
ƒƒ; @
,
ƒƒ@ A
nullable
ƒƒB J
:
ƒƒJ K
false
ƒƒL Q
)
ƒƒQ R
,
ƒƒR S
Status
≈≈ 
=
≈≈ 
table
≈≈ "
.
≈≈" #
Column
≈≈# )
<
≈≈) *
int
≈≈* -
>
≈≈- .
(
≈≈. /
type
≈≈/ 3
:
≈≈3 4
$str
≈≈5 :
,
≈≈: ;
nullable
≈≈< D
:
≈≈D E
false
≈≈F K
)
≈≈K L
,
≈≈L M
	CreatedAt
∆∆ 
=
∆∆ 
table
∆∆  %
.
∆∆% &
Column
∆∆& ,
<
∆∆, -
DateTime
∆∆- 5
>
∆∆5 6
(
∆∆6 7
type
∆∆7 ;
:
∆∆; <
$str
∆∆= J
,
∆∆J K
nullable
∆∆L T
:
∆∆T U
false
∆∆V [
)
∆∆[ \
,
∆∆\ ]
	UpdatedAt
«« 
=
«« 
table
««  %
.
««% &
Column
««& ,
<
««, -
DateTime
««- 5
>
««5 6
(
««6 7
type
««7 ;
:
««; <
$str
««= J
,
««J K
nullable
««L T
:
««T U
false
««V [
)
««[ \
,
««\ ]
Priority
»» 
=
»» 
table
»» $
.
»»$ %
Column
»»% +
<
»»+ ,
int
»», /
>
»»/ 0
(
»»0 1
type
»»1 5
:
»»5 6
$str
»»7 <
,
»»< =
nullable
»»> F
:
»»F G
false
»»H M
)
»»M N
,
»»N O 
IsManagerCompleted
…… &
=
……' (
table
……) .
.
……. /
Column
……/ 5
<
……5 6
bool
……6 :
>
……: ;
(
……; <
type
……< @
:
……@ A
$str
……B N
,
……N O
nullable
……P X
:
……X Y
false
……Z _
)
……_ `
,
……` a
IsAdminApproved
   #
=
  $ %
table
  & +
.
  + ,
Column
  , 2
<
  2 3
bool
  3 7
>
  7 8
(
  8 9
type
  9 =
:
  = >
$str
  ? K
,
  K L
nullable
  M U
:
  U V
false
  W \
)
  \ ]
}
ÀÀ 
,
ÀÀ 
constraints
ÃÃ 
:
ÃÃ 
table
ÃÃ "
=>
ÃÃ# %
{
ÕÕ 
table
ŒŒ 
.
ŒŒ 

PrimaryKey
ŒŒ $
(
ŒŒ$ %
$str
ŒŒ% 4
,
ŒŒ4 5
x
ŒŒ6 7
=>
ŒŒ8 :
x
ŒŒ; <
.
ŒŒ< =
ObjectiveId
ŒŒ= H
)
ŒŒH I
;
ŒŒI J
table
œœ 
.
œœ 

ForeignKey
œœ $
(
œœ$ %
name
–– 
:
–– 
$str
–– @
,
––@ A
column
—— 
:
—— 
x
——  !
=>
——" $
x
——% &
.
——& '
AssignedToId
——' 3
,
——3 4
principalTable
““ &
:
““& '
$str
““( /
,
““/ 0
principalColumn
”” '
:
””' (
$str
””) 1
,
””1 2
onDelete
‘‘  
:
‘‘  !
ReferentialAction
‘‘" 3
.
‘‘3 4
Restrict
‘‘4 <
)
‘‘< =
;
‘‘= >
table
’’ 
.
’’ 

ForeignKey
’’ $
(
’’$ %
name
÷÷ 
:
÷÷ 
$str
÷÷ ?
,
÷÷? @
column
◊◊ 
:
◊◊ 
x
◊◊  !
=>
◊◊" $
x
◊◊% &
.
◊◊& '
CreatedById
◊◊' 2
,
◊◊2 3
principalTable
ÿÿ &
:
ÿÿ& '
$str
ÿÿ( /
,
ÿÿ/ 0
principalColumn
ŸŸ '
:
ŸŸ' (
$str
ŸŸ) 1
,
ŸŸ1 2
onDelete
⁄⁄  
:
⁄⁄  !
ReferentialAction
⁄⁄" 3
.
⁄⁄3 4
Restrict
⁄⁄4 <
)
⁄⁄< =
;
⁄⁄= >
}
€€ 
)
€€ 
.
‹‹ 

Annotation
‹‹ 
(
‹‹ 
$str
‹‹ +
,
‹‹+ ,
$str
‹‹- 6
)
‹‹6 7
;
‹‹7 8
migrationBuilder
ﬁﬁ 
.
ﬁﬁ 
CreateTable
ﬁﬁ (
(
ﬁﬁ( )
name
ﬂﬂ 
:
ﬂﬂ 
$str
ﬂﬂ '
,
ﬂﬂ' (
columns
‡‡ 
:
‡‡ 
table
‡‡ 
=>
‡‡ !
new
‡‡" %
{
·· 
AdminProgressId
‚‚ #
=
‚‚$ %
table
‚‚& +
.
‚‚+ ,
Column
‚‚, 2
<
‚‚2 3
int
‚‚3 6
>
‚‚6 7
(
‚‚7 8
type
‚‚8 <
:
‚‚< =
$str
‚‚> C
,
‚‚C D
nullable
‚‚E M
:
‚‚M N
false
‚‚O T
)
‚‚T U
.
„„ 

Annotation
„„ #
(
„„# $
$str
„„$ C
,
„„C D*
MySqlValueGenerationStrategy
„„E a
.
„„a b
IdentityColumn
„„b p
)
„„p q
,
„„q r
AdminId
‰‰ 
=
‰‰ 
table
‰‰ #
.
‰‰# $
Column
‰‰$ *
<
‰‰* +
int
‰‰+ .
>
‰‰. /
(
‰‰/ 0
type
‰‰0 4
:
‰‰4 5
$str
‰‰6 ;
,
‰‰; <
nullable
‰‰= E
:
‰‰E F
false
‰‰G L
)
‰‰L M
,
‰‰M N
ObjectiveId
ÂÂ 
=
ÂÂ  !
table
ÂÂ" '
.
ÂÂ' (
Column
ÂÂ( .
<
ÂÂ. /
int
ÂÂ/ 2
>
ÂÂ2 3
(
ÂÂ3 4
type
ÂÂ4 8
:
ÂÂ8 9
$str
ÂÂ: ?
,
ÂÂ? @
nullable
ÂÂA I
:
ÂÂI J
false
ÂÂK P
)
ÂÂP Q
,
ÂÂQ R
Status
ÊÊ 
=
ÊÊ 
table
ÊÊ "
.
ÊÊ" #
Column
ÊÊ# )
<
ÊÊ) *
int
ÊÊ* -
>
ÊÊ- .
(
ÊÊ. /
type
ÊÊ/ 3
:
ÊÊ3 4
$str
ÊÊ5 :
,
ÊÊ: ;
nullable
ÊÊ< D
:
ÊÊD E
false
ÊÊF K
)
ÊÊK L
,
ÊÊL M
Comments
ÁÁ 
=
ÁÁ 
table
ÁÁ $
.
ÁÁ$ %
Column
ÁÁ% +
<
ÁÁ+ ,
string
ÁÁ, 2
>
ÁÁ2 3
(
ÁÁ3 4
type
ÁÁ4 8
:
ÁÁ8 9
$str
ÁÁ: D
,
ÁÁD E
nullable
ÁÁF N
:
ÁÁN O
true
ÁÁP T
)
ÁÁT U
.
ËË 

Annotation
ËË #
(
ËË# $
$str
ËË$ 3
,
ËË3 4
$str
ËË5 >
)
ËË> ?
,
ËË? @
ApprovalDate
ÈÈ  
=
ÈÈ! "
table
ÈÈ# (
.
ÈÈ( )
Column
ÈÈ) /
<
ÈÈ/ 0
DateTime
ÈÈ0 8
>
ÈÈ8 9
(
ÈÈ9 :
type
ÈÈ: >
:
ÈÈ> ?
$str
ÈÈ@ M
,
ÈÈM N
nullable
ÈÈO W
:
ÈÈW X
true
ÈÈY ]
)
ÈÈ] ^
,
ÈÈ^ _
	CreatedAt
ÍÍ 
=
ÍÍ 
table
ÍÍ  %
.
ÍÍ% &
Column
ÍÍ& ,
<
ÍÍ, -
DateTime
ÍÍ- 5
>
ÍÍ5 6
(
ÍÍ6 7
type
ÍÍ7 ;
:
ÍÍ; <
$str
ÍÍ= J
,
ÍÍJ K
nullable
ÍÍL T
:
ÍÍT U
false
ÍÍV [
)
ÍÍ[ \
}
ÎÎ 
,
ÎÎ 
constraints
ÏÏ 
:
ÏÏ 
table
ÏÏ "
=>
ÏÏ# %
{
ÌÌ 
table
ÓÓ 
.
ÓÓ 

PrimaryKey
ÓÓ $
(
ÓÓ$ %
$str
ÓÓ% 9
,
ÓÓ9 :
x
ÓÓ; <
=>
ÓÓ= ?
x
ÓÓ@ A
.
ÓÓA B
AdminProgressId
ÓÓB Q
)
ÓÓQ R
;
ÓÓR S
table
ÔÔ 
.
ÔÔ 

ForeignKey
ÔÔ $
(
ÔÔ$ %
name
 
:
 
$str
 I
,
I J
column
ÒÒ 
:
ÒÒ 
x
ÒÒ  !
=>
ÒÒ" $
x
ÒÒ% &
.
ÒÒ& '
ObjectiveId
ÒÒ' 2
,
ÒÒ2 3
principalTable
ÚÚ &
:
ÚÚ& '
$str
ÚÚ( 4
,
ÚÚ4 5
principalColumn
ÛÛ '
:
ÛÛ' (
$str
ÛÛ) 6
,
ÛÛ6 7
onDelete
ÙÙ  
:
ÙÙ  !
ReferentialAction
ÙÙ" 3
.
ÙÙ3 4
Cascade
ÙÙ4 ;
)
ÙÙ; <
;
ÙÙ< =
table
ıı 
.
ıı 

ForeignKey
ıı $
(
ıı$ %
name
ˆˆ 
:
ˆˆ 
$str
ˆˆ @
,
ˆˆ@ A
column
˜˜ 
:
˜˜ 
x
˜˜  !
=>
˜˜" $
x
˜˜% &
.
˜˜& '
AdminId
˜˜' .
,
˜˜. /
principalTable
¯¯ &
:
¯¯& '
$str
¯¯( /
,
¯¯/ 0
principalColumn
˘˘ '
:
˘˘' (
$str
˘˘) 1
,
˘˘1 2
onDelete
˙˙  
:
˙˙  !
ReferentialAction
˙˙" 3
.
˙˙3 4
Restrict
˙˙4 <
)
˙˙< =
;
˙˙= >
}
˚˚ 
)
˚˚ 
.
¸¸ 

Annotation
¸¸ 
(
¸¸ 
$str
¸¸ +
,
¸¸+ ,
$str
¸¸- 6
)
¸¸6 7
;
¸¸7 8
migrationBuilder
˛˛ 
.
˛˛ 
CreateTable
˛˛ (
(
˛˛( )
name
ˇˇ 
:
ˇˇ 
$str
ˇˇ "
,
ˇˇ" #
columns
ÄÄ 
:
ÄÄ 
table
ÄÄ 
=>
ÄÄ !
new
ÄÄ" %
{
ÅÅ 
KeyResultId
ÇÇ 
=
ÇÇ  !
table
ÇÇ" '
.
ÇÇ' (
Column
ÇÇ( .
<
ÇÇ. /
int
ÇÇ/ 2
>
ÇÇ2 3
(
ÇÇ3 4
type
ÇÇ4 8
:
ÇÇ8 9
$str
ÇÇ: ?
,
ÇÇ? @
nullable
ÇÇA I
:
ÇÇI J
false
ÇÇK P
)
ÇÇP Q
.
ÉÉ 

Annotation
ÉÉ #
(
ÉÉ# $
$str
ÉÉ$ C
,
ÉÉC D*
MySqlValueGenerationStrategy
ÉÉE a
.
ÉÉa b
IdentityColumn
ÉÉb p
)
ÉÉp q
,
ÉÉq r
ObjectiveId
ÑÑ 
=
ÑÑ  !
table
ÑÑ" '
.
ÑÑ' (
Column
ÑÑ( .
<
ÑÑ. /
int
ÑÑ/ 2
>
ÑÑ2 3
(
ÑÑ3 4
type
ÑÑ4 8
:
ÑÑ8 9
$str
ÑÑ: ?
,
ÑÑ? @
nullable
ÑÑA I
:
ÑÑI J
false
ÑÑK P
)
ÑÑP Q
,
ÑÑQ R
Title
ÖÖ 
=
ÖÖ 
table
ÖÖ !
.
ÖÖ! "
Column
ÖÖ" (
<
ÖÖ( )
string
ÖÖ) /
>
ÖÖ/ 0
(
ÖÖ0 1
type
ÖÖ1 5
:
ÖÖ5 6
$str
ÖÖ7 E
,
ÖÖE F
	maxLength
ÖÖG P
:
ÖÖP Q
$num
ÖÖR U
,
ÖÖU V
nullable
ÖÖW _
:
ÖÖ_ `
false
ÖÖa f
)
ÖÖf g
.
ÜÜ 

Annotation
ÜÜ #
(
ÜÜ# $
$str
ÜÜ$ 3
,
ÜÜ3 4
$str
ÜÜ5 >
)
ÜÜ> ?
,
ÜÜ? @
Priority
áá 
=
áá 
table
áá $
.
áá$ %
Column
áá% +
<
áá+ ,
int
áá, /
>
áá/ 0
(
áá0 1
type
áá1 5
:
áá5 6
$str
áá7 <
,
áá< =
nullable
áá> F
:
ááF G
false
ááH M
)
ááM N
,
ááN O

TargetType
àà 
=
àà  
table
àà! &
.
àà& '
Column
àà' -
<
àà- .
int
àà. 1
>
àà1 2
(
àà2 3
type
àà3 7
:
àà7 8
$str
àà9 >
,
àà> ?
nullable
àà@ H
:
ààH I
false
ààJ O
)
ààO P
,
ààP Q
TargetValue
ââ 
=
ââ  !
table
ââ" '
.
ââ' (
Column
ââ( .
<
ââ. /
double
ââ/ 5
>
ââ5 6
(
ââ6 7
type
ââ7 ;
:
ââ; <
$str
ââ= E
,
ââE F
	precision
ââG P
:
ââP Q
$num
ââR T
,
ââT U
scale
ââV [
:
ââ[ \
$num
ââ] ^
,
ââ^ _
nullable
ââ` h
:
ââh i
false
ââj o
)
ââo p
,
ââp q
CurrentValue
ää  
=
ää! "
table
ää# (
.
ää( )
Column
ää) /
<
ää/ 0
double
ää0 6
>
ää6 7
(
ää7 8
type
ää8 <
:
ää< =
$str
ää> F
,
ääF G
	precision
ääH Q
:
ääQ R
$num
ääS U
,
ääU V
scale
ääW \
:
ää\ ]
$num
ää^ _
,
ää_ `
nullable
ääa i
:
ääi j
false
ääk p
)
ääp q
,
ääq r
AssignedToId
ãã  
=
ãã! "
table
ãã# (
.
ãã( )
Column
ãã) /
<
ãã/ 0
int
ãã0 3
>
ãã3 4
(
ãã4 5
type
ãã5 9
:
ãã9 :
$str
ãã; @
,
ãã@ A
nullable
ããB J
:
ããJ K
false
ããL Q
)
ããQ R
,
ããR S
Status
åå 
=
åå 
table
åå "
.
åå" #
Column
åå# )
<
åå) *
int
åå* -
>
åå- .
(
åå. /
type
åå/ 3
:
åå3 4
$str
åå5 :
,
åå: ;
nullable
åå< D
:
ååD E
false
ååF K
)
ååK L
,
ååL M
	CreatedAt
çç 
=
çç 
table
çç  %
.
çç% &
Column
çç& ,
<
çç, -
DateTime
çç- 5
>
çç5 6
(
çç6 7
type
çç7 ;
:
çç; <
$str
çç= J
,
ççJ K
nullable
ççL T
:
ççT U
false
ççV [
)
çç[ \
,
çç\ ]
	UpdatedAt
éé 
=
éé 
table
éé  %
.
éé% &
Column
éé& ,
<
éé, -
DateTime
éé- 5
>
éé5 6
(
éé6 7
type
éé7 ;
:
éé; <
$str
éé= J
,
ééJ K
nullable
ééL T
:
ééT U
false
ééV [
)
éé[ \
}
èè 
,
èè 
constraints
êê 
:
êê 
table
êê "
=>
êê# %
{
ëë 
table
íí 
.
íí 

PrimaryKey
íí $
(
íí$ %
$str
íí% 4
,
íí4 5
x
íí6 7
=>
íí8 :
x
íí; <
.
íí< =
KeyResultId
íí= H
)
ííH I
;
ííI J
table
ìì 
.
ìì 

ForeignKey
ìì $
(
ìì$ %
name
îî 
:
îî 
$str
îî D
,
îîD E
column
ïï 
:
ïï 
x
ïï  !
=>
ïï" $
x
ïï% &
.
ïï& '
ObjectiveId
ïï' 2
,
ïï2 3
principalTable
ññ &
:
ññ& '
$str
ññ( 4
,
ññ4 5
principalColumn
óó '
:
óó' (
$str
óó) 6
,
óó6 7
onDelete
òò  
:
òò  !
ReferentialAction
òò" 3
.
òò3 4
Cascade
òò4 ;
)
òò; <
;
òò< =
table
ôô 
.
ôô 

ForeignKey
ôô $
(
ôô$ %
name
öö 
:
öö 
$str
öö @
,
öö@ A
column
õõ 
:
õõ 
x
õõ  !
=>
õõ" $
x
õõ% &
.
õõ& '
AssignedToId
õõ' 3
,
õõ3 4
principalTable
úú &
:
úú& '
$str
úú( /
,
úú/ 0
principalColumn
ùù '
:
ùù' (
$str
ùù) 1
,
ùù1 2
onDelete
ûû  
:
ûû  !
ReferentialAction
ûû" 3
.
ûû3 4
Restrict
ûû4 <
)
ûû< =
;
ûû= >
}
üü 
)
üü 
.
†† 

Annotation
†† 
(
†† 
$str
†† +
,
††+ ,
$str
††- 6
)
††6 7
;
††7 8
migrationBuilder
¢¢ 
.
¢¢ 
CreateTable
¢¢ (
(
¢¢( )
name
££ 
:
££ 
$str
££  
,
££  !
columns
§§ 
:
§§ 
table
§§ 
=>
§§ !
new
§§" %
{
•• 
	CommentId
¶¶ 
=
¶¶ 
table
¶¶  %
.
¶¶% &
Column
¶¶& ,
<
¶¶, -
int
¶¶- 0
>
¶¶0 1
(
¶¶1 2
type
¶¶2 6
:
¶¶6 7
$str
¶¶8 =
,
¶¶= >
nullable
¶¶? G
:
¶¶G H
false
¶¶I N
)
¶¶N O
.
ßß 

Annotation
ßß #
(
ßß# $
$str
ßß$ C
,
ßßC D*
MySqlValueGenerationStrategy
ßßE a
.
ßßa b
IdentityColumn
ßßb p
)
ßßp q
,
ßßq r
KeyResultId
®® 
=
®®  !
table
®®" '
.
®®' (
Column
®®( .
<
®®. /
int
®®/ 2
>
®®2 3
(
®®3 4
type
®®4 8
:
®®8 9
$str
®®: ?
,
®®? @
nullable
®®A I
:
®®I J
false
®®K P
)
®®P Q
,
®®Q R
CommenterId
©© 
=
©©  !
table
©©" '
.
©©' (
Column
©©( .
<
©©. /
int
©©/ 2
>
©©2 3
(
©©3 4
type
©©4 8
:
©©8 9
$str
©©: ?
,
©©? @
nullable
©©A I
:
©©I J
false
©©K P
)
©©P Q
,
©©Q R
CommentText
™™ 
=
™™  !
table
™™" '
.
™™' (
Column
™™( .
<
™™. /
string
™™/ 5
>
™™5 6
(
™™6 7
type
™™7 ;
:
™™; <
$str
™™= L
,
™™L M
	maxLength
™™N W
:
™™W X
$num
™™Y ]
,
™™] ^
nullable
™™_ g
:
™™g h
false
™™i n
)
™™n o
.
´´ 

Annotation
´´ #
(
´´# $
$str
´´$ 3
,
´´3 4
$str
´´5 >
)
´´> ?
,
´´? @
CommentDate
¨¨ 
=
¨¨  !
table
¨¨" '
.
¨¨' (
Column
¨¨( .
<
¨¨. /
DateTime
¨¨/ 7
>
¨¨7 8
(
¨¨8 9
type
¨¨9 =
:
¨¨= >
$str
¨¨? L
,
¨¨L M
nullable
¨¨N V
:
¨¨V W
false
¨¨X ]
)
¨¨] ^
}
≠≠ 
,
≠≠ 
constraints
ÆÆ 
:
ÆÆ 
table
ÆÆ "
=>
ÆÆ# %
{
ØØ 
table
∞∞ 
.
∞∞ 

PrimaryKey
∞∞ $
(
∞∞$ %
$str
∞∞% 2
,
∞∞2 3
x
∞∞4 5
=>
∞∞6 8
x
∞∞9 :
.
∞∞: ;
	CommentId
∞∞; D
)
∞∞D E
;
∞∞E F
table
±± 
.
±± 

ForeignKey
±± $
(
±±$ %
name
≤≤ 
:
≤≤ 
$str
≤≤ B
,
≤≤B C
column
≥≥ 
:
≥≥ 
x
≥≥  !
=>
≥≥" $
x
≥≥% &
.
≥≥& '
KeyResultId
≥≥' 2
,
≥≥2 3
principalTable
¥¥ &
:
¥¥& '
$str
¥¥( 4
,
¥¥4 5
principalColumn
µµ '
:
µµ' (
$str
µµ) 6
,
µµ6 7
onDelete
∂∂  
:
∂∂  !
ReferentialAction
∂∂" 3
.
∂∂3 4
Cascade
∂∂4 ;
)
∂∂; <
;
∂∂< =
table
∑∑ 
.
∑∑ 

ForeignKey
∑∑ $
(
∑∑$ %
name
∏∏ 
:
∏∏ 
$str
∏∏ =
,
∏∏= >
column
ππ 
:
ππ 
x
ππ  !
=>
ππ" $
x
ππ% &
.
ππ& '
CommenterId
ππ' 2
,
ππ2 3
principalTable
∫∫ &
:
∫∫& '
$str
∫∫( /
,
∫∫/ 0
principalColumn
ªª '
:
ªª' (
$str
ªª) 1
,
ªª1 2
onDelete
ºº  
:
ºº  !
ReferentialAction
ºº" 3
.
ºº3 4
Restrict
ºº4 <
)
ºº< =
;
ºº= >
}
ΩΩ 
)
ΩΩ 
.
ææ 

Annotation
ææ 
(
ææ 
$str
ææ +
,
ææ+ ,
$str
ææ- 6
)
ææ6 7
;
ææ7 8
migrationBuilder
¿¿ 
.
¿¿ 
CreateTable
¿¿ (
(
¿¿( )
name
¡¡ 
:
¡¡ 
$str
¡¡ '
,
¡¡' (
columns
¬¬ 
:
¬¬ 
table
¬¬ 
=>
¬¬ !
new
¬¬" %
{
√√ 
ProgressUpdateId
ƒƒ $
=
ƒƒ% &
table
ƒƒ' ,
.
ƒƒ, -
Column
ƒƒ- 3
<
ƒƒ3 4
int
ƒƒ4 7
>
ƒƒ7 8
(
ƒƒ8 9
type
ƒƒ9 =
:
ƒƒ= >
$str
ƒƒ? D
,
ƒƒD E
nullable
ƒƒF N
:
ƒƒN O
false
ƒƒP U
)
ƒƒU V
.
≈≈ 

Annotation
≈≈ #
(
≈≈# $
$str
≈≈$ C
,
≈≈C D*
MySqlValueGenerationStrategy
≈≈E a
.
≈≈a b
IdentityColumn
≈≈b p
)
≈≈p q
,
≈≈q r
KeyResultId
∆∆ 
=
∆∆  !
table
∆∆" '
.
∆∆' (
Column
∆∆( .
<
∆∆. /
int
∆∆/ 2
>
∆∆2 3
(
∆∆3 4
type
∆∆4 8
:
∆∆8 9
$str
∆∆: ?
,
∆∆? @
nullable
∆∆A I
:
∆∆I J
false
∆∆K P
)
∆∆P Q
,
∆∆Q R
UpdatedById
«« 
=
««  !
table
««" '
.
««' (
Column
««( .
<
««. /
int
««/ 2
>
««2 3
(
««3 4
type
««4 8
:
««8 9
$str
««: ?
,
««? @
nullable
««A I
:
««I J
false
««K P
)
««P Q
,
««Q R

UpdateDate
»» 
=
»»  
table
»»! &
.
»»& '
Column
»»' -
<
»»- .
DateTime
»». 6
>
»»6 7
(
»»7 8
type
»»8 <
:
»»< =
$str
»»> K
,
»»K L
nullable
»»M U
:
»»U V
false
»»W \
)
»»\ ]
,
»»] ^
CurrentValue
……  
=
……! "
table
……# (
.
……( )
Column
……) /
<
……/ 0
double
……0 6
>
……6 7
(
……7 8
type
……8 <
:
……< =
$str
……> F
,
……F G
	precision
……H Q
:
……Q R
$num
……S U
,
……U V
scale
……W \
:
……\ ]
$num
……^ _
,
……_ `
nullable
……a i
:
……i j
false
……k p
)
……p q
,
……q r
Comments
   
=
   
table
   $
.
  $ %
Column
  % +
<
  + ,
string
  , 2
>
  2 3
(
  3 4
type
  4 8
:
  8 9
$str
  : H
,
  H I
	maxLength
  J S
:
  S T
$num
  U X
,
  X Y
nullable
  Z b
:
  b c
false
  d i
)
  i j
.
ÀÀ 

Annotation
ÀÀ #
(
ÀÀ# $
$str
ÀÀ$ 3
,
ÀÀ3 4
$str
ÀÀ5 >
)
ÀÀ> ?
,
ÀÀ? @
Status
ÃÃ 
=
ÃÃ 
table
ÃÃ "
.
ÃÃ" #
Column
ÃÃ# )
<
ÃÃ) *
int
ÃÃ* -
>
ÃÃ- .
(
ÃÃ. /
type
ÃÃ/ 3
:
ÃÃ3 4
$str
ÃÃ5 :
,
ÃÃ: ;
nullable
ÃÃ< D
:
ÃÃD E
false
ÃÃF K
)
ÃÃK L
,
ÃÃL M
ApprovedById
ÕÕ  
=
ÕÕ! "
table
ÕÕ# (
.
ÕÕ( )
Column
ÕÕ) /
<
ÕÕ/ 0
int
ÕÕ0 3
>
ÕÕ3 4
(
ÕÕ4 5
type
ÕÕ5 9
:
ÕÕ9 :
$str
ÕÕ; @
,
ÕÕ@ A
nullable
ÕÕB J
:
ÕÕJ K
true
ÕÕL P
)
ÕÕP Q
,
ÕÕQ R
ApprovalDate
ŒŒ  
=
ŒŒ! "
table
ŒŒ# (
.
ŒŒ( )
Column
ŒŒ) /
<
ŒŒ/ 0
DateTime
ŒŒ0 8
>
ŒŒ8 9
(
ŒŒ9 :
type
ŒŒ: >
:
ŒŒ> ?
$str
ŒŒ@ M
,
ŒŒM N
nullable
ŒŒO W
:
ŒŒW X
true
ŒŒY ]
)
ŒŒ] ^
}
œœ 
,
œœ 
constraints
–– 
:
–– 
table
–– "
=>
––# %
{
—— 
table
““ 
.
““ 

PrimaryKey
““ $
(
““$ %
$str
““% 9
,
““9 :
x
““; <
=>
““= ?
x
““@ A
.
““A B
ProgressUpdateId
““B R
)
““R S
;
““S T
table
”” 
.
”” 

ForeignKey
”” $
(
””$ %
name
‘‘ 
:
‘‘ 
$str
‘‘ I
,
‘‘I J
column
’’ 
:
’’ 
x
’’  !
=>
’’" $
x
’’% &
.
’’& '
KeyResultId
’’' 2
,
’’2 3
principalTable
÷÷ &
:
÷÷& '
$str
÷÷( 4
,
÷÷4 5
principalColumn
◊◊ '
:
◊◊' (
$str
◊◊) 6
,
◊◊6 7
onDelete
ÿÿ  
:
ÿÿ  !
ReferentialAction
ÿÿ" 3
.
ÿÿ3 4
Cascade
ÿÿ4 ;
)
ÿÿ; <
;
ÿÿ< =
table
ŸŸ 
.
ŸŸ 

ForeignKey
ŸŸ $
(
ŸŸ$ %
name
⁄⁄ 
:
⁄⁄ 
$str
⁄⁄ E
,
⁄⁄E F
column
€€ 
:
€€ 
x
€€  !
=>
€€" $
x
€€% &
.
€€& '
ApprovedById
€€' 3
,
€€3 4
principalTable
‹‹ &
:
‹‹& '
$str
‹‹( /
,
‹‹/ 0
principalColumn
›› '
:
››' (
$str
››) 1
,
››1 2
onDelete
ﬁﬁ  
:
ﬁﬁ  !
ReferentialAction
ﬁﬁ" 3
.
ﬁﬁ3 4
Restrict
ﬁﬁ4 <
)
ﬁﬁ< =
;
ﬁﬁ= >
table
ﬂﬂ 
.
ﬂﬂ 

ForeignKey
ﬂﬂ $
(
ﬂﬂ$ %
name
‡‡ 
:
‡‡ 
$str
‡‡ D
,
‡‡D E
column
·· 
:
·· 
x
··  !
=>
··" $
x
··% &
.
··& '
UpdatedById
··' 2
,
··2 3
principalTable
‚‚ &
:
‚‚& '
$str
‚‚( /
,
‚‚/ 0
principalColumn
„„ '
:
„„' (
$str
„„) 1
,
„„1 2
onDelete
‰‰  
:
‰‰  !
ReferentialAction
‰‰" 3
.
‰‰3 4
Restrict
‰‰4 <
)
‰‰< =
;
‰‰= >
}
ÂÂ 
)
ÂÂ 
.
ÊÊ 

Annotation
ÊÊ 
(
ÊÊ 
$str
ÊÊ +
,
ÊÊ+ ,
$str
ÊÊ- 6
)
ÊÊ6 7
;
ÊÊ7 8
migrationBuilder
ËË 
.
ËË 

InsertData
ËË '
(
ËË' (
table
ÈÈ 
:
ÈÈ 
$str
ÈÈ $
,
ÈÈ$ %
columns
ÍÍ 
:
ÍÍ 
new
ÍÍ 
[
ÍÍ 
]
ÍÍ 
{
ÍÍ  
$str
ÍÍ! /
,
ÍÍ/ 0
$str
ÍÍ1 <
,
ÍÍ< =
$str
ÍÍ> K
,
ÍÍK L
$str
ÍÍM W
,
ÍÍW X
$str
ÍÍY _
}
ÍÍ` a
,
ÍÍa b
values
ÎÎ 
:
ÎÎ 
new
ÎÎ 
object
ÎÎ "
[
ÎÎ" #
,
ÎÎ# $
]
ÎÎ$ %
{
ÏÏ 
{
ÌÌ 
$num
ÌÌ 
,
ÌÌ 
new
ÌÌ 
DateTime
ÌÌ %
(
ÌÌ% &
$num
ÌÌ& *
,
ÌÌ* +
$num
ÌÌ, -
,
ÌÌ- .
$num
ÌÌ/ 1
,
ÌÌ1 2
$num
ÌÌ3 4
,
ÌÌ4 5
$num
ÌÌ6 7
,
ÌÌ7 8
$num
ÌÌ9 ;
,
ÌÌ; <
$num
ÌÌ= @
,
ÌÌ@ A
DateTimeKind
ÌÌB N
.
ÌÌN O
Utc
ÌÌO R
)
ÌÌR S
.
ÌÌS T
AddTicks
ÌÌT \
(
ÌÌ\ ]
$num
ÌÌ] a
)
ÌÌa b
,
ÌÌb c
$str
ÌÌd s
,
ÌÌs t
true
ÌÌu y
,
ÌÌy z
$strÌÌ{ ì
}ÌÌî ï
,ÌÌï ñ
{
ÓÓ 
$num
ÓÓ 
,
ÓÓ 
new
ÓÓ 
DateTime
ÓÓ %
(
ÓÓ% &
$num
ÓÓ& *
,
ÓÓ* +
$num
ÓÓ, -
,
ÓÓ- .
$num
ÓÓ/ 1
,
ÓÓ1 2
$num
ÓÓ3 4
,
ÓÓ4 5
$num
ÓÓ6 7
,
ÓÓ7 8
$num
ÓÓ9 ;
,
ÓÓ; <
$num
ÓÓ= @
,
ÓÓ@ A
DateTimeKind
ÓÓB N
.
ÓÓN O
Utc
ÓÓO R
)
ÓÓR S
.
ÓÓS T
AddTicks
ÓÓT \
(
ÓÓ\ ]
$num
ÓÓ] a
)
ÓÓa b
,
ÓÓb c
$str
ÓÓd s
,
ÓÓs t
true
ÓÓu y
,
ÓÓy z
$strÓÓ{ å
}ÓÓç é
,ÓÓé è
{
ÔÔ 
$num
ÔÔ 
,
ÔÔ 
new
ÔÔ 
DateTime
ÔÔ %
(
ÔÔ% &
$num
ÔÔ& *
,
ÔÔ* +
$num
ÔÔ, -
,
ÔÔ- .
$num
ÔÔ/ 1
,
ÔÔ1 2
$num
ÔÔ3 4
,
ÔÔ4 5
$num
ÔÔ6 7
,
ÔÔ7 8
$num
ÔÔ9 ;
,
ÔÔ; <
$num
ÔÔ= @
,
ÔÔ@ A
DateTimeKind
ÔÔB N
.
ÔÔN O
Utc
ÔÔO R
)
ÔÔR S
.
ÔÔS T
AddTicks
ÔÔT \
(
ÔÔ\ ]
$num
ÔÔ] a
)
ÔÔa b
,
ÔÔb c
$str
ÔÔd x
,
ÔÔx y
true
ÔÔz ~
,
ÔÔ~ 
$strÔÔÄ â
}ÔÔä ã
,ÔÔã å
{
 
$num
 
,
 
new
 
DateTime
 %
(
% &
$num
& *
,
* +
$num
, -
,
- .
$num
/ 1
,
1 2
$num
3 4
,
4 5
$num
6 7
,
7 8
$num
9 ;
,
; <
$num
= @
,
@ A
DateTimeKind
B N
.
N O
Utc
O R
)
R S
.
S T
AddTicks
T \
(
\ ]
$num
] a
)
a b
,
b c
$str
d z
,
z {
true| Ä
,Ä Å
$strÇ ç
}é è
}
ÒÒ 
)
ÒÒ 
;
ÒÒ 
migrationBuilder
ÛÛ 
.
ÛÛ 

InsertData
ÛÛ '
(
ÛÛ' (
table
ÙÙ 
:
ÙÙ 
$str
ÙÙ %
,
ÙÙ% &
columns
ıı 
:
ıı 
new
ıı 
[
ıı 
]
ıı 
{
ıı  
$str
ıı! 0
,
ıı0 1
$str
ıı2 =
,
ıı= >
$str
ıı? L
,
ııL M
$str
ııN X
,
ııX Y
$str
ııZ a
}
ııb c
,
ııc d
values
ˆˆ 
:
ˆˆ 
new
ˆˆ 
object
ˆˆ "
[
ˆˆ" #
,
ˆˆ# $
]
ˆˆ$ %
{
˜˜ 
{
¯¯ 
$num
¯¯ 
,
¯¯ 
new
¯¯ 
DateTime
¯¯ %
(
¯¯% &
$num
¯¯& *
,
¯¯* +
$num
¯¯, -
,
¯¯- .
$num
¯¯/ 1
,
¯¯1 2
$num
¯¯3 4
,
¯¯4 5
$num
¯¯6 7
,
¯¯7 8
$num
¯¯9 ;
,
¯¯; <
$num
¯¯= @
,
¯¯@ A
DateTimeKind
¯¯B N
.
¯¯N O
Utc
¯¯O R
)
¯¯R S
.
¯¯S T
AddTicks
¯¯T \
(
¯¯\ ]
$num
¯¯] a
)
¯¯a b
,
¯¯b c
$str
¯¯d z
,
¯¯z {
true¯¯| Ä
,¯¯Ä Å
$str¯¯Ç ï
}¯¯ñ ó
,¯¯ó ò
{
˘˘ 
$num
˘˘ 
,
˘˘ 
new
˘˘ 
DateTime
˘˘ %
(
˘˘% &
$num
˘˘& *
,
˘˘* +
$num
˘˘, -
,
˘˘- .
$num
˘˘/ 1
,
˘˘1 2
$num
˘˘3 4
,
˘˘4 5
$num
˘˘6 7
,
˘˘7 8
$num
˘˘9 ;
,
˘˘; <
$num
˘˘= @
,
˘˘@ A
DateTimeKind
˘˘B N
.
˘˘N O
Utc
˘˘O R
)
˘˘R S
.
˘˘S T
AddTicks
˘˘T \
(
˘˘\ ]
$num
˘˘] a
)
˘˘a b
,
˘˘b c
$str˘˘d Å
,˘˘Å Ç
true˘˘É á
,˘˘á à
$str˘˘â £
}˘˘§ •
,˘˘• ¶
{
˙˙ 
$num
˙˙ 
,
˙˙ 
new
˙˙ 
DateTime
˙˙ %
(
˙˙% &
$num
˙˙& *
,
˙˙* +
$num
˙˙, -
,
˙˙- .
$num
˙˙/ 1
,
˙˙1 2
$num
˙˙3 4
,
˙˙4 5
$num
˙˙6 7
,
˙˙7 8
$num
˙˙9 ;
,
˙˙; <
$num
˙˙= @
,
˙˙@ A
DateTimeKind
˙˙B N
.
˙˙N O
Utc
˙˙O R
)
˙˙R S
.
˙˙S T
AddTicks
˙˙T \
(
˙˙\ ]
$num
˙˙] a
)
˙˙a b
,
˙˙b c
$str
˙˙d u
,
˙˙u v
true
˙˙w {
,
˙˙{ |
$str˙˙} à
}˙˙â ä
,˙˙ä ã
{
˚˚ 
$num
˚˚ 
,
˚˚ 
new
˚˚ 
DateTime
˚˚ %
(
˚˚% &
$num
˚˚& *
,
˚˚* +
$num
˚˚, -
,
˚˚- .
$num
˚˚/ 1
,
˚˚1 2
$num
˚˚3 4
,
˚˚4 5
$num
˚˚6 7
,
˚˚7 8
$num
˚˚9 ;
,
˚˚; <
$num
˚˚= @
,
˚˚@ A
DateTimeKind
˚˚B N
.
˚˚N O
Utc
˚˚O R
)
˚˚R S
.
˚˚S T
AddTicks
˚˚T \
(
˚˚\ ]
$num
˚˚] a
)
˚˚a b
,
˚˚b c
$str
˚˚d x
,
˚˚x y
true
˚˚z ~
,
˚˚~ 
$str˚˚Ä ë
}˚˚í ì
,˚˚ì î
{
¸¸ 
$num
¸¸ 
,
¸¸ 
new
¸¸ 
DateTime
¸¸ %
(
¸¸% &
$num
¸¸& *
,
¸¸* +
$num
¸¸, -
,
¸¸- .
$num
¸¸/ 1
,
¸¸1 2
$num
¸¸3 4
,
¸¸4 5
$num
¸¸6 7
,
¸¸7 8
$num
¸¸9 ;
,
¸¸; <
$num
¸¸= @
,
¸¸@ A
DateTimeKind
¸¸B N
.
¸¸N O
Utc
¸¸O R
)
¸¸R S
.
¸¸S T
AddTicks
¸¸T \
(
¸¸\ ]
$num
¸¸] a
)
¸¸a b
,
¸¸b c
$str
¸¸d u
,
¸¸u v
true
¸¸w {
,
¸¸{ |
$str¸¸} ã
}¸¸å ç
,¸¸ç é
{
˝˝ 
$num
˝˝ 
,
˝˝ 
new
˝˝ 
DateTime
˝˝ %
(
˝˝% &
$num
˝˝& *
,
˝˝* +
$num
˝˝, -
,
˝˝- .
$num
˝˝/ 1
,
˝˝1 2
$num
˝˝3 4
,
˝˝4 5
$num
˝˝6 7
,
˝˝7 8
$num
˝˝9 ;
,
˝˝; <
$num
˝˝= @
,
˝˝@ A
DateTimeKind
˝˝B N
.
˝˝N O
Utc
˝˝O R
)
˝˝R S
.
˝˝S T
AddTicks
˝˝T \
(
˝˝\ ]
$num
˝˝] a
)
˝˝a b
,
˝˝b c
$str
˝˝d x
,
˝˝x y
true
˝˝z ~
,
˝˝~ 
$str˝˝Ä ë
}˝˝í ì
}
˛˛ 
)
˛˛ 
;
˛˛ 
migrationBuilder
ÄÄ 
.
ÄÄ 
CreateIndex
ÄÄ (
(
ÄÄ( )
name
ÅÅ 
:
ÅÅ 
$str
ÅÅ >
,
ÅÅ> ?
table
ÇÇ 
:
ÇÇ 
$str
ÇÇ (
,
ÇÇ( )
columns
ÉÉ 
:
ÉÉ 
new
ÉÉ 
[
ÉÉ 
]
ÉÉ 
{
ÉÉ  
$str
ÉÉ! *
,
ÉÉ* +
$str
ÉÉ, 9
}
ÉÉ: ;
,
ÉÉ; <
unique
ÑÑ 
:
ÑÑ 
true
ÑÑ 
)
ÑÑ 
;
ÑÑ 
migrationBuilder
ÜÜ 
.
ÜÜ 
CreateIndex
ÜÜ (
(
ÜÜ( )
name
áá 
:
áá 
$str
áá 6
,
áá6 7
table
àà 
:
àà 
$str
àà (
,
àà( )
column
ââ 
:
ââ 
$str
ââ %
)
ââ% &
;
ââ& '
migrationBuilder
ãã 
.
ãã 
CreateIndex
ãã (
(
ãã( )
name
åå 
:
åå 
$str
åå /
,
åå/ 0
table
çç 
:
çç 
$str
çç !
,
çç! "
column
éé 
:
éé 
$str
éé %
)
éé% &
;
éé& '
migrationBuilder
êê 
.
êê 
CreateIndex
êê (
(
êê( )
name
ëë 
:
ëë 
$str
ëë /
,
ëë/ 0
table
íí 
:
íí 
$str
íí !
,
íí! "
column
ìì 
:
ìì 
$str
ìì %
)
ìì% &
;
ìì& '
migrationBuilder
ïï 
.
ïï 
CreateIndex
ïï (
(
ïï( )
name
ññ 
:
ññ 
$str
ññ 2
,
ññ2 3
table
óó 
:
óó 
$str
óó #
,
óó# $
column
òò 
:
òò 
$str
òò &
)
òò& '
;
òò' (
migrationBuilder
öö 
.
öö 
CreateIndex
öö (
(
öö( )
name
õõ 
:
õõ 
$str
õõ 1
,
õõ1 2
table
úú 
:
úú 
$str
úú #
,
úú# $
column
ùù 
:
ùù 
$str
ùù %
)
ùù% &
;
ùù& '
migrationBuilder
üü 
.
üü 
CreateIndex
üü (
(
üü( )
name
†† 
:
†† 
$str
†† ?
,
††? @
table
°° 
:
°° 
$str
°° %
,
°°% &
columns
¢¢ 
:
¢¢ 
new
¢¢ 
[
¢¢ 
]
¢¢ 
{
¢¢  
$str
¢¢! ,
,
¢¢, -
$str
¢¢. :
,
¢¢: ;
$str
¢¢< F
}
¢¢G H
,
¢¢H I
unique
££ 
:
££ 
true
££ 
)
££ 
;
££ 
migrationBuilder
•• 
.
•• 
CreateIndex
•• (
(
••( )
name
¶¶ 
:
¶¶ 
$str
¶¶ 9
,
¶¶9 :
table
ßß 
:
ßß 
$str
ßß %
,
ßß% &
column
®® 
:
®® 
$str
®® +
)
®®+ ,
;
®®, -
migrationBuilder
™™ 
.
™™ 
CreateIndex
™™ (
(
™™( )
name
´´ 
:
´´ 
$str
´´ 2
,
´´2 3
table
¨¨ 
:
¨¨ 
$str
¨¨ %
,
¨¨% &
column
≠≠ 
:
≠≠ 
$str
≠≠ $
)
≠≠$ %
;
≠≠% &
migrationBuilder
ØØ 
.
ØØ 
CreateIndex
ØØ (
(
ØØ( )
name
∞∞ 
:
∞∞ 
$str
∞∞ 4
,
∞∞4 5
table
±± 
:
±± 
$str
±± &
,
±±& '
column
≤≤ 
:
≤≤ 
$str
≤≤ %
)
≤≤% &
;
≤≤& '
migrationBuilder
¥¥ 
.
¥¥ 
CreateIndex
¥¥ (
(
¥¥( )
name
µµ 
:
µµ 
$str
µµ 2
,
µµ2 3
table
∂∂ 
:
∂∂ 
$str
∂∂ #
,
∂∂# $
column
∑∑ 
:
∑∑ 
$str
∑∑ &
)
∑∑& '
;
∑∑' (
migrationBuilder
ππ 
.
ππ 
CreateIndex
ππ (
(
ππ( )
name
∫∫ 
:
∫∫ 
$str
∫∫ 1
,
∫∫1 2
table
ªª 
:
ªª 
$str
ªª #
,
ªª# $
column
ºº 
:
ºº 
$str
ºº %
)
ºº% &
;
ºº& '
migrationBuilder
ææ 
.
ææ 
CreateIndex
ææ (
(
ææ( )
name
øø 
:
øø 
$str
øø 7
,
øø7 8
table
¿¿ 
:
¿¿ 
$str
¿¿ (
,
¿¿( )
column
¡¡ 
:
¡¡ 
$str
¡¡ &
)
¡¡& '
;
¡¡' (
migrationBuilder
√√ 
.
√√ 
CreateIndex
√√ (
(
√√( )
name
ƒƒ 
:
ƒƒ 
$str
ƒƒ 6
,
ƒƒ6 7
table
≈≈ 
:
≈≈ 
$str
≈≈ (
,
≈≈( )
column
∆∆ 
:
∆∆ 
$str
∆∆ %
)
∆∆% &
;
∆∆& '
migrationBuilder
»» 
.
»» 
CreateIndex
»» (
(
»»( )
name
…… 
:
…… 
$str
…… 6
,
……6 7
table
   
:
   
$str
   (
,
  ( )
column
ÀÀ 
:
ÀÀ 
$str
ÀÀ %
)
ÀÀ% &
;
ÀÀ& '
migrationBuilder
ÕÕ 
.
ÕÕ 
CreateIndex
ÕÕ (
(
ÕÕ( )
name
ŒŒ 
:
ŒŒ 
$str
ŒŒ -
,
ŒŒ- .
table
œœ 
:
œœ 
$str
œœ 
,
œœ 
column
–– 
:
–– 
$str
–– &
)
––& '
;
––' (
migrationBuilder
““ 
.
““ 
CreateIndex
““ (
(
““( )
name
”” 
:
”” 
$str
”” .
,
””. /
table
‘‘ 
:
‘‘ 
$str
‘‘ 
,
‘‘ 
column
’’ 
:
’’ 
$str
’’ '
)
’’' (
;
’’( )
migrationBuilder
◊◊ 
.
◊◊ 
CreateIndex
◊◊ (
(
◊◊( )
name
ÿÿ 
:
ÿÿ 
$str
ÿÿ &
,
ÿÿ& '
table
ŸŸ 
:
ŸŸ 
$str
ŸŸ 
,
ŸŸ 
column
⁄⁄ 
:
⁄⁄ 
$str
⁄⁄ 
,
⁄⁄  
unique
€€ 
:
€€ 
true
€€ 
)
€€ 
;
€€ 
}
‹‹ 	
	protected
ﬂﬂ 
override
ﬂﬂ 
void
ﬂﬂ 
Down
ﬂﬂ  $
(
ﬂﬂ$ %
MigrationBuilder
ﬂﬂ% 5
migrationBuilder
ﬂﬂ6 F
)
ﬂﬂF G
{
‡‡ 	
migrationBuilder
·· 
.
·· 
	DropTable
·· &
(
··& '
name
‚‚ 
:
‚‚ 
$str
‚‚ '
)
‚‚' (
;
‚‚( )
migrationBuilder
‰‰ 
.
‰‰ 
	DropTable
‰‰ &
(
‰‰& '
name
ÂÂ 
:
ÂÂ 
$str
ÂÂ  
)
ÂÂ  !
;
ÂÂ! "
migrationBuilder
ÁÁ 
.
ÁÁ 
	DropTable
ÁÁ &
(
ÁÁ& '
name
ËË 
:
ËË 
$str
ËË $
)
ËË$ %
;
ËË% &
migrationBuilder
ÍÍ 
.
ÍÍ 
	DropTable
ÍÍ &
(
ÍÍ& '
name
ÎÎ 
:
ÎÎ 
$str
ÎÎ %
)
ÎÎ% &
;
ÎÎ& '
migrationBuilder
ÌÌ 
.
ÌÌ 
	DropTable
ÌÌ &
(
ÌÌ& '
name
ÓÓ 
:
ÓÓ 
$str
ÓÓ (
)
ÓÓ( )
;
ÓÓ) *
migrationBuilder
 
.
 
	DropTable
 &
(
& '
name
ÒÒ 
:
ÒÒ 
$str
ÒÒ '
)
ÒÒ' (
;
ÒÒ( )
migrationBuilder
ÛÛ 
.
ÛÛ 
	DropTable
ÛÛ &
(
ÛÛ& '
name
ÙÙ 
:
ÙÙ 
$str
ÙÙ "
)
ÙÙ" #
;
ÙÙ# $
migrationBuilder
ˆˆ 
.
ˆˆ 
	DropTable
ˆˆ &
(
ˆˆ& '
name
˜˜ 
:
˜˜ 
$str
˜˜ "
)
˜˜" #
;
˜˜# $
migrationBuilder
˘˘ 
.
˘˘ 
	DropTable
˘˘ &
(
˘˘& '
name
˙˙ 
:
˙˙ 
$str
˙˙ 
)
˙˙ 
;
˙˙ 
migrationBuilder
¸¸ 
.
¸¸ 
	DropTable
¸¸ &
(
¸¸& '
name
˝˝ 
:
˝˝ 
$str
˝˝ #
)
˝˝# $
;
˝˝$ %
migrationBuilder
ˇˇ 
.
ˇˇ 
	DropTable
ˇˇ &
(
ˇˇ& '
name
ÄÄ 
:
ÄÄ 
$str
ÄÄ $
)
ÄÄ$ %
;
ÄÄ% &
}
ÅÅ 	
}
ÇÇ 
}ÉÉ ‹*
JD:\Training\Micro Project\MicroProject\OKRManagementSystem\DTOs\UserDTO.cs
	namespace 	
OKRManagementSystem
 
. 
DTOs "
{ 
public 

class 
UserDTO 
{ 
public 
int 
UserId 
{ 
get 
;  
set! $
;$ %
}& '
public 
string 
FullName 
{  
get! $
;$ %
set& )
;) *
}+ ,
=- .
string/ 5
.5 6
Empty6 ;
;; <
public 
string 
Email 
{ 
get !
;! "
set# &
;& '
}( )
=* +
string, 2
.2 3
Empty3 8
;8 9
public 
string 
Role 
{ 
get  
;  !
set" %
;% &
}' (
=) *
string+ 1
.1 2
Empty2 7
;7 8
public		 
bool		 
IsActive		 
{		 
get		 "
;		" #
set		$ '
;		' (
}		) *
public

 
bool

 
IsTemporaryPassword

 '
{

( )
get

* -
;

- .
set

/ 2
;

2 3
}

4 5
public 
string 
? 
DepartmentName %
{& '
get( +
;+ ,
set- 0
;0 1
}2 3
public 
string 
? 
DesignationTitle '
{( )
get* -
;- .
set/ 2
;2 3
}4 5
public 
DateTime 
	CreatedAt !
{" #
get$ '
;' (
set) ,
;, -
}. /
} 
public 

class 
CreateUserDTO 
{ 
public 
string 
FullName 
{  
get! $
;$ %
set& )
;) *
}+ ,
=- .
string/ 5
.5 6
Empty6 ;
;; <
public 
string 
Email 
{ 
get !
;! "
set# &
;& '
}( )
=* +
string, 2
.2 3
Empty3 8
;8 9
public 
string 
Password 
{  
get! $
;$ %
set& )
;) *
}+ ,
=- .
string/ 5
.5 6
Empty6 ;
;; <
public 
string 
Role 
{ 
get  
;  !
set" %
;% &
}' (
=) *
string+ 1
.1 2
Empty2 7
;7 8
public 
int 
? 
DepartmentId  
{! "
get# &
;& '
set( +
;+ ,
}- .
public 
int 
? 
DesignationId !
{" #
get$ '
;' (
set) ,
;, -
}. /
} 
public 

class 
UpdateUserDTO 
{ 
public 
string 
FullName 
{  
get! $
;$ %
set& )
;) *
}+ ,
=- .
string/ 5
.5 6
Empty6 ;
;; <
public 
string 
Email 
{ 
get !
;! "
set# &
;& '
}( )
=* +
string, 2
.2 3
Empty3 8
;8 9
public 
string 
Role 
{ 
get  
;  !
set" %
;% &
}' (
=) *
string+ 1
.1 2
Empty2 7
;7 8
public 
bool 
IsActive 
{ 
get "
;" #
set$ '
;' (
}) *
}   
public"" 

class"" 
LoginDTO"" 
{## 
public$$ 
string$$ 
Email$$ 
{$$ 
get$$ !
;$$! "
set$$# &
;$$& '
}$$( )
=$$* +
string$$, 2
.$$2 3
Empty$$3 8
;$$8 9
public%% 
string%% 
Password%% 
{%%  
get%%! $
;%%$ %
set%%& )
;%%) *
}%%+ ,
=%%- .
string%%/ 5
.%%5 6
Empty%%6 ;
;%%; <
}&& 
public(( 

class(( 
LoginResponseDTO(( !
{)) 
public** 
string** 
Token** 
{** 
get** !
;**! "
set**# &
;**& '
}**( )
=*** +
string**, 2
.**2 3
Empty**3 8
;**8 9
public++ 
UserDTO++ 
User++ 
{++ 
get++ !
;++! "
set++# &
;++& '
}++( )
=++* +
new++, /
(++/ 0
)++0 1
;++1 2
},, 
}-- ÅE
TD:\Training\Micro Project\MicroProject\OKRManagementSystem\DTOs\TeamManagementDTO.cs
	namespace 	
OKRManagementSystem
 
. 
DTOs "
{ 
public 

class 
CreateManagerDTO !
{ 
[ 	
Required	 
] 
public		 
int		 
UserId		 
{		 
get		 
;		  
set		! $
;		$ %
}		& '
public 
string 
? 
Notes 
{ 
get "
;" #
set$ '
;' (
}) *
} 
public 

class &
AssignEmployeeToManagerDTO +
{ 
[ 	
Required	 
] 
public 
int 
	ManagerId 
{ 
get "
;" #
set$ '
;' (
}) *
[ 	
Required	 
] 
public 
List 
< 
int 
> 
EmployeeIds $
{% &
get' *
;* +
set, /
;/ 0
}1 2
=3 4
new5 8
(8 9
)9 :
;: ;
public 
string 
? 
Notes 
{ 
get "
;" #
set$ '
;' (
}) *
} 
public 

class 
UnassignEmployeeDTO $
{ 
[ 	
Required	 
] 
public 
int 
ManagerTeamId  
{! "
get# &
;& '
set( +
;+ ,
}- .
public 
string 
? 
Reason 
{ 
get  #
;# $
set% (
;( )
}* +
} 
public!! 

class!! 
ManagerTeamDTO!! 
{"" 
public## 
int## 
ManagerTeamId##  
{##! "
get### &
;##& '
set##( +
;##+ ,
}##- .
public$$ 
int$$ 
	ManagerId$$ 
{$$ 
get$$ "
;$$" #
set$$$ '
;$$' (
}$$) *
public%% 
string%% 
ManagerName%% !
{%%" #
get%%$ '
;%%' (
set%%) ,
;%%, -
}%%. /
=%%0 1
string%%2 8
.%%8 9
Empty%%9 >
;%%> ?
public&& 
string&& 
ManagerEmail&& "
{&&# $
get&&% (
;&&( )
set&&* -
;&&- .
}&&/ 0
=&&1 2
string&&3 9
.&&9 :
Empty&&: ?
;&&? @
public'' 
int'' 

EmployeeId'' 
{'' 
get''  #
;''# $
set''% (
;''( )
}''* +
public(( 
string(( 
EmployeeName(( "
{((# $
get((% (
;((( )
set((* -
;((- .
}((/ 0
=((1 2
string((3 9
.((9 :
Empty((: ?
;((? @
public)) 
string)) 
EmployeeEmail)) #
{))$ %
get))& )
;))) *
set))+ .
;)). /
}))0 1
=))2 3
string))4 :
.)): ;
Empty)); @
;))@ A
public** 
DateTime** 
AssignedDate** $
{**% &
get**' *
;*** +
set**, /
;**/ 0
}**1 2
public++ 
DateTime++ 
?++ 
UnassignedDate++ '
{++( )
get++* -
;++- .
set++/ 2
;++2 3
}++4 5
public,, 
bool,, 
IsActive,, 
{,, 
get,, "
;,," #
set,,$ '
;,,' (
},,) *
public-- 
string-- 
?-- 
Notes-- 
{-- 
get-- "
;--" #
set--$ '
;--' (
}--) *
public.. 
string.. 
AssignedByAdmin.. %
{..& '
get..( +
;..+ ,
set..- 0
;..0 1
}..2 3
=..4 5
string..6 <
...< =
Empty..= B
;..B C
}// 
public11 

class11 
ManagerWithTeamDTO11 #
{22 
public33 
int33 
UserId33 
{33 
get33 
;33  
set33! $
;33$ %
}33& '
public44 
string44 
FullName44 
{44  
get44! $
;44$ %
set44& )
;44) *
}44+ ,
=44- .
string44/ 5
.445 6
Empty446 ;
;44; <
public55 
string55 
Email55 
{55 
get55 !
;55! "
set55# &
;55& '
}55( )
=55* +
string55, 2
.552 3
Empty553 8
;558 9
public66 
string66 
?66 
DepartmentName66 %
{66& '
get66( +
;66+ ,
set66- 0
;660 1
}662 3
public77 
string77 
?77 
DesignationTitle77 '
{77( )
get77* -
;77- .
set77/ 2
;772 3
}774 5
public88 
int88 
TotalEmployees88 !
{88" #
get88$ '
;88' (
set88) ,
;88, -
}88. /
public99 
List99 
<99 
EmployeeBasicDTO99 $
>99$ %
TeamMembers99& 1
{992 3
get994 7
;997 8
set999 <
;99< =
}99> ?
=99@ A
new99B E
(99E F
)99F G
;99G H
public:: 
DateTime:: !
PromotedToManagerDate:: -
{::. /
get::0 3
;::3 4
set::5 8
;::8 9
}::: ;
};; 
public== 

class== 
EmployeeBasicDTO== !
{>> 
public?? 
int?? 
UserId?? 
{?? 
get?? 
;??  
set??! $
;??$ %
}??& '
public@@ 
string@@ 
FullName@@ 
{@@  
get@@! $
;@@$ %
set@@& )
;@@) *
}@@+ ,
=@@- .
string@@/ 5
.@@5 6
Empty@@6 ;
;@@; <
publicAA 
stringAA 
EmailAA 
{AA 
getAA !
;AA! "
setAA# &
;AA& '
}AA( )
=AA* +
stringAA, 2
.AA2 3
EmptyAA3 8
;AA8 9
publicBB 
stringBB 
?BB 
DepartmentNameBB %
{BB& '
getBB( +
;BB+ ,
setBB- 0
;BB0 1
}BB2 3
publicCC 
stringCC 
?CC 
DesignationTitleCC '
{CC( )
getCC* -
;CC- .
setCC/ 2
;CC2 3
}CC4 5
publicDD 
DateTimeDD 
AssignedDateDD $
{DD% &
getDD' *
;DD* +
setDD, /
;DD/ 0
}DD1 2
publicEE 
ListEE 
<EE 
stringEE 
>EE 
ManagerNamesEE (
{EE) *
getEE+ .
;EE. /
setEE0 3
;EE3 4
}EE5 6
=EE7 8
newEE9 <
(EE< =
)EE= >
;EE> ?
}FF 
publicHH 

classHH 
TeamOverviewDTOHH  
{II 
publicJJ 
intJJ 
TotalManagersJJ  
{JJ! "
getJJ# &
;JJ& '
setJJ( +
;JJ+ ,
}JJ- .
publicKK 
intKK 
TotalEmployeesKK !
{KK" #
getKK$ '
;KK' (
setKK) ,
;KK, -
}KK. /
publicLL 
intLL 
UnassignedEmployeesLL &
{LL' (
getLL) ,
;LL, -
setLL. 1
;LL1 2
}LL3 4
publicMM 
ListMM 
<MM 
ManagerWithTeamDTOMM &
>MM& '
ManagersMM( 0
{MM1 2
getMM3 6
;MM6 7
setMM8 ;
;MM; <
}MM= >
=MM? @
newMMA D
(MMD E
)MME F
;MMF G
publicNN 
ListNN 
<NN 
EmployeeBasicDTONN $
>NN$ %#
UnassignedEmployeesListNN& =
{NN> ?
getNN@ C
;NNC D
setNNE H
;NNH I
}NNJ K
=NNL M
newNNN Q
(NNQ R
)NNR S
;NNS T
}OO 
}PP »
VD:\Training\Micro Project\MicroProject\OKRManagementSystem\DTOs\ReassignEmployeeDTO.cs
	namespace 	
OKRManagementSystem
 
. 
DTOs "
{ 
public 

class 
ReassignEmployeeDTO $
{ 
[ 	
Required	 
] 
public		 
int		 

EmployeeId		 
{		 
get		  #
;		# $
set		% (
;		( )
}		* +
[ 	
Required	 
] 
public 
int 
FromManagerId  
{! "
get# &
;& '
set( +
;+ ,
}- .
[ 	
Required	 
] 
public 
int 
ToManagerId 
{  
get! $
;$ %
set& )
;) *
}+ ,
public 
string 
? 
Notes 
{ 
get "
;" #
set$ '
;' (
}) *
} 
} Ÿ
QD:\Training\Micro Project\MicroProject\OKRManagementSystem\DTOs\QuickAssignDTO.cs
	namespace 	
OKRManagementSystem
 
. 
DTOs "
{ 
public 

class 
QuickAssignDTO 
{ 
[ 	
Required	 
] 
public		 
int		 
	ManagerId		 
{		 
get		 "
;		" #
set		$ '
;		' (
}		) *
[ 	
Required	 
] 
public 
int 

EmployeeId 
{ 
get  #
;# $
set% (
;( )
}* +
public 
string 
? 
Notes 
{ 
get "
;" #
set$ '
;' (
}) *
} 
public 

class 
TeamStatisticsDTO "
{ 
public 
int 
TotalManagers  
{! "
get# &
;& '
set( +
;+ ,
}- .
public 
int 
TotalEmployees !
{" #
get$ '
;' (
set) ,
;, -
}. /
public 
int 
AssignedEmployees $
{% &
get' *
;* +
set, /
;/ 0
}1 2
public 
int 
UnassignedEmployees &
{' (
get) ,
;, -
set. 1
;1 2
}3 4
public 
double 
AverageTeamSize %
{& '
get( +
;+ ,
set- 0
;0 1
}2 3
public 
int 
LargestTeamSize "
{# $
get% (
;( )
set* -
;- .
}/ 0
public 
int 
ManagersWithNoTeam %
{& '
get( +
;+ ,
set- 0
;0 1
}2 3
public 
int 
ManagersWithTeams $
{% &
get' *
;* +
set, /
;/ 0
}1 2
} 
} ±
TD:\Training\Micro Project\MicroProject\OKRManagementSystem\DTOs\ProgressUpdateDTO.cs
	namespace 	
OKRManagementSystem
 
. 
DTOs "
{ 
public 

class 
ProgressUpdateDTO "
{ 
public 
int 
ProgressUpdateId #
{$ %
get& )
;) *
set+ .
;. /
}0 1
public 
int 
KeyResultId 
{  
get! $
;$ %
set& )
;) *
}+ ,
public 
string 
	UpdatedBy 
{  !
get" %
;% &
set' *
;* +
}, -
=. /
string0 6
.6 7
Empty7 <
;< =
public 
DateTime 

UpdateDate "
{# $
get% (
;( )
set* -
;- .
}/ 0
public		 
double		 
CurrentValue		 "
{		# $
get		% (
;		( )
set		* -
;		- .
}		/ 0
public

 
string

 
Comments

 
{

  
get

! $
;

$ %
set

& )
;

) *
}

+ ,
=

- .
string

/ 5
.

5 6
Empty

6 ;
;

; <
public 
string 
Status 
{ 
get "
;" #
set$ '
;' (
}) *
=+ ,
string- 3
.3 4
Empty4 9
;9 :
public 
string 
? 

ApprovedBy !
{" #
get$ '
;' (
set) ,
;, -
}. /
public 
DateTime 
? 
ApprovalDate %
{& '
get( +
;+ ,
set- 0
;0 1
}2 3
} 
public 

class #
CreateProgressUpdateDTO (
{ 
public 
int 
KeyResultId 
{  
get! $
;$ %
set& )
;) *
}+ ,
public 
double 
CurrentValue "
{# $
get% (
;( )
set* -
;- .
}/ 0
public 
string 
Comments 
{  
get! $
;$ %
set& )
;) *
}+ ,
=- .
string/ 5
.5 6
Empty6 ;
;; <
} 
public 

class 
ApprovalDTO 
{ 
public 
int 
ProgressUpdateId #
{$ %
get& )
;) *
set+ .
;. /
}0 1
public 
bool 

IsApproved 
{  
get! $
;$ %
set& )
;) *
}+ ,
public 
string 
? 
Comments 
{  !
get" %
;% &
set' *
;* +
}, -
} 
} Ñ
SD:\Training\Micro Project\MicroProject\OKRManagementSystem\DTOs\PasswordResetDTO.cs
	namespace 	
OKRManagementSystem
 
. 
DTOs "
{ 
public 

class 
ForgotPasswordDTO "
{ 
public 
string 
Email 
{ 
get !
;! "
set# &
;& '
}( )
=* +
string, 2
.2 3
Empty3 8
;8 9
} 
public 

class 
VerifyOtpDTO 
{		 
public

 
string

 
Email

 
{

 
get

 !
;

! "
set

# &
;

& '
}

( )
=

* +
string

, 2
.

2 3
Empty

3 8
;

8 9
public 
string 
OtpCode 
{ 
get  #
;# $
set% (
;( )
}* +
=, -
string. 4
.4 5
Empty5 :
;: ;
} 
public 

class 
ResetPasswordDTO !
{ 
public 
string 
Email 
{ 
get !
;! "
set# &
;& '
}( )
=* +
string, 2
.2 3
Empty3 8
;8 9
public 
string 
OtpCode 
{ 
get  #
;# $
set% (
;( )
}* +
=, -
string. 4
.4 5
Empty5 :
;: ;
public 
string 
NewPassword !
{" #
get$ '
;' (
set) ,
;, -
}. /
=0 1
string2 8
.8 9
Empty9 >
;> ?
} 
} ö8
OD:\Training\Micro Project\MicroProject\OKRManagementSystem\DTOs\ObjectiveDTO.cs
	namespace 	
OKRManagementSystem
 
. 
DTOs "
{ 
public 

class 
ObjectiveDTO 
{ 
public 
int 
ObjectiveId 
{  
get! $
;$ %
set& )
;) *
}+ ,
public 
string 
Title 
{ 
get !
;! "
set# &
;& '
}( )
=* +
string, 2
.2 3
Empty3 8
;8 9
public 
string 
Description !
{" #
get$ '
;' (
set) ,
;, -
}. /
=0 1
string2 8
.8 9
Empty9 >
;> ?
public 
string 
Priority 
{  
get! $
;$ %
set& )
;) *
}+ ,
=- .
string/ 5
.5 6
Empty6 ;
;; <
public		 
DateTime		 
	StartDate		 !
{		" #
get		$ '
;		' (
set		) ,
;		, -
}		. /
public

 
DateTime

 
EndDate

 
{

  !
get

" %
;

% &
set

' *
;

* +
}

, -
public 
string 
	CreatedBy 
{  !
get" %
;% &
set' *
;* +
}, -
=. /
string0 6
.6 7
Empty7 <
;< =
public 
string 

AssignedTo  
{! "
get# &
;& '
set( +
;+ ,
}- .
=/ 0
string1 7
.7 8
Empty8 =
;= >
public 
string 
Status 
{ 
get "
;" #
set$ '
;' (
}) *
=+ ,
string- 3
.3 4
Empty4 9
;9 :
public 
bool 
IsManagerCompleted &
{' (
get) ,
;, -
set. 1
;1 2
}3 4
public 
bool 
IsAdminApproved #
{$ %
get& )
;) *
set+ .
;. /
}0 1
public 
DateTime 
	CreatedAt !
{" #
get$ '
;' (
set) ,
;, -
}. /
public 
List 
< 
KeyResultDTO  
>  !

KeyResults" ,
{- .
get/ 2
;2 3
set4 7
;7 8
}9 :
=; <
new= @
(@ A
)A B
;B C
public 
int 
CompletedKeyResults &
{' (
get) ,
;, -
set. 1
;1 2
}3 4
public 
int  
InProgressKeyResults '
{( )
get* -
;- .
set/ 2
;2 3
}4 5
public 
int 
TotalKeyResults "
{# $
get% (
;( )
set* -
;- .
}/ 0
public 
double 
OverallProgress %
{& '
get( +
;+ ,
set- 0
;0 1
}2 3
} 
public 

class 
CreateObjectiveDTO #
{ 
public 
string 
Title 
{ 
get !
;! "
set# &
;& '
}( )
=* +
string, 2
.2 3
Empty3 8
;8 9
public 
string 
Description !
{" #
get$ '
;' (
set) ,
;, -
}. /
=0 1
string2 8
.8 9
Empty9 >
;> ?
public 
string 
Priority 
{  
get! $
;$ %
set& )
;) *
}+ ,
=- .
$str/ 7
;7 8
public   
DateTime   
	StartDate   !
{  " #
get  $ '
;  ' (
set  ) ,
;  , -
}  . /
public!! 
DateTime!! 
EndDate!! 
{!!  !
get!!" %
;!!% &
set!!' *
;!!* +
}!!, -
public"" 
int"" 
AssignedToId"" 
{""  !
get""" %
;""% &
set""' *
;""* +
}"", -
}## 
public%% 

class%% 
UpdateObjectiveDTO%% #
{&& 
public'' 
string'' 
Title'' 
{'' 
get'' !
;''! "
set''# &
;''& '
}''( )
=''* +
string'', 2
.''2 3
Empty''3 8
;''8 9
public(( 
string(( 
Description(( !
{((" #
get(($ '
;((' (
set(() ,
;((, -
}((. /
=((0 1
string((2 8
.((8 9
Empty((9 >
;((> ?
public)) 
DateTime)) 
	StartDate)) !
{))" #
get))$ '
;))' (
set))) ,
;)), -
})). /
public** 
DateTime** 
EndDate** 
{**  !
get**" %
;**% &
set**' *
;*** +
}**, -
public++ 
string++ 
Status++ 
{++ 
get++ "
;++" #
set++$ '
;++' (
}++) *
=+++ ,
string++- 3
.++3 4
Empty++4 9
;++9 :
},, 
public// 

class// (
SubmitObjectiveCompletionDTO// -
{00 
public11 
int11 
ObjectiveId11 
{11  
get11! $
;11$ %
set11& )
;11) *
}11+ ,
public22 
string22 
CompletionNotes22 %
{22& '
get22( +
;22+ ,
set22- 0
;220 1
}222 3
=224 5
string226 <
.22< =
Empty22= B
;22B C
}33 
public66 

class66  
ObjectiveApprovalDTO66 %
{77 
public88 
int88 
ObjectiveId88 
{88  
get88! $
;88$ %
set88& )
;88) *
}88+ ,
public99 
bool99 

IsApproved99 
{99  
get99! $
;99$ %
set99& )
;99) *
}99+ ,
public:: 
string:: 
ApprovalNotes:: #
{::$ %
get::& )
;::) *
set::+ .
;::. /
}::0 1
=::2 3
string::4 :
.::: ;
Empty::; @
;::@ A
};; 
}<< Ω
RD:\Training\Micro Project\MicroProject\OKRManagementSystem\DTOs\NotificationDTO.cs
	namespace 	
OKRManagementSystem
 
. 
DTOs "
{ 
public 

class 
NotificationDTO  
{ 
public 
int 
NotificationId !
{" #
get$ '
;' (
set) ,
;, -
}. /
public 
string 
Message 
{ 
get  #
;# $
set% (
;( )
}* +
=, -
string. 4
.4 5
Empty5 :
;: ;
public 
DateTime 
	CreatedAt !
{" #
get$ '
;' (
set) ,
;, -
}. /
public 
bool 
IsRead 
{ 
get  
;  !
set" %
;% &
}' (
public		 
int		 
?		 
RelatedEntityId		 #
{		$ %
get		& )
;		) *
set		+ .
;		. /
}		0 1
}

 
public 

class !
CreateNotificationDTO &
{ 
public 
int 
RecipientId 
{  
get! $
;$ %
set& )
;) *
}+ ,
public 
string 
Message 
{ 
get  #
;# $
set% (
;( )
}* +
=, -
string. 4
.4 5
Empty5 :
;: ;
public 
int 
? 
RelatedEntityId #
{$ %
get& )
;) *
set+ .
;. /
}0 1
} 
} Ø#
OD:\Training\Micro Project\MicroProject\OKRManagementSystem\DTOs\KeyResultDTO.cs
	namespace 	
OKRManagementSystem
 
. 
DTOs "
{ 
public 

class 
KeyResultDTO 
{ 
public 
int 
KeyResultId 
{  
get! $
;$ %
set& )
;) *
}+ ,
public 
int 
ObjectiveId 
{  
get! $
;$ %
set& )
;) *
}+ ,
public 
string 
Title 
{ 
get !
;! "
set# &
;& '
}( )
=* +
string, 2
.2 3
Empty3 8
;8 9
public 
string 

TargetType  
{! "
get# &
;& '
set( +
;+ ,
}- .
=/ 0
string1 7
.7 8
Empty8 =
;= >
public		 
double		 
TargetValue		 !
{		" #
get		$ '
;		' (
set		) ,
;		, -
}		. /
public

 
double

 
CurrentValue

 "
{

# $
get

% (
;

( )
set

* -
;

- .
}

/ 0
public 
string 

AssignedTo  
{! "
get# &
;& '
set( +
;+ ,
}- .
=/ 0
string1 7
.7 8
Empty8 =
;= >
public 
string 
Status 
{ 
get "
;" #
set$ '
;' (
}) *
=+ ,
string- 3
.3 4
Empty4 9
;9 :
public 
DateTime 
	CreatedAt !
{" #
get$ '
;' (
set) ,
;, -
}. /
public 
double 
ProgressPercentage (
=>) +
TargetValue, 7
>8 9
$num: ;
?< =
(> ?
CurrentValue? K
/L M
TargetValueN Y
)Y Z
*[ \
$num] `
:a b
$numc d
;d e
} 
public 

class 
CreateKeyResultDTO #
{ 
public 
int 
ObjectiveId 
{  
get! $
;$ %
set& )
;) *
}+ ,
public 
string 
Title 
{ 
get !
;! "
set# &
;& '
}( )
=* +
string, 2
.2 3
Empty3 8
;8 9
public 
string 

TargetType  
{! "
get# &
;& '
set( +
;+ ,
}- .
=/ 0
string1 7
.7 8
Empty8 =
;= >
public 
double 
TargetValue !
{" #
get$ '
;' (
set) ,
;, -
}. /
public 
string 
Priority 
{  
get! $
;$ %
set& )
;) *
}+ ,
=- .
$str/ 7
;7 8
public 
int 
AssignedToId 
{  !
get" %
;% &
set' *
;* +
}, -
} 
public 

class 
UpdateKeyResultDTO #
{ 
public 
string 
Title 
{ 
get !
;! "
set# &
;& '
}( )
=* +
string, 2
.2 3
Empty3 8
;8 9
public 
double 
TargetValue !
{" #
get$ '
;' (
set) ,
;, -
}. /
public 
double 
CurrentValue "
{# $
get% (
;( )
set* -
;- .
}/ 0
public   
string   
Status   
{   
get   "
;  " #
set  $ '
;  ' (
}  ) *
=  + ,
string  - 3
.  3 4
Empty  4 9
;  9 :
}!! 
}"" ©
MD:\Training\Micro Project\MicroProject\OKRManagementSystem\DTOs\HistoryDTO.cs
	namespace 	
OKRManagementSystem
 
. 
DTOs "
{ 
public 

class 
HistoryItemDTO 
{ 
public 
int 
Id 
{ 
get 
; 
set  
;  !
}" #
public 
string 
Type 
{ 
get  
;  !
set" %
;% &
}' (
=) *
string+ 1
.1 2
Empty2 7
;7 8
public 
string 
Title 
{ 
get !
;! "
set# &
;& '
}( )
=* +
string, 2
.2 3
Empty3 8
;8 9
public 
string 
Priority 
{  
get! $
;$ %
set& )
;) *
}+ ,
=- .
string/ 5
.5 6
Empty6 ;
;; <
public		 
string		 
Status		 
{		 
get		 "
;		" #
set		$ '
;		' (
}		) *
=		+ ,
string		- 3
.		3 4
Empty		4 9
;		9 :
public

 
DateTime

 
CompletedDate

 %
{

& '
get

( +
;

+ ,
set

- 0
;

0 1
}

2 3
public 
string 
CompletedBy !
{" #
get$ '
;' (
set) ,
;, -
}. /
=0 1
string2 8
.8 9
Empty9 >
;> ?
public 
double  
CompletionPercentage *
{+ ,
get- 0
;0 1
set2 5
;5 6
}7 8
} 
} 
SD:\Training\Micro Project\MicroProject\OKRManagementSystem\DTOs\AdminProgressDTO.cs
	namespace 	
OKRManagementSystem
 
. 
DTOs "
{ 
public 

class 
AdminProgressDTO !
{ 
public 
int 
AdminProgressId "
{# $
get% (
;( )
set* -
;- .
}/ 0
public 
int 
ObjectiveId 
{  
get! $
;$ %
set& )
;) *
}+ ,
public 
string 
ObjectiveTitle $
{% &
get' *
;* +
set, /
;/ 0
}1 2
=3 4
string5 ;
.; <
Empty< A
;A B
public 
string 
ManagerName !
{" #
get$ '
;' (
set) ,
;, -
}. /
=0 1
string2 8
.8 9
Empty9 >
;> ?
public		 
string		 
Status		 
{		 
get		 "
;		" #
set		$ '
;		' (
}		) *
=		+ ,
string		- 3
.		3 4
Empty		4 9
;		9 :
public

 
string

 
?

 
Comments

 
{

  !
get

" %
;

% &
set

' *
;

* +
}

, -
public 
DateTime 
? 
ApprovalDate %
{& '
get( +
;+ ,
set- 0
;0 1
}2 3
public 
DateTime 
	CreatedAt !
{" #
get$ '
;' (
set) ,
;, -
}. /
public 
double  
CompletionPercentage *
{+ ,
get- 0
;0 1
set2 5
;5 6
}7 8
} 
public 

class 
ApproveObjectiveDTO $
{ 
public 
string 
? 
Comments 
{  !
get" %
;% &
set' *
;* +
}, -
} 
} û∏
WD:\Training\Micro Project\MicroProject\OKRManagementSystem\Data\ApplicationDbContext.cs
	namespace 	
OKRManagementSystem
 
. 
Data "
{ 
public 

class  
ApplicationDbContext %
:& '
	DbContext( 1
{ 
public  
ApplicationDbContext #
(# $
DbContextOptions$ 4
<4 5 
ApplicationDbContext5 I
>I J
optionsK R
)R S
:T U
baseV Z
(Z [
options[ b
)b c
{c d
}d e
public

 
DbSet

 
<

 
User

 
>

 
Users

  
{

! "
get

# &
;

& '
set

( +
;

+ ,
}

- .
public 
DbSet 
< 
	Objective 
> 

Objectives  *
{+ ,
get- 0
;0 1
set2 5
;5 6
}7 8
public 
DbSet 
< 
	KeyResult 
> 

KeyResults  *
{+ ,
get- 0
;0 1
set2 5
;5 6
}7 8
public 
DbSet 
< 
ProgressUpdate #
># $
ProgressUpdates% 4
{5 6
get7 :
;: ;
set< ?
;? @
}A B
public 
DbSet 
< 
Comment 
> 
Comments &
{' (
get) ,
;, -
set. 1
;1 2
}3 4
public 
DbSet 
< 
Notification !
>! "
Notifications# 0
{1 2
get3 6
;6 7
set8 ;
;; <
}= >
public 
DbSet 
< 
ManagerTeam  
>  !
ManagerTeams" .
{/ 0
get1 4
;4 5
set6 9
;9 :
}; <
public 
DbSet 
< 
AdminProgress "
>" #
AdminProgresses$ 3
{4 5
get6 9
;9 :
set; >
;> ?
}@ A
public 
DbSet 
< 

Department 
>  
Departments! ,
{- .
get/ 2
;2 3
set4 7
;7 8
}9 :
public 
DbSet 
< 
Designation  
>  !
Designations" .
{/ 0
get1 4
;4 5
set6 9
;9 :
}; <
public 
DbSet 
< 
OtpVerification $
>$ %
OtpVerifications& 6
{7 8
get9 <
;< =
set> A
;A B
}C D
	protected 
override 
void 
OnModelCreating  /
(/ 0
ModelBuilder0 <
modelBuilder= I
)I J
{ 	
base 
. 
OnModelCreating  
(  !
modelBuilder! -
)- .
;. /
modelBuilder 
. 
Entity 
<  
User  $
>$ %
(% &
entity& ,
=>- /
{ 
entity 
. 
HasOne 
( 
u 
=>  "
u# $
.$ %

Department% /
)/ 0
. 
WithMany 
( 
d 
=>  "
d# $
.$ %
Users% *
)* +
. 
HasForeignKey "
(" #
u# $
=>% '
u( )
.) *
DepartmentId* 6
)6 7
.   
OnDelete   
(   
DeleteBehavior   ,
.  , -
SetNull  - 4
)  4 5
;  5 6
entity"" 
."" 
HasOne"" 
("" 
u"" 
=>""  "
u""# $
.""$ %
Designation""% 0
)""0 1
.## 
WithMany## 
(## 
d## 
=>##  "
d### $
.##$ %
Users##% *
)##* +
.$$ 
HasForeignKey$$ "
($$" #
u$$# $
=>$$% '
u$$( )
.$$) *
DesignationId$$* 7
)$$7 8
.%% 
OnDelete%% 
(%% 
DeleteBehavior%% ,
.%%, -
SetNull%%- 4
)%%4 5
;%%5 6
entity'' 
.'' 
HasIndex'' 
(''  
u''  !
=>''" $
u''% &
.''& '
Email''' ,
)'', -
.(( 
IsUnique(( 
((( 
)(( 
;((  
entity++ 
.++ 
HasMany++ 
(++ 
u++  
=>++! #
u++$ %
.++% &
CreatedObjectives++& 7
)++7 8
.,, 
WithOne,, 
(,, 
o,, 
=>,, !
o,," #
.,,# $
	CreatedBy,,$ -
),,- .
.-- 
HasForeignKey-- "
(--" #
o--# $
=>--% '
o--( )
.--) *
CreatedById--* 5
)--5 6
... 
OnDelete.. 
(.. 
DeleteBehavior.. ,
..., -
Restrict..- 5
)..5 6
;..6 7
entity00 
.00 
HasMany00 
(00 
u00  
=>00! #
u00$ %
.00% &
AssignedObjectives00& 8
)008 9
.11 
WithOne11 
(11 
o11 
=>11 !
o11" #
.11# $

AssignedTo11$ .
)11. /
.22 
HasForeignKey22 "
(22" #
o22# $
=>22% '
o22( )
.22) *
AssignedToId22* 6
)226 7
.33 
OnDelete33 
(33 
DeleteBehavior33 ,
.33, -
Restrict33- 5
)335 6
;336 7
entity55 
.55 
HasMany55 
(55 
u55  
=>55! #
u55$ %
.55% &
AssignedKeyResults55& 8
)558 9
.66 
WithOne66 
(66 
kr66 
=>66  "
kr66# %
.66% &

AssignedTo66& 0
)660 1
.77 
HasForeignKey77 "
(77" #
kr77# %
=>77& (
kr77) +
.77+ ,
AssignedToId77, 8
)778 9
.88 
OnDelete88 
(88 
DeleteBehavior88 ,
.88, -
Restrict88- 5
)885 6
;886 7
entity:: 
.:: 
HasMany:: 
(:: 
u::  
=>::! #
u::$ %
.::% &
ProgressUpdates::& 5
)::5 6
.;; 
WithOne;; 
(;; 
pu;; 
=>;;  "
pu;;# %
.;;% &
	UpdatedBy;;& /
);;/ 0
.<< 
HasForeignKey<< "
(<<" #
pu<<# %
=><<& (
pu<<) +
.<<+ ,
UpdatedById<<, 7
)<<7 8
.== 
OnDelete== 
(== 
DeleteBehavior== ,
.==, -
Restrict==- 5
)==5 6
;==6 7
entity?? 
.?? 
HasMany?? 
(?? 
u??  
=>??! #
u??$ %
.??% &
Comments??& .
)??. /
.@@ 
WithOne@@ 
(@@ 
c@@ 
=>@@ !
c@@" #
.@@# $
	Commenter@@$ -
)@@- .
.AA 
HasForeignKeyAA "
(AA" #
cAA# $
=>AA% '
cAA( )
.AA) *
CommenterIdAA* 5
)AA5 6
.BB 
OnDeleteBB 
(BB 
DeleteBehaviorBB ,
.BB, -
RestrictBB- 5
)BB5 6
;BB6 7
entityDD 
.DD 
HasManyDD 
(DD 
uDD  
=>DD! #
uDD$ %
.DD% &
NotificationsDD& 3
)DD3 4
.EE 
WithOneEE 
(EE 
nEE 
=>EE !
nEE" #
.EE# $
	RecipientEE$ -
)EE- .
.FF 
HasForeignKeyFF "
(FF" #
nFF# $
=>FF% '
nFF( )
.FF) *
RecipientIdFF* 5
)FF5 6
.GG 
OnDeleteGG 
(GG 
DeleteBehaviorGG ,
.GG, -
CascadeGG- 4
)GG4 5
;GG5 6
}HH 
)HH 
;HH 
modelBuilderKK 
.KK 
EntityKK 
<KK  
	ObjectiveKK  )
>KK) *
(KK* +
entityKK+ 1
=>KK2 4
{LL 
entityMM 
.MM 
HasManyMM 
(MM 
oMM  
=>MM! #
oMM$ %
.MM% &

KeyResultsMM& 0
)MM0 1
.NN 
WithOneNN 
(NN 
krNN 
=>NN  "
krNN# %
.NN% &
	ObjectiveNN& /
)NN/ 0
.OO 
HasForeignKeyOO "
(OO" #
krOO# %
=>OO& (
krOO) +
.OO+ ,
ObjectiveIdOO, 7
)OO7 8
.PP 
OnDeletePP 
(PP 
DeleteBehaviorPP ,
.PP, -
CascadePP- 4
)PP4 5
;PP5 6
}QQ 
)QQ 
;QQ 
modelBuilderTT 
.TT 
EntityTT 
<TT  
	KeyResultTT  )
>TT) *
(TT* +
entityTT+ 1
=>TT2 4
{UU 
entityVV 
.VV 
HasManyVV 
(VV 
krVV !
=>VV" $
krVV% '
.VV' (
ProgressUpdatesVV( 7
)VV7 8
.WW 
WithOneWW 
(WW 
puWW 
=>WW  "
puWW# %
.WW% &
	KeyResultWW& /
)WW/ 0
.XX 
HasForeignKeyXX "
(XX" #
puXX# %
=>XX& (
puXX) +
.XX+ ,
KeyResultIdXX, 7
)XX7 8
.YY 
OnDeleteYY 
(YY 
DeleteBehaviorYY ,
.YY, -
CascadeYY- 4
)YY4 5
;YY5 6
entity[[ 
.[[ 
HasMany[[ 
([[ 
kr[[ !
=>[[" $
kr[[% '
.[[' (
Comments[[( 0
)[[0 1
.\\ 
WithOne\\ 
(\\ 
c\\ 
=>\\ !
c\\" #
.\\# $
	KeyResult\\$ -
)\\- .
.]] 
HasForeignKey]] "
(]]" #
c]]# $
=>]]% '
c]]( )
.]]) *
KeyResultId]]* 5
)]]5 6
.^^ 
OnDelete^^ 
(^^ 
DeleteBehavior^^ ,
.^^, -
Cascade^^- 4
)^^4 5
;^^5 6
entity`` 
.`` 
Property`` 
(``  
kr``  "
=>``# %
kr``& (
.``( )
TargetValue``) 4
)``4 5
.``5 6
HasPrecision``6 B
(``B C
$num``C E
,``E F
$num``G H
)``H I
;``I J
entityaa 
.aa 
Propertyaa 
(aa  
kraa  "
=>aa# %
kraa& (
.aa( )
CurrentValueaa) 5
)aa5 6
.aa6 7
HasPrecisionaa7 C
(aaC D
$numaaD F
,aaF G
$numaaH I
)aaI J
;aaJ K
}bb 
)bb 
;bb 
modelBuilderee 
.ee 
Entityee 
<ee  
ProgressUpdateee  .
>ee. /
(ee/ 0
entityee0 6
=>ee7 9
{ff 
entitygg 
.gg 
HasOnegg 
(gg 
pugg  
=>gg! #
pugg$ &
.gg& '

ApprovedBygg' 1
)gg1 2
.hh 
WithManyhh 
(hh 
)hh 
.ii 
HasForeignKeyii "
(ii" #
puii# %
=>ii& (
puii) +
.ii+ ,
ApprovedByIdii, 8
)ii8 9
.jj 
OnDeletejj 
(jj 
DeleteBehaviorjj ,
.jj, -
Restrictjj- 5
)jj5 6
;jj6 7
entityll 
.ll 
Propertyll 
(ll  
pull  "
=>ll# %
pull& (
.ll( )
CurrentValuell) 5
)ll5 6
.ll6 7
HasPrecisionll7 C
(llC D
$numllD F
,llF G
$numllH I
)llI J
;llJ K
}mm 
)mm 
;mm 
modelBuilderpp 
.pp 
Entitypp 
<pp  
AdminProgresspp  -
>pp- .
(pp. /
entitypp/ 5
=>pp6 8
{qq 
entityrr 
.rr 
HasIndexrr 
(rr  
err  !
=>rr" $
newrr% (
{rr) *
err+ ,
.rr, -
AdminIdrr- 4
,rr4 5
err6 7
.rr7 8
ObjectiveIdrr8 C
}rrD E
)rrE F
.rrF G
IsUniquerrG O
(rrO P
)rrP Q
;rrQ R
entitytt 
.tt 
HasOnett 
(tt 
ett 
=>tt  "
ett# $
.tt$ %
Admintt% *
)tt* +
.uu 
WithManyuu 
(uu 
)uu 
.vv 
HasForeignKeyvv "
(vv" #
evv# $
=>vv% '
evv( )
.vv) *
AdminIdvv* 1
)vv1 2
.ww 
OnDeleteww 
(ww 
DeleteBehaviorww ,
.ww, -
Restrictww- 5
)ww5 6
;ww6 7
entityyy 
.yy 
HasOneyy 
(yy 
eyy 
=>yy  "
eyy# $
.yy$ %
	Objectiveyy% .
)yy. /
.zz 
WithManyzz 
(zz 
)zz 
.{{ 
HasForeignKey{{ "
({{" #
e{{# $
=>{{% '
e{{( )
.{{) *
ObjectiveId{{* 5
){{5 6
.|| 
OnDelete|| 
(|| 
DeleteBehavior|| ,
.||, -
Cascade||- 4
)||4 5
;||5 6
}}} 
)}} 
;}} 
modelBuilder
ÄÄ 
.
ÄÄ 
Entity
ÄÄ 
<
ÄÄ  
ManagerTeam
ÄÄ  +
>
ÄÄ+ ,
(
ÄÄ, -
entity
ÄÄ- 3
=>
ÄÄ4 6
{
ÅÅ 
entity
ÇÇ 
.
ÇÇ 
HasKey
ÇÇ 
(
ÇÇ 
mt
ÇÇ  
=>
ÇÇ! #
mt
ÇÇ$ &
.
ÇÇ& '
ManagerTeamId
ÇÇ' 4
)
ÇÇ4 5
;
ÇÇ5 6
entity
ÑÑ 
.
ÑÑ 
HasOne
ÑÑ 
(
ÑÑ 
mt
ÑÑ  
=>
ÑÑ! #
mt
ÑÑ$ &
.
ÑÑ& '
Manager
ÑÑ' .
)
ÑÑ. /
.
ÖÖ 
WithMany
ÖÖ 
(
ÖÖ 
u
ÖÖ 
=>
ÖÖ  "
u
ÖÖ# $
.
ÖÖ$ %
ManagedEmployees
ÖÖ% 5
)
ÖÖ5 6
.
ÜÜ 
HasForeignKey
ÜÜ "
(
ÜÜ" #
mt
ÜÜ# %
=>
ÜÜ& (
mt
ÜÜ) +
.
ÜÜ+ ,
	ManagerId
ÜÜ, 5
)
ÜÜ5 6
.
áá 
OnDelete
áá 
(
áá 
DeleteBehavior
áá ,
.
áá, -
Restrict
áá- 5
)
áá5 6
;
áá6 7
entity
ââ 
.
ââ 
HasOne
ââ 
(
ââ 
mt
ââ  
=>
ââ! #
mt
ââ$ &
.
ââ& '
Employee
ââ' /
)
ââ/ 0
.
ää 
WithMany
ää 
(
ää 
u
ää 
=>
ää  "
u
ää# $
.
ää$ % 
ManagerAssignments
ää% 7
)
ää7 8
.
ãã 
HasForeignKey
ãã "
(
ãã" #
mt
ãã# %
=>
ãã& (
mt
ãã) +
.
ãã+ ,

EmployeeId
ãã, 6
)
ãã6 7
.
åå 
OnDelete
åå 
(
åå 
DeleteBehavior
åå ,
.
åå, -
Restrict
åå- 5
)
åå5 6
;
åå6 7
entity
éé 
.
éé 
HasOne
éé 
(
éé 
mt
éé  
=>
éé! #
mt
éé$ &
.
éé& '
AssignedByAdmin
éé' 6
)
éé6 7
.
èè 
WithMany
èè 
(
èè 
u
èè 
=>
èè  "
u
èè# $
.
èè$ %$
TeamAssignmentsCreated
èè% ;
)
èè; <
.
êê 
HasForeignKey
êê "
(
êê" #
mt
êê# %
=>
êê& (
mt
êê) +
.
êê+ ,
AssignedByAdminId
êê, =
)
êê= >
.
ëë 
OnDelete
ëë 
(
ëë 
DeleteBehavior
ëë ,
.
ëë, -
Restrict
ëë- 5
)
ëë5 6
;
ëë6 7
entity
ìì 
.
ìì 
HasIndex
ìì 
(
ìì  
mt
ìì  "
=>
ìì# %
new
ìì& )
{
ìì* +
mt
ìì, .
.
ìì. /
	ManagerId
ìì/ 8
,
ìì8 9
mt
ìì: <
.
ìì< =

EmployeeId
ìì= G
,
ììG H
mt
ììI K
.
ììK L
IsActive
ììL T
}
ììU V
)
ììV W
.
îî 
IsUnique
îî 
(
îî 
)
îî 
.
ïï 
HasDatabaseName
ïï $
(
ïï$ %
$str
ïï% N
)
ïïN O
;
ïïO P
}
ññ 
)
ññ 
;
ññ 
modelBuilder
ôô 
.
ôô 
Entity
ôô 
<
ôô  

Department
ôô  *
>
ôô* +
(
ôô+ ,
)
ôô, -
.
ôô- .
HasData
ôô. 5
(
ôô5 6
new
öö 

Department
öö 
{
öö  
DepartmentId
öö! -
=
öö. /
$num
öö0 1
,
öö1 2
Name
öö3 7
=
öö8 9
$str
öö: R
,
ööR S
Description
ööT _
=
öö` a
$str
ööb q
,
ööq r
IsActive
öös {
=
öö| }
trueöö~ Ç
,ööÇ É
	CreatedAtööÑ ç
=ööé è
DateTimeööê ò
.ööò ô
UtcNowööô ü
}öö† °
,öö° ¢
new
õõ 

Department
õõ 
{
õõ  
DepartmentId
õõ! -
=
õõ. /
$num
õõ0 1
,
õõ1 2
Name
õõ3 7
=
õõ8 9
$str
õõ: K
,
õõK L
Description
õõM X
=
õõY Z
$str
õõ[ j
,
õõj k
IsActive
õõl t
=
õõu v
true
õõw {
,
õõ{ |
	CreatedAtõõ} Ü
=õõá à
DateTimeõõâ ë
.õõë í
UtcNowõõí ò
}õõô ö
,õõö õ
new
úú 

Department
úú 
{
úú  
DepartmentId
úú! -
=
úú. /
$num
úú0 1
,
úú1 2
Name
úú3 7
=
úú8 9
$str
úú: C
,
úúC D
Description
úúE P
=
úúQ R
$str
úúS g
,
úúg h
IsActive
úúi q
=
úúr s
true
úút x
,
úúx y
	CreatedAtúúz É
=úúÑ Ö
DateTimeúúÜ é
.úúé è
UtcNowúúè ï
}úúñ ó
,úúó ò
new
ùù 

Department
ùù 
{
ùù  
DepartmentId
ùù! -
=
ùù. /
$num
ùù0 1
,
ùù1 2
Name
ùù3 7
=
ùù8 9
$str
ùù: E
,
ùùE F
Description
ùùG R
=
ùùS T
$str
ùùU k
,
ùùk l
IsActive
ùùm u
=
ùùv w
true
ùùx |
,
ùù| }
	CreatedAtùù~ á
=ùùà â
DateTimeùùä í
.ùùí ì
UtcNowùùì ô
}ùùö õ
)
ûû 
;
ûû 
modelBuilder
°° 
.
°° 
Entity
°° 
<
°°  
Designation
°°  +
>
°°+ ,
(
°°, -
)
°°- .
.
°°. /
HasData
°°/ 6
(
°°6 7
new
¢¢ 
Designation
¢¢ 
{
¢¢  !
DesignationId
¢¢" /
=
¢¢0 1
$num
¢¢2 3
,
¢¢3 4
Title
¢¢5 :
=
¢¢; <
$str
¢¢= P
,
¢¢P Q
Description
¢¢R ]
=
¢¢^ _
$str
¢¢` v
,
¢¢v w
IsActive¢¢x Ä
=¢¢Å Ç
true¢¢É á
,¢¢á à
	CreatedAt¢¢â í
=¢¢ì î
DateTime¢¢ï ù
.¢¢ù û
UtcNow¢¢û §
}¢¢• ¶
,¢¢¶ ß
new
££ 
Designation
££ 
{
££  !
DesignationId
££" /
=
££0 1
$num
££2 3
,
££3 4
Title
££5 :
=
££; <
$str
££= W
,
££W X
Description
££Y d
=
££e f
$str££g Ñ
,££Ñ Ö
IsActive££Ü é
=££è ê
true££ë ï
,££ï ñ
	CreatedAt££ó †
=££° ¢
DateTime£££ ´
.££´ ¨
UtcNow££¨ ≤
}££≥ ¥
,££¥ µ
new
§§ 
Designation
§§ 
{
§§  !
DesignationId
§§" /
=
§§0 1
$num
§§2 3
,
§§3 4
Title
§§5 :
=
§§; <
$str
§§= H
,
§§H I
Description
§§J U
=
§§V W
$str
§§X i
,
§§i j
IsActive
§§k s
=
§§t u
true
§§v z
,
§§z {
	CreatedAt§§| Ö
=§§Ü á
DateTime§§à ê
.§§ê ë
UtcNow§§ë ó
}§§ò ô
,§§ô ö
new
•• 
Designation
•• 
{
••  !
DesignationId
••" /
=
••0 1
$num
••2 3
,
••3 4
Title
••5 :
=
••; <
$str
••= N
,
••N O
Description
••P [
=
••\ ]
$str
••^ r
,
••r s
IsActive
••t |
=
••} ~
true•• É
,••É Ñ
	CreatedAt••Ö é
=••è ê
DateTime••ë ô
.••ô ö
UtcNow••ö †
}••° ¢
,••¢ £
new
¶¶ 
Designation
¶¶ 
{
¶¶  !
DesignationId
¶¶" /
=
¶¶0 1
$num
¶¶2 3
,
¶¶3 4
Title
¶¶5 :
=
¶¶; <
$str
¶¶= K
,
¶¶K L
Description
¶¶M X
=
¶¶Y Z
$str
¶¶[ l
,
¶¶l m
IsActive
¶¶n v
=
¶¶w x
true
¶¶y }
,
¶¶} ~
	CreatedAt¶¶ à
=¶¶â ä
DateTime¶¶ã ì
.¶¶ì î
UtcNow¶¶î ö
}¶¶õ ú
,¶¶ú ù
new
ßß 
Designation
ßß 
{
ßß  !
DesignationId
ßß" /
=
ßß0 1
$num
ßß2 3
,
ßß3 4
Title
ßß5 :
=
ßß; <
$str
ßß= N
,
ßßN O
Description
ßßP [
=
ßß\ ]
$str
ßß^ r
,
ßßr s
IsActive
ßßt |
=
ßß} ~
trueßß É
,ßßÉ Ñ
	CreatedAtßßÖ é
=ßßè ê
DateTimeßßë ô
.ßßô ö
UtcNowßßö †
}ßß° ¢
)
®® 
;
®® 
}
©© 	
}
™™ 
}´´ ™ˆ
bD:\Training\Micro Project\MicroProject\OKRManagementSystem\Controllers\TeamManagementController.cs
	namespace 	
OKRManagementSystem
 
. 
Controllers )
{		 
[

 
ApiController

 
]

 
[ 
Route 

(
 
$str 
) 
] 
[ 
	Authorize 
( 
Roles 
= 
$str 
) 
]  
public 

class $
TeamManagementController )
:* +
ControllerBase, :
{ 
private 
readonly "
ITeamManagementService /"
_teamManagementService0 F
;F G
public $
TeamManagementController '
(' ("
ITeamManagementService( >!
teamManagementService? T
)T U
{ 	"
_teamManagementService "
=# $!
teamManagementService% :
;: ;
} 	
[ 	
HttpGet	 
( 
$str 
) 
] 
public 
async 
Task 
< 
ActionResult &
<& '
TeamOverviewDTO' 6
>6 7
>7 8
GetTeamOverview9 H
(H I
)I J
{ 	
try   
{!! 
var"" 
overview"" 
="" 
await"" $"
_teamManagementService""% ;
.""; < 
GetTeamOverviewAsync""< P
(""P Q
)""Q R
;""R S
return## 
Ok## 
(## 
overview## "
)##" #
;### $
}$$ 
catch%% 
(%% 
	Exception%% 
ex%% 
)%%  
{&& 
return'' 

StatusCode'' !
(''! "
$num''" %
,''% &
new''' *
{''+ ,
message''- 4
=''5 6
$str''7 V
,''V W
details''X _
=''` a
ex''b d
.''d e
Message''e l
}''m n
)''n o
;''o p
}(( 
})) 	
[.. 	
HttpGet..	 
(.. 
$str.. 
).. 
].. 
public// 
async// 
Task// 
<// 
ActionResult// &
<//& '
IEnumerable//' 2
<//2 3
ManagerWithTeamDTO//3 E
>//E F
>//F G
>//G H#
GetAllManagersWithTeams//I `
(//` a
)//a b
{00 	
try11 
{22 
var33 
managers33 
=33 
await33 $"
_teamManagementService33% ;
.33; <(
GetAllManagersWithTeamsAsync33< X
(33X Y
)33Y Z
;33Z [
return44 
Ok44 
(44 
managers44 "
)44" #
;44# $
}55 
catch66 
(66 
	Exception66 
ex66 
)66  
{77 
return88 

StatusCode88 !
(88! "
$num88" %
,88% &
new88' *
{88+ ,
message88- 4
=885 6
$str887 Q
,88Q R
details88S Z
=88[ \
ex88] _
.88_ `
Message88` g
}88h i
)88i j
;88j k
}99 
}:: 	
[?? 	
HttpGet??	 
(?? 
$str?? '
)??' (
]??( )
public@@ 
async@@ 
Task@@ 
<@@ 
ActionResult@@ &
<@@& '
ManagerWithTeamDTO@@' 9
>@@9 :
>@@: ;
GetManagerWithTeam@@< N
(@@N O
int@@O R
	managerId@@S \
)@@\ ]
{AA 	
ifCC 
(CC 
	managerIdCC 
<=CC 
$numCC 
)CC 
returnDD 

BadRequestDD !
(DD! "
newDD" %
{DD& '
messageDD( /
=DD0 1
$strDD2 Q
}DDR S
)DDS T
;DDT U
tryFF 
{GG 
varHH 
managerHH 
=HH 
awaitHH #"
_teamManagementServiceHH$ :
.HH: ;#
GetManagerWithTeamAsyncHH; R
(HHR S
	managerIdHHS \
)HH\ ]
;HH] ^
ifII 
(II 
managerII 
==II 
nullII #
)II# $
returnJJ 
NotFoundJJ #
(JJ# $
newJJ$ '
{JJ( )
messageJJ* 1
=JJ2 3
$strJJ4 Z
}JJ[ \
)JJ\ ]
;JJ] ^
returnLL 
OkLL 
(LL 
managerLL !
)LL! "
;LL" #
}MM 
catchNN 
(NN 
ArgumentExceptionNN $
exNN% '
)NN' (
{OO 
returnPP 

BadRequestPP !
(PP! "
newPP" %
{PP& '
messagePP( /
=PP0 1
exPP2 4
.PP4 5
MessagePP5 <
}PP= >
)PP> ?
;PP? @
}QQ 
catchRR 
(RR 
	ExceptionRR 
exRR 
)RR  
{SS 
returnTT 

StatusCodeTT !
(TT! "
$numTT" %
,TT% &
newTT' *
{TT+ ,
messageTT- 4
=TT5 6
$strTT7 X
,TTX Y
detailsTTZ a
=TTb c
exTTd f
.TTf g
MessageTTg n
}TTo p
)TTp q
;TTq r
}UU 
}VV 	
[[[ 	
HttpGet[[	 
([[ 
$str[[ '
)[[' (
][[( )
public\\ 
async\\ 
Task\\ 
<\\ 
ActionResult\\ &
<\\& '
IEnumerable\\' 2
<\\2 3
EmployeeBasicDTO\\3 C
>\\C D
>\\D E
>\\E F"
GetUnassignedEmployees\\G ]
(\\] ^
)\\^ _
{]] 	
try^^ 
{__ 
var`` 
	employees`` 
=`` 
await``  %"
_teamManagementService``& <
.``< ='
GetUnassignedEmployeesAsync``= X
(``X Y
)``Y Z
;``Z [
returnaa 
Okaa 
(aa 
	employeesaa #
)aa# $
;aa$ %
}bb 
catchcc 
(cc 
	Exceptioncc 
excc 
)cc  
{dd 
returnee 

StatusCodeee !
(ee! "
$numee" %
,ee% &
newee' *
{ee+ ,
messageee- 4
=ee5 6
$stree7 ]
,ee] ^
detailsee_ f
=eeg h
exeei k
.eek l
Messageeel s
}eet u
)eeu v
;eev w
}ff 
}gg 	
[ll 	
HttpGetll	 
(ll 
$strll 1
)ll1 2
]ll2 3
publicmm 
asyncmm 
Taskmm 
<mm 
ActionResultmm &
<mm& '
IEnumerablemm' 2
<mm2 3
EmployeeBasicDTOmm3 C
>mmC D
>mmD E
>mmE F!
GetEmployeesByManagermmG \
(mm\ ]
intmm] `
	managerIdmma j
)mmj k
{nn 	
ifpp 
(pp 
	managerIdpp 
<=pp 
$numpp 
)pp 
returnqq 

BadRequestqq !
(qq! "
newqq" %
{qq& '
messageqq( /
=qq0 1
$strqq2 Q
}qqR S
)qqS T
;qqT U
tryss 
{tt 
varuu 
	employeesuu 
=uu 
awaituu  %"
_teamManagementServiceuu& <
.uu< =&
GetEmployeesByManagerAsyncuu= W
(uuW X
	managerIduuX a
)uua b
;uub c
returnvv 
Okvv 
(vv 
	employeesvv #
)vv# $
;vv$ %
}ww 
catchxx 
(xx 
ArgumentExceptionxx $
exxx% '
)xx' (
{yy 
returnzz 

BadRequestzz !
(zz! "
newzz" %
{zz& '
messagezz( /
=zz0 1
exzz2 4
.zz4 5
Messagezz5 <
}zz= >
)zz> ?
;zz? @
}{{ 
catch|| 
(|| 
	Exception|| 
ex|| 
)||  
{}} 
return~~ 

StatusCode~~ !
(~~! "
$num~~" %
,~~% &
new~~' *
{~~+ ,
message~~- 4
=~~5 6
$str~~7 U
,~~U V
details~~W ^
=~~_ `
ex~~a c
.~~c d
Message~~d k
}~~l m
)~~m n
;~~n o
} 
}
ÄÄ 	
[
ÖÖ 	
HttpGet
ÖÖ	 
(
ÖÖ 
$str
ÖÖ 2
)
ÖÖ2 3
]
ÖÖ3 4
public
ÜÜ 
async
ÜÜ 
Task
ÜÜ 
<
ÜÜ 
ActionResult
ÜÜ &
<
ÜÜ& '
IEnumerable
ÜÜ' 2
<
ÜÜ2 3
string
ÜÜ3 9
>
ÜÜ9 :
>
ÜÜ: ;
>
ÜÜ; <#
GetManagersByEmployee
ÜÜ= R
(
ÜÜR S
int
ÜÜS V

employeeId
ÜÜW a
)
ÜÜa b
{
áá 	
if
ââ 
(
ââ 

employeeId
ââ 
<=
ââ 
$num
ââ 
)
ââ  
return
ää 

BadRequest
ää !
(
ää! "
new
ää" %
{
ää& '
message
ää( /
=
ää0 1
$str
ää2 R
}
ääS T
)
ääT U
;
ääU V
try
åå 
{
çç 
var
éé 
managerNames
éé  
=
éé! "
await
éé# ($
_teamManagementService
éé) ?
.
éé? @,
GetManagerNamesByEmployeeAsync
éé@ ^
(
éé^ _

employeeId
éé_ i
)
ééi j
;
ééj k
return
èè 
Ok
èè 
(
èè 
managerNames
èè &
)
èè& '
;
èè' (
}
êê 
catch
ëë 
(
ëë 
ArgumentException
ëë $
ex
ëë% '
)
ëë' (
{
íí 
return
ìì 

BadRequest
ìì !
(
ìì! "
new
ìì" %
{
ìì& '
message
ìì( /
=
ìì0 1
ex
ìì2 4
.
ìì4 5
Message
ìì5 <
}
ìì= >
)
ìì> ?
;
ìì? @
}
îî 
catch
ïï 
(
ïï 
	Exception
ïï 
ex
ïï 
)
ïï  
{
ññ 
return
óó 

StatusCode
óó !
(
óó! "
$num
óó" %
,
óó% &
new
óó' *
{
óó+ ,
message
óó- 4
=
óó5 6
$str
óó7 Z
,
óóZ [
details
óó\ c
=
óód e
ex
óóf h
.
óóh i
Message
óói p
}
óóq r
)
óór s
;
óós t
}
òò 
}
ôô 	
[
¢¢ 	
HttpPost
¢¢	 
(
¢¢ 
$str
¢¢ &
)
¢¢& '
]
¢¢' (
public
££ 
async
££ 
Task
££ 
<
££ 
ActionResult
££ &
<
££& '
UserDTO
££' .
>
££. /
>
££/ 0&
PromoteEmployeeToManager
££1 I
(
££I J
[
££J K
FromBody
££K S
]
££S T
CreateManagerDTO
££U e
createManagerDto
££f v
)
££v w
{
§§ 	
if
•• 
(
•• 
!
•• 

ModelState
•• 
.
•• 
IsValid
•• #
)
••# $
return
¶¶ 

BadRequest
¶¶ !
(
¶¶! "

ModelState
¶¶" ,
)
¶¶, -
;
¶¶- .
if
©© 
(
©© 
createManagerDto
©©  
.
©©  !
UserId
©©! '
<=
©©( *
$num
©©+ ,
)
©©, -
return
™™ 

BadRequest
™™ !
(
™™! "
new
™™" %
{
™™& '
message
™™( /
=
™™0 1
$str
™™2 N
}
™™O P
)
™™P Q
;
™™Q R
try
¨¨ 
{
≠≠ 
var
ÆÆ 
adminIdClaim
ÆÆ  
=
ÆÆ! "
User
ÆÆ# '
.
ÆÆ' (
	FindFirst
ÆÆ( 1
(
ÆÆ1 2

ClaimTypes
ÆÆ2 <
.
ÆÆ< =
NameIdentifier
ÆÆ= K
)
ÆÆK L
;
ÆÆL M
if
ØØ 
(
ØØ 
adminIdClaim
ØØ  
==
ØØ! #
null
ØØ$ (
||
ØØ) +
!
ØØ, -
int
ØØ- 0
.
ØØ0 1
TryParse
ØØ1 9
(
ØØ9 :
adminIdClaim
ØØ: F
.
ØØF G
Value
ØØG L
,
ØØL M
out
ØØN Q
var
ØØR U
adminId
ØØV ]
)
ØØ] ^
)
ØØ^ _
return
∞∞ 
Unauthorized
∞∞ '
(
∞∞' (
new
∞∞( +
{
∞∞, -
message
∞∞. 5
=
∞∞6 7
$str
∞∞8 N
}
∞∞O P
)
∞∞P Q
;
∞∞Q R
var
≤≤ 
promotedUser
≤≤  
=
≤≤! "
await
≤≤# ($
_teamManagementService
≤≤) ?
.
≤≤? @+
PromoteEmployeeToManagerAsync
≤≤@ ]
(
≤≤] ^
createManagerDto
≥≥ $
.
≥≥$ %
UserId
≥≥% +
,
≥≥+ ,
adminId
¥¥ 
,
¥¥ 
createManagerDto
µµ $
.
µµ$ %
Notes
µµ% *
)
∂∂ 
;
∂∂ 
return
∏∏ 
Ok
∏∏ 
(
∏∏ 
new
∏∏ 
{
ππ 
message
∫∫ 
=
∫∫ 
$str
∫∫ I
,
∫∫I J
user
ªª 
=
ªª 
promotedUser
ªª '
}
ºº 
)
ºº 
;
ºº 
}
ΩΩ 
catch
ææ 
(
ææ 
ArgumentException
ææ $
ex
ææ% '
)
ææ' (
{
øø 
return
¿¿ 

BadRequest
¿¿ !
(
¿¿! "
new
¿¿" %
{
¿¿& '
message
¿¿( /
=
¿¿0 1
ex
¿¿2 4
.
¿¿4 5
Message
¿¿5 <
}
¿¿= >
)
¿¿> ?
;
¿¿? @
}
¡¡ 
catch
¬¬ 
(
¬¬ 
	Exception
¬¬ 
ex
¬¬ 
)
¬¬  
{
√√ 
return
ƒƒ 

StatusCode
ƒƒ !
(
ƒƒ! "
$num
ƒƒ" %
,
ƒƒ% &
new
ƒƒ' *
{
ƒƒ+ ,
message
ƒƒ- 4
=
ƒƒ5 6
$str
ƒƒ7 S
,
ƒƒS T
details
ƒƒU \
=
ƒƒ] ^
ex
ƒƒ_ a
.
ƒƒa b
Message
ƒƒb i
}
ƒƒj k
)
ƒƒk l
;
ƒƒl m
}
≈≈ 
}
∆∆ 	
[
ÀÀ 	
HttpPost
ÀÀ	 
(
ÀÀ 
$str
ÀÀ 2
)
ÀÀ2 3
]
ÀÀ3 4
public
ÃÃ 
async
ÃÃ 
Task
ÃÃ 
<
ÃÃ 
ActionResult
ÃÃ &
<
ÃÃ& '
UserDTO
ÃÃ' .
>
ÃÃ. /
>
ÃÃ/ 0%
DemoteManagerToEmployee
ÃÃ1 H
(
ÃÃH I
int
ÃÃI L
	managerId
ÃÃM V
,
ÃÃV W
[
ÃÃX Y
FromBody
ÃÃY a
]
ÃÃa b!
UnassignEmployeeDTO
ÃÃc v
	demoteDtoÃÃw Ä
)ÃÃÄ Å
{
ÕÕ 	
if
œœ 
(
œœ 
	managerId
œœ 
<=
œœ 
$num
œœ 
)
œœ 
return
–– 

BadRequest
–– !
(
––! "
new
––" %
{
––& '
message
––( /
=
––0 1
$str
––2 Q
}
––R S
)
––S T
;
––T U
try
““ 
{
”” 
var
‘‘ 
adminIdClaim
‘‘  
=
‘‘! "
User
‘‘# '
.
‘‘' (
	FindFirst
‘‘( 1
(
‘‘1 2

ClaimTypes
‘‘2 <
.
‘‘< =
NameIdentifier
‘‘= K
)
‘‘K L
;
‘‘L M
if
’’ 
(
’’ 
adminIdClaim
’’  
==
’’! #
null
’’$ (
||
’’) +
!
’’, -
int
’’- 0
.
’’0 1
TryParse
’’1 9
(
’’9 :
adminIdClaim
’’: F
.
’’F G
Value
’’G L
,
’’L M
out
’’N Q
var
’’R U
adminId
’’V ]
)
’’] ^
)
’’^ _
return
÷÷ 
Unauthorized
÷÷ '
(
÷÷' (
new
÷÷( +
{
÷÷, -
message
÷÷. 5
=
÷÷6 7
$str
÷÷8 N
}
÷÷O P
)
÷÷P Q
;
÷÷Q R
var
ÿÿ 
demotedUser
ÿÿ 
=
ÿÿ  !
await
ÿÿ" '$
_teamManagementService
ÿÿ( >
.
ÿÿ> ?*
DemoteManagerToEmployeeAsync
ÿÿ? [
(
ÿÿ[ \
	managerId
ŸŸ 
,
ŸŸ 
adminId
⁄⁄ 
,
⁄⁄ 
	demoteDto
€€ 
.
€€ 
Reason
€€ $
)
‹‹ 
;
‹‹ 
return
ﬁﬁ 
Ok
ﬁﬁ 
(
ﬁﬁ 
new
ﬁﬁ 
{
ﬂﬂ 
message
‡‡ 
=
‡‡ 
$str
‡‡ H
,
‡‡H I
user
·· 
=
·· 
demotedUser
·· &
}
‚‚ 
)
‚‚ 
;
‚‚ 
}
„„ 
catch
‰‰ 
(
‰‰ 
ArgumentException
‰‰ $
ex
‰‰% '
)
‰‰' (
{
ÂÂ 
return
ÊÊ 

BadRequest
ÊÊ !
(
ÊÊ! "
new
ÊÊ" %
{
ÊÊ& '
message
ÊÊ( /
=
ÊÊ0 1
ex
ÊÊ2 4
.
ÊÊ4 5
Message
ÊÊ5 <
}
ÊÊ= >
)
ÊÊ> ?
;
ÊÊ? @
}
ÁÁ 
catch
ËË 
(
ËË 
	Exception
ËË 
ex
ËË 
)
ËË  
{
ÈÈ 
return
ÍÍ 

StatusCode
ÍÍ !
(
ÍÍ! "
$num
ÍÍ" %
,
ÍÍ% &
new
ÍÍ' *
{
ÍÍ+ ,
message
ÍÍ- 4
=
ÍÍ5 6
$str
ÍÍ7 Q
,
ÍÍQ R
details
ÍÍS Z
=
ÍÍ[ \
ex
ÍÍ] _
.
ÍÍ_ `
Message
ÍÍ` g
}
ÍÍh i
)
ÍÍi j
;
ÍÍj k
}
ÎÎ 
}
ÏÏ 	
[
ıı 	
HttpPost
ıı	 
(
ıı 
$str
ıı $
)
ıı$ %
]
ıı% &
public
ˆˆ 
async
ˆˆ 
Task
ˆˆ 
<
ˆˆ 
ActionResult
ˆˆ &
<
ˆˆ& '
IEnumerable
ˆˆ' 2
<
ˆˆ2 3
ManagerTeamDTO
ˆˆ3 A
>
ˆˆA B
>
ˆˆB C
>
ˆˆC D&
AssignEmployeesToManager
ˆˆE ]
(
ˆˆ] ^
[
ˆˆ^ _
FromBody
ˆˆ_ g
]
ˆˆg h)
AssignEmployeeToManagerDTOˆˆi É
	assignDtoˆˆÑ ç
)ˆˆç é
{
˜˜ 	
if
¯¯ 
(
¯¯ 
!
¯¯ 

ModelState
¯¯ 
.
¯¯ 
IsValid
¯¯ #
)
¯¯# $
return
˘˘ 

BadRequest
˘˘ !
(
˘˘! "

ModelState
˘˘" ,
)
˘˘, -
;
˘˘- .
if
¸¸ 
(
¸¸ 
	assignDto
¸¸ 
.
¸¸ 
	ManagerId
¸¸ #
<=
¸¸$ &
$num
¸¸' (
)
¸¸( )
return
˝˝ 

BadRequest
˝˝ !
(
˝˝! "
new
˝˝" %
{
˝˝& '
message
˝˝( /
=
˝˝0 1
$str
˝˝2 Q
}
˝˝R S
)
˝˝S T
;
˝˝T U
if
ˇˇ 
(
ˇˇ 
!
ˇˇ 
	assignDto
ˇˇ 
.
ˇˇ 
EmployeeIds
ˇˇ &
.
ˇˇ& '
Any
ˇˇ' *
(
ˇˇ* +
)
ˇˇ+ ,
)
ˇˇ, -
return
ÄÄ 

BadRequest
ÄÄ !
(
ÄÄ! "
new
ÄÄ" %
{
ÄÄ& '
message
ÄÄ( /
=
ÄÄ0 1
$str
ÄÄ2 [
}
ÄÄ\ ]
)
ÄÄ] ^
;
ÄÄ^ _
if
ÇÇ 
(
ÇÇ 
	assignDto
ÇÇ 
.
ÇÇ 
EmployeeIds
ÇÇ %
.
ÇÇ% &
Any
ÇÇ& )
(
ÇÇ) *
id
ÇÇ* ,
=>
ÇÇ- /
id
ÇÇ0 2
<=
ÇÇ3 5
$num
ÇÇ6 7
)
ÇÇ7 8
)
ÇÇ8 9
return
ÉÉ 

BadRequest
ÉÉ !
(
ÉÉ! "
new
ÉÉ" %
{
ÉÉ& '
message
ÉÉ( /
=
ÉÉ0 1
$str
ÉÉ2 d
}
ÉÉe f
)
ÉÉf g
;
ÉÉg h
if
ÖÖ 
(
ÖÖ 
	assignDto
ÖÖ 
.
ÖÖ 
EmployeeIds
ÖÖ %
.
ÖÖ% &
Count
ÖÖ& +
>
ÖÖ, -
$num
ÖÖ. 0
)
ÖÖ0 1
return
ÜÜ 

BadRequest
ÜÜ !
(
ÜÜ! "
new
ÜÜ" %
{
ÜÜ& '
message
ÜÜ( /
=
ÜÜ0 1
$str
ÜÜ2 a
}
ÜÜb c
)
ÜÜc d
;
ÜÜd e
if
ââ 
(
ââ 
	assignDto
ââ 
.
ââ 
EmployeeIds
ââ %
.
ââ% &
Count
ââ& +
!=
ââ, .
	assignDto
ââ/ 8
.
ââ8 9
EmployeeIds
ââ9 D
.
ââD E
Distinct
ââE M
(
ââM N
)
ââN O
.
ââO P
Count
ââP U
(
ââU V
)
ââV W
)
ââW X
return
ää 

BadRequest
ää !
(
ää! "
new
ää" %
{
ää& '
message
ää( /
=
ää0 1
$str
ää2 [
}
ää\ ]
)
ää] ^
;
ää^ _
try
åå 
{
çç 
var
éé 
adminIdClaim
éé  
=
éé! "
User
éé# '
.
éé' (
	FindFirst
éé( 1
(
éé1 2

ClaimTypes
éé2 <
.
éé< =
NameIdentifier
éé= K
)
ééK L
;
ééL M
if
èè 
(
èè 
adminIdClaim
èè  
==
èè! #
null
èè$ (
||
èè) +
!
èè, -
int
èè- 0
.
èè0 1
TryParse
èè1 9
(
èè9 :
adminIdClaim
èè: F
.
èèF G
Value
èèG L
,
èèL M
out
èèN Q
var
èèR U
adminId
èèV ]
)
èè] ^
)
èè^ _
return
êê 
Unauthorized
êê '
(
êê' (
new
êê( +
{
êê, -
message
êê. 5
=
êê6 7
$str
êê8 N
}
êêO P
)
êêP Q
;
êêQ R
var
íí 
assignments
íí 
=
íí  !
await
íí" '$
_teamManagementService
íí( >
.
íí> ?+
AssignEmployeesToManagerAsync
íí? \
(
íí\ ]
	assignDto
íí] f
,
ííf g
adminId
ííh o
)
íío p
;
ííp q
return
îî 
Ok
îî 
(
îî 
new
îî 
{
ïï 
message
ññ 
=
ññ 
$"
ññ  
$str
ññ  6
{
ññ6 7
assignments
ññ7 B
.
ññB C
Count
ññC H
(
ññH I
)
ññI J
}
ññJ K
$str
ññK b
"
ññb c
,
ññc d
assignments
óó 
=
óó  !
assignments
óó" -
}
òò 
)
òò 
;
òò 
}
ôô 
catch
öö 
(
öö 
ArgumentException
öö $
ex
öö% '
)
öö' (
{
õõ 
return
úú 

BadRequest
úú !
(
úú! "
new
úú" %
{
úú& '
message
úú( /
=
úú0 1
ex
úú2 4
.
úú4 5
Message
úú5 <
}
úú= >
)
úú> ?
;
úú? @
}
ùù 
catch
ûû 
(
ûû 
	Exception
ûû 
ex
ûû 
)
ûû  
{
üü 
return
†† 

StatusCode
†† !
(
††! "
$num
††" %
,
††% &
new
††' *
{
††+ ,
message
††- 4
=
††5 6
$str
††7 S
,
††S T
details
††U \
=
††] ^
ex
††_ a
.
††a b
Message
††b i
}
††j k
)
††k l
;
††l m
}
°° 
}
¢¢ 	
[
ßß 	
HttpPost
ßß	 
(
ßß 
$str
ßß 5
)
ßß5 6
]
ßß6 7
public
®® 
async
®® 
Task
®® 
<
®® 
ActionResult
®® &
>
®®& ')
UnassignEmployeeFromManager
®®( C
(
®®C D
int
®®D G
managerTeamId
®®H U
,
®®U V
[
®®W X
FromBody
®®X `
]
®®` a!
UnassignEmployeeDTO
®®b u
unassignDto®®v Å
)®®Å Ç
{
©© 	
if
´´ 
(
´´ 
managerTeamId
´´ 
<=
´´  
$num
´´! "
)
´´" #
return
¨¨ 

BadRequest
¨¨ !
(
¨¨! "
new
¨¨" %
{
¨¨& '
message
¨¨( /
=
¨¨0 1
$str
¨¨2 V
}
¨¨W X
)
¨¨X Y
;
¨¨Y Z
try
ÆÆ 
{
ØØ 
var
∞∞ 
result
∞∞ 
=
∞∞ 
await
∞∞ "$
_teamManagementService
∞∞# 9
.
∞∞9 :.
 UnassignEmployeeFromManagerAsync
∞∞: Z
(
∞∞Z [
managerTeamId
∞∞[ h
,
∞∞h i
unassignDto
∞∞j u
.
∞∞u v
Reason
∞∞v |
)
∞∞| }
;
∞∞} ~
if
≤≤ 
(
≤≤ 
!
≤≤ 
result
≤≤ 
)
≤≤ 
return
≥≥ 
NotFound
≥≥ #
(
≥≥# $
new
≥≥$ '
{
≥≥( )
message
≥≥* 1
=
≥≥2 3
$str
≥≥4 d
}
≥≥e f
)
≥≥f g
;
≥≥g h
return
µµ 
Ok
µµ 
(
µµ 
new
µµ 
{
µµ 
message
µµ  '
=
µµ( )
$str
µµ* L
}
µµM N
)
µµN O
;
µµO P
}
∂∂ 
catch
∑∑ 
(
∑∑ 
ArgumentException
∑∑ $
ex
∑∑% '
)
∑∑' (
{
∏∏ 
return
ππ 

BadRequest
ππ !
(
ππ! "
new
ππ" %
{
ππ& '
message
ππ( /
=
ππ0 1
ex
ππ2 4
.
ππ4 5
Message
ππ5 <
}
ππ= >
)
ππ> ?
;
ππ? @
}
∫∫ 
catch
ªª 
(
ªª 
	Exception
ªª 
ex
ªª 
)
ªª  
{
ºº 
return
ΩΩ 

StatusCode
ΩΩ !
(
ΩΩ! "
$num
ΩΩ" %
,
ΩΩ% &
new
ΩΩ' *
{
ΩΩ+ ,
message
ΩΩ- 4
=
ΩΩ5 6
$str
ΩΩ7 T
,
ΩΩT U
details
ΩΩV ]
=
ΩΩ^ _
ex
ΩΩ` b
.
ΩΩb c
Message
ΩΩc j
}
ΩΩk l
)
ΩΩl m
;
ΩΩm n
}
ææ 
}
øø 	
[
ƒƒ 	
HttpPost
ƒƒ	 
(
ƒƒ 
$str
ƒƒ %
)
ƒƒ% &
]
ƒƒ& '
public
≈≈ 
async
≈≈ 
Task
≈≈ 
<
≈≈ 
ActionResult
≈≈ &
>
≈≈& '
ReassignEmployee
≈≈( 8
(
≈≈8 9
[
≈≈9 :
FromBody
≈≈: B
]
≈≈B C!
ReassignEmployeeDTO
≈≈D W
reassignDto
≈≈X c
)
≈≈c d
{
∆∆ 	
if
«« 
(
«« 
!
«« 

ModelState
«« 
.
«« 
IsValid
«« #
)
««# $
return
»» 

BadRequest
»» !
(
»»! "

ModelState
»»" ,
)
»», -
;
»»- .
if
ÀÀ 
(
ÀÀ 
reassignDto
ÀÀ 
.
ÀÀ 

EmployeeId
ÀÀ &
<=
ÀÀ' )
$num
ÀÀ* +
)
ÀÀ+ ,
return
ÃÃ 

BadRequest
ÃÃ !
(
ÃÃ! "
new
ÃÃ" %
{
ÃÃ& '
message
ÃÃ( /
=
ÃÃ0 1
$str
ÃÃ2 R
}
ÃÃS T
)
ÃÃT U
;
ÃÃU V
if
ŒŒ 
(
ŒŒ 
reassignDto
ŒŒ 
.
ŒŒ 
FromManagerId
ŒŒ )
<=
ŒŒ* ,
$num
ŒŒ- .
)
ŒŒ. /
return
œœ 

BadRequest
œœ !
(
œœ! "
new
œœ" %
{
œœ& '
message
œœ( /
=
œœ0 1
$str
œœ2 X
}
œœY Z
)
œœZ [
;
œœ[ \
if
—— 
(
—— 
reassignDto
—— 
.
—— 
ToManagerId
—— '
<=
——( *
$num
——+ ,
)
——, -
return
““ 

BadRequest
““ !
(
““! "
new
““" %
{
““& '
message
““( /
=
““0 1
$str
““2 ]
}
““^ _
)
““_ `
;
““` a
if
‘‘ 
(
‘‘ 
reassignDto
‘‘ 
.
‘‘ 
FromManagerId
‘‘ )
==
‘‘* ,
reassignDto
‘‘- 8
.
‘‘8 9
ToManagerId
‘‘9 D
)
‘‘D E
return
’’ 

BadRequest
’’ !
(
’’! "
new
’’" %
{
’’& '
message
’’( /
=
’’0 1
$str
’’2 g
}
’’h i
)
’’i j
;
’’j k
try
◊◊ 
{
ÿÿ 
var
ŸŸ 
adminIdClaim
ŸŸ  
=
ŸŸ! "
User
ŸŸ# '
.
ŸŸ' (
	FindFirst
ŸŸ( 1
(
ŸŸ1 2

ClaimTypes
ŸŸ2 <
.
ŸŸ< =
NameIdentifier
ŸŸ= K
)
ŸŸK L
;
ŸŸL M
if
⁄⁄ 
(
⁄⁄ 
adminIdClaim
⁄⁄  
==
⁄⁄! #
null
⁄⁄$ (
||
⁄⁄) +
!
⁄⁄, -
int
⁄⁄- 0
.
⁄⁄0 1
TryParse
⁄⁄1 9
(
⁄⁄9 :
adminIdClaim
⁄⁄: F
.
⁄⁄F G
Value
⁄⁄G L
,
⁄⁄L M
out
⁄⁄N Q
var
⁄⁄R U
adminId
⁄⁄V ]
)
⁄⁄] ^
)
⁄⁄^ _
return
€€ 
Unauthorized
€€ '
(
€€' (
new
€€( +
{
€€, -
message
€€. 5
=
€€6 7
$str
€€8 N
}
€€O P
)
€€P Q
;
€€Q R
var
›› 
result
›› 
=
›› 
await
›› "$
_teamManagementService
››# 9
.
››9 :#
ReassignEmployeeAsync
››: O
(
››O P
reassignDto
ﬁﬁ 
.
ﬁﬁ  

EmployeeId
ﬁﬁ  *
,
ﬁﬁ* +
reassignDto
ﬂﬂ 
.
ﬂﬂ  
FromManagerId
ﬂﬂ  -
,
ﬂﬂ- .
reassignDto
‡‡ 
.
‡‡  
ToManagerId
‡‡  +
,
‡‡+ ,
adminId
·· 
,
·· 
reassignDto
‚‚ 
.
‚‚  
Notes
‚‚  %
)
„„ 
;
„„ 
if
ÂÂ 
(
ÂÂ 
!
ÂÂ 
result
ÂÂ 
)
ÂÂ 
return
ÊÊ 

BadRequest
ÊÊ %
(
ÊÊ% &
new
ÊÊ& )
{
ÊÊ* +
message
ÊÊ, 3
=
ÊÊ4 5
$str
ÊÊ6 |
}
ÊÊ} ~
)
ÊÊ~ 
;ÊÊ Ä
return
ËË 
Ok
ËË 
(
ËË 
new
ËË 
{
ËË 
message
ËË  '
=
ËË( )
$str
ËË* L
}
ËËM N
)
ËËN O
;
ËËO P
}
ÈÈ 
catch
ÍÍ 
(
ÍÍ 
ArgumentException
ÍÍ $
ex
ÍÍ% '
)
ÍÍ' (
{
ÎÎ 
return
ÏÏ 

BadRequest
ÏÏ !
(
ÏÏ! "
new
ÏÏ" %
{
ÏÏ& '
message
ÏÏ( /
=
ÏÏ0 1
ex
ÏÏ2 4
.
ÏÏ4 5
Message
ÏÏ5 <
}
ÏÏ= >
)
ÏÏ> ?
;
ÏÏ? @
}
ÌÌ 
catch
ÓÓ 
(
ÓÓ 
	Exception
ÓÓ 
ex
ÓÓ 
)
ÓÓ  
{
ÔÔ 
return
 

StatusCode
 !
(
! "
$num
" %
,
% &
new
' *
{
+ ,
message
- 4
=
5 6
$str
7 T
,
T U
details
V ]
=
^ _
ex
` b
.
b c
Message
c j
}
k l
)
l m
;
m n
}
ÒÒ 
}
ÚÚ 	
}
ÛÛ 
}ÙÙ Ê
`D:\Training\Micro Project\MicroProject\OKRManagementSystem\Controllers\NotificationController.cs
	namespace 	
OKRManagementSystem
 
. 
Controllers )
{ 
[ 
ApiController 
] 
[		 
Route		 

(		
 
$str		 
)		 
]		 
[

 
	Authorize

 
]

 
public 

class "
NotificationController '
:( )
ControllerBase* 8
{ 
private 
readonly  
INotificationService - 
_notificationService. B
;B C
public "
NotificationController %
(% & 
INotificationService& :
notificationService; N
)N O
{ 	 
_notificationService  
=! "
notificationService# 6
;6 7
} 	
[ 	
HttpPost	 
] 
[ 	
	Authorize	 
( 
Roles 
= 
$str *
)* +
]+ ,
public 
async 
Task 
< 
ActionResult &
>& '
SendNotification( 8
(8 9
[9 :
FromBody: B
]B C!
CreateNotificationDTOD Y!
createNotificationDtoZ o
)o p
{ 	
if 
( 
! 

ModelState 
. 
IsValid #
)# $
{ 
return 

BadRequest !
(! "

ModelState" ,
), -
;- .
} 
await  
_notificationService &
.& '!
SendNotificationAsync' <
(< =!
createNotificationDto= R
)R S
;S T
return 
Ok 
( 
) 
; 
} 	
[!! 	
HttpPost!!	 
(!! 
$str!! !
)!!! "
]!!" #
["" 	
	Authorize""	 
("" 
Roles"" 
="" 
$str"" "
)""" #
]""# $
public## 
async## 
Task## 
<## 
ActionResult## &
>##& '
CheckOverdueTasks##( 9
(##9 :
)##: ;
{$$ 	
await%%  
_notificationService%% &
.%%& '#
NotifyOverdueTasksAsync%%' >
(%%> ?
)%%? @
;%%@ A
return&& 
Ok&& 
(&& 
new&& 
{&& 
message&& #
=&&$ %
$str&&& G
}&&H I
)&&I J
;&&J K
}'' 	
}(( 
})) ‚“
[D:\Training\Micro Project\MicroProject\OKRManagementSystem\Controllers\ManagerController.cs
	namespace 	
OKRManagementSystem
 
. 
Controllers )
{		 
[

 
ApiController

 
]

 
[ 
Route 

(
 
$str 
) 
] 
[ 
	Authorize 
( 
Roles 
= 
$str  
)  !
]! "
public 

class 
ManagerController "
:# $
ControllerBase% 3
{ 
private 
readonly 
IManagerService (
_managerService) 8
;8 9
public 
ManagerController  
(  !
IManagerService! 0
managerService1 ?
)? @
{ 	
_managerService 
= 
managerService ,
;, -
} 	
[ 	
HttpGet	 
( 
$str 
) 
] 
public 
async 
Task 
< 
ActionResult &
<& '
IEnumerable' 2
<2 3
ObjectiveDTO3 ?
>? @
>@ A
>A B!
GetAssignedObjectivesC X
(X Y
)Y Z
{ 	
try 
{ 
var 
managerIdClaim "
=# $
User% )
.) *
	FindFirst* 3
(3 4

ClaimTypes4 >
.> ?
NameIdentifier? M
)M N
;N O
if 
( 
managerIdClaim "
==# %
null& *
||+ -
!. /
int/ 2
.2 3
TryParse3 ;
(; <
managerIdClaim< J
.J K
ValueK P
,P Q
outR U
varV Y
	managerIdZ c
)c d
)d e
{ 
return 
Unauthorized '
(' (
)( )
;) *
}   
var"" 

objectives"" 
=""  
await""! &
_managerService""' 6
.""6 7&
GetAssignedObjectivesAsync""7 Q
(""Q R
	managerId""R [
)""[ \
;""\ ]
return## 
Ok## 
(## 

objectives## $
)##$ %
;##% &
}$$ 
catch%% 
(%% 
	Exception%% 
ex%% 
)%%  
{&& 
return'' 

StatusCode'' !
(''! "
$num''" %
,''% &
new''' *
{''+ ,
message''- 4
=''5 6
$str''7 S
,''S T
details''U \
=''] ^
ex''_ a
.''a b
Message''b i
}''j k
)''k l
;''l m
}(( 
})) 	
[++ 	
HttpPost++	 
(++ 
$str++ 7
)++7 8
]++8 9
public,, 
async,, 
Task,, 
<,, 
ActionResult,, &
<,,& '
IEnumerable,,' 2
<,,2 3
KeyResultDTO,,3 ?
>,,? @
>,,@ A
>,,A B
CreateKeyResults,,C S
(,,S T
int,,T W
objectiveId,,X c
,,,c d
[,,e f
FromBody,,f n
],,n o
List,,p t
<,,t u
CreateKeyResultDTO	,,u á
>
,,á à!
createKeyResultDtos
,,â ú
)
,,ú ù
{-- 	
if.. 
(.. 
!.. 

ModelState.. 
... 
IsValid.. #
)..# $
{// 
return00 

BadRequest00 !
(00! "

ModelState00" ,
)00, -
;00- .
}11 
try33 
{44 
var55 

keyResults55 
=55  
await55! &
_managerService55' 6
.556 7!
CreateKeyResultsAsync557 L
(55L M
objectiveId55M X
,55X Y
createKeyResultDtos55Z m
)55m n
;55n o
return66 
Ok66 
(66 

keyResults66 $
)66$ %
;66% &
}77 
catch88 
(88 
ArgumentException88 $
ex88% '
)88' (
{99 
return:: 

BadRequest:: !
(::! "
new::" %
{::& '
message::( /
=::0 1
ex::2 4
.::4 5
Message::5 <
}::= >
)::> ?
;::? @
};; 
catch<< 
(<< 
	Exception<< 
ex<< 
)<<  
{== 
return>> 

StatusCode>> !
(>>! "
$num>>" %
,>>% &
new>>' *
{>>+ ,
message>>- 4
=>>5 6
$str>>7 U
,>>U V
details>>W ^
=>>_ `
ex>>a c
.>>c d
Message>>d k
}>>l m
)>>m n
;>>n o
}?? 
}@@ 	
[BB 	
HttpPutBB	 
(BB 
$strBB "
)BB" #
]BB# $
publicCC 
asyncCC 
TaskCC 
<CC 
ActionResultCC &
<CC& '
KeyResultDTOCC' 3
>CC3 4
>CC4 5
UpdateKeyResultCC6 E
(CCE F
intCCF I
idCCJ L
,CCL M
[CCN O
FromBodyCCO W
]CCW X
UpdateKeyResultDTOCCY k
updateKeyResultDtoCCl ~
)CC~ 
{DD 	
ifEE 
(EE 
!EE 

ModelStateEE 
.EE 
IsValidEE #
)EE# $
{FF 
returnGG 

BadRequestGG !
(GG! "

ModelStateGG" ,
)GG, -
;GG- .
}HH 
tryJJ 
{KK 
varLL 
	keyResultLL 
=LL 
awaitLL  %
_managerServiceLL& 5
.LL5 6 
UpdateKeyResultAsyncLL6 J
(LLJ K
idLLK M
,LLM N
updateKeyResultDtoLLO a
)LLa b
;LLb c
ifMM 
(MM 
	keyResultMM 
==MM  
nullMM! %
)MM% &
{NN 
returnOO 
NotFoundOO #
(OO# $
)OO$ %
;OO% &
}PP 
returnQQ 
OkQQ 
(QQ 
	keyResultQQ #
)QQ# $
;QQ$ %
}RR 
catchSS 
(SS 
ArgumentExceptionSS $
exSS% '
)SS' (
{TT 
returnUU 

BadRequestUU !
(UU! "
newUU" %
{UU& '
messageUU( /
=UU0 1
exUU2 4
.UU4 5
MessageUU5 <
}UU= >
)UU> ?
;UU? @
}VV 
catchWW 
(WW 
	ExceptionWW 
exWW 
)WW  
{XX 
returnYY 

StatusCodeYY !
(YY! "
$numYY" %
,YY% &
newYY' *
{YY+ ,
messageYY- 4
=YY5 6
$strYY7 T
,YYT U
detailsYYV ]
=YY^ _
exYY` b
.YYb c
MessageYYc j
}YYk l
)YYl m
;YYm n
}ZZ 
}[[ 	
[]] 	

HttpDelete]]	 
(]] 
$str]] %
)]]% &
]]]& '
public^^ 
async^^ 
Task^^ 
<^^ 
ActionResult^^ &
>^^& '
DeleteKeyResult^^( 7
(^^7 8
int^^8 ;
id^^< >
)^^> ?
{__ 	
try`` 
{aa 
varbb 
resultbb 
=bb 
awaitbb "
_managerServicebb# 2
.bb2 3 
DeleteKeyResultAsyncbb3 G
(bbG H
idbbH J
)bbJ K
;bbK L
ifcc 
(cc 
!cc 
resultcc 
)cc 
{dd 
returnee 
NotFoundee #
(ee# $
)ee$ %
;ee% &
}ff 
returngg 
	NoContentgg  
(gg  !
)gg! "
;gg" #
}hh 
catchii 
(ii 
	Exceptionii 
exii 
)ii  
{jj 
returnkk 

StatusCodekk !
(kk! "
$numkk" %
,kk% &
newkk' *
{kk+ ,
messagekk- 4
=kk5 6
$strkk7 T
,kkT U
detailskkV ]
=kk^ _
exkk` b
.kkb c
Messagekkc j
}kkk l
)kkl m
;kkm n
}ll 
}mm 	
[oo 	
HttpGetoo	 
(oo 
$stroo $
)oo$ %
]oo% &
publicpp 
asyncpp 
Taskpp 
<pp 
ActionResultpp &
<pp& '
IEnumerablepp' 2
<pp2 3
ProgressUpdateDTOpp3 D
>ppD E
>ppE F
>ppF G
GetPendingApprovalsppH [
(pp[ \
)pp\ ]
{qq 	
tryrr 
{ss 
vartt 
managerIdClaimtt "
=tt# $
Usertt% )
.tt) *
	FindFirsttt* 3
(tt3 4

ClaimTypestt4 >
.tt> ?
NameIdentifiertt? M
)ttM N
;ttN O
ifuu 
(uu 
managerIdClaimuu "
==uu# %
nulluu& *
||uu+ -
!uu. /
intuu/ 2
.uu2 3
TryParseuu3 ;
(uu; <
managerIdClaimuu< J
.uuJ K
ValueuuK P
,uuP Q
outuuR U
varuuV Y
	managerIduuZ c
)uuc d
)uud e
{vv 
returnww 
Unauthorizedww '
(ww' (
)ww( )
;ww) *
}xx 
varzz 
pendingUpdateszz "
=zz# $
awaitzz% *
_managerServicezz+ :
.zz: ;$
GetPendingApprovalsAsynczz; S
(zzS T
	managerIdzzT ]
)zz] ^
;zz^ _
return{{ 
Ok{{ 
({{ 
pendingUpdates{{ (
){{( )
;{{) *
}|| 
catch}} 
(}} 
	Exception}} 
ex}} 
)}}  
{~~ 
return 

StatusCode !
(! "
$num" %
,% &
new' *
{+ ,
message- 4
=5 6
$str7 Z
,Z [
details\ c
=d e
exf h
.h i
Messagei p
}q r
)r s
;s t
}
ÄÄ 
}
ÅÅ 	
[
ÉÉ 	
HttpPost
ÉÉ	 
(
ÉÉ 
$str
ÉÉ 1
)
ÉÉ1 2
]
ÉÉ2 3
public
ÑÑ 
async
ÑÑ 
Task
ÑÑ 
<
ÑÑ 
ActionResult
ÑÑ &
<
ÑÑ& '
ProgressUpdateDTO
ÑÑ' 8
>
ÑÑ8 9
>
ÑÑ9 :#
ApproveProgressUpdate
ÑÑ; P
(
ÑÑP Q
int
ÑÑQ T
id
ÑÑU W
,
ÑÑW X
[
ÑÑY Z
FromBody
ÑÑZ b
]
ÑÑb c&
ApproveProgressUpdateDTO
ÑÑd |

approveDtoÑÑ} á
)ÑÑá à
{
ÖÖ 	
try
ÜÜ 
{
áá 
var
àà 
managerIdClaim
àà "
=
àà# $
User
àà% )
.
àà) *
	FindFirst
àà* 3
(
àà3 4

ClaimTypes
àà4 >
.
àà> ?
NameIdentifier
àà? M
)
ààM N
;
ààN O
if
ââ 
(
ââ 
managerIdClaim
ââ "
==
ââ# %
null
ââ& *
||
ââ+ -
!
ââ. /
int
ââ/ 2
.
ââ2 3
TryParse
ââ3 ;
(
ââ; <
managerIdClaim
ââ< J
.
ââJ K
Value
ââK P
,
ââP Q
out
ââR U
var
ââV Y
	managerId
ââZ c
)
ââc d
)
ââd e
{
ää 
return
ãã 
Unauthorized
ãã '
(
ãã' (
)
ãã( )
;
ãã) *
}
åå 
var
éé 
result
éé 
=
éé 
await
éé "
_managerService
éé# 2
.
éé2 3(
ApproveProgressUpdateAsync
éé3 M
(
ééM N
id
ééN P
,
ééP Q
	managerId
ééR [
,
éé[ \

approveDto
éé] g
.
éég h
Comments
ééh p
)
éép q
;
ééq r
if
èè 
(
èè 
result
èè 
==
èè 
null
èè "
)
èè" #
{
êê 
return
ëë 
NotFound
ëë #
(
ëë# $
)
ëë$ %
;
ëë% &
}
íí 
return
ìì 
Ok
ìì 
(
ìì 
result
ìì  
)
ìì  !
;
ìì! "
}
îî 
catch
ïï 
(
ïï '
InvalidOperationException
ïï ,
ex
ïï- /
)
ïï/ 0
{
ññ 
return
óó 

BadRequest
óó !
(
óó! "
new
óó" %
{
óó& '
message
óó( /
=
óó0 1
ex
óó2 4
.
óó4 5
Message
óó5 <
}
óó= >
)
óó> ?
;
óó? @
}
òò 
catch
ôô 
(
ôô 
	Exception
ôô 
ex
ôô 
)
ôô  
{
öö 
return
õõ 

StatusCode
õõ !
(
õõ! "
$num
õõ" %
,
õõ% &
new
õõ' *
{
õõ+ ,
message
õõ- 4
=
õõ5 6
$str
õõ7 Z
,
õõZ [
details
õõ\ c
=
õõd e
ex
õõf h
.
õõh i
Message
õõi p
}
õõq r
)
õõr s
;
õõs t
}
úú 
}
ùù 	
[
üü 	
HttpPost
üü	 
(
üü 
$str
üü 0
)
üü0 1
]
üü1 2
public
†† 
async
†† 
Task
†† 
<
†† 
ActionResult
†† &
<
††& '
ProgressUpdateDTO
††' 8
>
††8 9
>
††9 :"
RejectProgressUpdate
††; O
(
††O P
int
††P S
id
††T V
,
††V W
[
††X Y
FromBody
††Y a
]
††a b%
RejectProgressUpdateDTO
††c z
	rejectDto††{ Ñ
)††Ñ Ö
{
°° 	
try
¢¢ 
{
££ 
var
§§ 
managerIdClaim
§§ "
=
§§# $
User
§§% )
.
§§) *
	FindFirst
§§* 3
(
§§3 4

ClaimTypes
§§4 >
.
§§> ?
NameIdentifier
§§? M
)
§§M N
;
§§N O
if
•• 
(
•• 
managerIdClaim
•• "
==
••# %
null
••& *
||
••+ -
!
••. /
int
••/ 2
.
••2 3
TryParse
••3 ;
(
••; <
managerIdClaim
••< J
.
••J K
Value
••K P
,
••P Q
out
••R U
var
••V Y
	managerId
••Z c
)
••c d
)
••d e
{
¶¶ 
return
ßß 
Unauthorized
ßß '
(
ßß' (
)
ßß( )
;
ßß) *
}
®® 
var
™™ 
result
™™ 
=
™™ 
await
™™ "
_managerService
™™# 2
.
™™2 3'
RejectProgressUpdateAsync
™™3 L
(
™™L M
id
™™M O
,
™™O P
	managerId
™™Q Z
,
™™Z [
	rejectDto
™™\ e
.
™™e f
Comments
™™f n
)
™™n o
;
™™o p
if
´´ 
(
´´ 
result
´´ 
==
´´ 
null
´´ "
)
´´" #
{
¨¨ 
return
≠≠ 
NotFound
≠≠ #
(
≠≠# $
)
≠≠$ %
;
≠≠% &
}
ÆÆ 
return
ØØ 
Ok
ØØ 
(
ØØ 
result
ØØ  
)
ØØ  !
;
ØØ! "
}
∞∞ 
catch
±± 
(
±± 
	Exception
±± 
ex
±± 
)
±±  
{
≤≤ 
return
≥≥ 

StatusCode
≥≥ !
(
≥≥! "
$num
≥≥" %
,
≥≥% &
new
≥≥' *
{
≥≥+ ,
message
≥≥- 4
=
≥≥5 6
$str
≥≥7 Y
,
≥≥Y Z
details
≥≥[ b
=
≥≥c d
ex
≥≥e g
.
≥≥g h
Message
≥≥h o
}
≥≥p q
)
≥≥q r
;
≥≥r s
}
¥¥ 
}
µµ 	
[
∑∑ 	
HttpPost
∑∑	 
(
∑∑ 
$str
∑∑ 5
)
∑∑5 6
]
∑∑6 7
public
∏∏ 
async
∏∏ 
Task
∏∏ 
<
∏∏ 
ActionResult
∏∏ &
>
∏∏& '

AddComment
∏∏( 2
(
∏∏2 3
int
∏∏3 6
keyResultId
∏∏7 B
,
∏∏B C
[
∏∏D E
FromBody
∏∏E M
]
∏∏M N
AddCommentDTO
∏∏O \

commentDto
∏∏] g
)
∏∏g h
{
ππ 	
if
∫∫ 
(
∫∫ 
!
∫∫ 

ModelState
∫∫ 
.
∫∫ 
IsValid
∫∫ #
)
∫∫# $
{
ªª 
return
ºº 

BadRequest
ºº !
(
ºº! "

ModelState
ºº" ,
)
ºº, -
;
ºº- .
}
ΩΩ 
try
øø 
{
¿¿ 
var
¡¡ 
managerIdClaim
¡¡ "
=
¡¡# $
User
¡¡% )
.
¡¡) *
	FindFirst
¡¡* 3
(
¡¡3 4

ClaimTypes
¡¡4 >
.
¡¡> ?
NameIdentifier
¡¡? M
)
¡¡M N
;
¡¡N O
if
¬¬ 
(
¬¬ 
managerIdClaim
¬¬ "
==
¬¬# %
null
¬¬& *
||
¬¬+ -
!
¬¬. /
int
¬¬/ 2
.
¬¬2 3
TryParse
¬¬3 ;
(
¬¬; <
managerIdClaim
¬¬< J
.
¬¬J K
Value
¬¬K P
,
¬¬P Q
out
¬¬R U
var
¬¬V Y
	managerId
¬¬Z c
)
¬¬c d
)
¬¬d e
{
√√ 
return
ƒƒ 
Unauthorized
ƒƒ '
(
ƒƒ' (
)
ƒƒ( )
;
ƒƒ) *
}
≈≈ 
if
«« 
(
«« 
string
«« 
.
««  
IsNullOrWhiteSpace
«« -
(
««- .

commentDto
««. 8
.
««8 9
CommentText
««9 D
)
««D E
)
««E F
{
»» 
return
…… 

BadRequest
…… %
(
……% &
$str
……& @
)
……@ A
;
……A B
}
   
var
ÃÃ 
result
ÃÃ 
=
ÃÃ 
await
ÃÃ "
_managerService
ÃÃ# 2
.
ÃÃ2 3
AddCommentAsync
ÃÃ3 B
(
ÃÃB C
keyResultId
ÃÃC N
,
ÃÃN O
	managerId
ÃÃP Y
,
ÃÃY Z

commentDto
ÃÃ[ e
.
ÃÃe f
CommentText
ÃÃf q
)
ÃÃq r
;
ÃÃr s
if
ÕÕ 
(
ÕÕ 
!
ÕÕ 
result
ÕÕ 
)
ÕÕ 
{
ŒŒ 
return
œœ 
NotFound
œœ #
(
œœ# $
)
œœ$ %
;
œœ% &
}
–– 
return
—— 
Ok
—— 
(
—— 
new
—— 
{
—— 
message
——  '
=
——( )
$str
——* F
}
——G H
)
——H I
;
——I J
}
““ 
catch
”” 
(
”” 
	Exception
”” 
ex
”” 
)
””  
{
‘‘ 
return
’’ 

StatusCode
’’ !
(
’’! "
$num
’’" %
,
’’% &
new
’’' *
{
’’+ ,
message
’’- 4
=
’’5 6
$str
’’7 N
,
’’N O
details
’’P W
=
’’X Y
ex
’’Z \
.
’’\ ]
Message
’’] d
}
’’e f
)
’’f g
;
’’g h
}
÷÷ 
}
◊◊ 	
[
ŸŸ 	
HttpGet
ŸŸ	 
(
ŸŸ 
$str
ŸŸ "
)
ŸŸ" #
]
ŸŸ# $
public
⁄⁄ 
async
⁄⁄ 
Task
⁄⁄ 
<
⁄⁄ 
ActionResult
⁄⁄ &
<
⁄⁄& '
IEnumerable
⁄⁄' 2
<
⁄⁄2 3
KeyResultDTO
⁄⁄3 ?
>
⁄⁄? @
>
⁄⁄@ A
>
⁄⁄A B
GetTeamKeyResults
⁄⁄C T
(
⁄⁄T U
)
⁄⁄U V
{
€€ 	
try
‹‹ 
{
›› 
var
ﬁﬁ 
managerIdClaim
ﬁﬁ "
=
ﬁﬁ# $
User
ﬁﬁ% )
.
ﬁﬁ) *
	FindFirst
ﬁﬁ* 3
(
ﬁﬁ3 4

ClaimTypes
ﬁﬁ4 >
.
ﬁﬁ> ?
NameIdentifier
ﬁﬁ? M
)
ﬁﬁM N
;
ﬁﬁN O
if
ﬂﬂ 
(
ﬂﬂ 
managerIdClaim
ﬂﬂ "
==
ﬂﬂ# %
null
ﬂﬂ& *
||
ﬂﬂ+ -
!
ﬂﬂ. /
int
ﬂﬂ/ 2
.
ﬂﬂ2 3
TryParse
ﬂﬂ3 ;
(
ﬂﬂ; <
managerIdClaim
ﬂﬂ< J
.
ﬂﬂJ K
Value
ﬂﬂK P
,
ﬂﬂP Q
out
ﬂﬂR U
var
ﬂﬂV Y
	managerId
ﬂﬂZ c
)
ﬂﬂc d
)
ﬂﬂd e
{
‡‡ 
return
·· 
Unauthorized
·· '
(
··' (
)
··( )
;
··) *
}
‚‚ 
var
‰‰ 

keyResults
‰‰ 
=
‰‰  
await
‰‰! &
_managerService
‰‰' 6
.
‰‰6 7$
GetTeamKeyResultsAsync
‰‰7 M
(
‰‰M N
	managerId
‰‰N W
)
‰‰W X
;
‰‰X Y
return
ÂÂ 
Ok
ÂÂ 
(
ÂÂ 

keyResults
ÂÂ $
)
ÂÂ$ %
;
ÂÂ% &
}
ÊÊ 
catch
ÁÁ 
(
ÁÁ 
	Exception
ÁÁ 
ex
ÁÁ 
)
ÁÁ  
{
ËË 
return
ÈÈ 

StatusCode
ÈÈ !
(
ÈÈ! "
$num
ÈÈ" %
,
ÈÈ% &
new
ÈÈ' *
{
ÈÈ+ ,
message
ÈÈ- 4
=
ÈÈ5 6
$str
ÈÈ7 Y
,
ÈÈY Z
details
ÈÈ[ b
=
ÈÈc d
ex
ÈÈe g
.
ÈÈg h
Message
ÈÈh o
}
ÈÈp q
)
ÈÈq r
;
ÈÈr s
}
ÍÍ 
}
ÎÎ 	
[
ÌÌ 	
HttpGet
ÌÌ	 
(
ÌÌ 
$str
ÌÌ 
)
ÌÌ  
]
ÌÌ  !
public
ÓÓ 
async
ÓÓ 
Task
ÓÓ 
<
ÓÓ 
ActionResult
ÓÓ &
<
ÓÓ& '
IEnumerable
ÓÓ' 2
<
ÓÓ2 3
UserDTO
ÓÓ3 :
>
ÓÓ: ;
>
ÓÓ; <
>
ÓÓ< =
	GetMyTeam
ÓÓ> G
(
ÓÓG H
)
ÓÓH I
{
ÔÔ 	
try
 
{
ÒÒ 
var
ÚÚ 
managerIdClaim
ÚÚ "
=
ÚÚ# $
User
ÚÚ% )
.
ÚÚ) *
	FindFirst
ÚÚ* 3
(
ÚÚ3 4

ClaimTypes
ÚÚ4 >
.
ÚÚ> ?
NameIdentifier
ÚÚ? M
)
ÚÚM N
;
ÚÚN O
if
ÛÛ 
(
ÛÛ 
managerIdClaim
ÛÛ "
==
ÛÛ# %
null
ÛÛ& *
||
ÛÛ+ -
!
ÛÛ. /
int
ÛÛ/ 2
.
ÛÛ2 3
TryParse
ÛÛ3 ;
(
ÛÛ; <
managerIdClaim
ÛÛ< J
.
ÛÛJ K
Value
ÛÛK P
,
ÛÛP Q
out
ÛÛR U
var
ÛÛV Y
	managerId
ÛÛZ c
)
ÛÛc d
)
ÛÛd e
{
ÙÙ 
return
ıı 
Unauthorized
ıı '
(
ıı' (
)
ıı( )
;
ıı) *
}
ˆˆ 
var
¯¯ 
teamMembers
¯¯ 
=
¯¯  !
await
¯¯" '
_managerService
¯¯( 7
.
¯¯7 8
GetMyTeamAsync
¯¯8 F
(
¯¯F G
	managerId
¯¯G P
)
¯¯P Q
;
¯¯Q R
return
˘˘ 
Ok
˘˘ 
(
˘˘ 
teamMembers
˘˘ %
)
˘˘% &
;
˘˘& '
}
˙˙ 
catch
˚˚ 
(
˚˚ 
	Exception
˚˚ 
ex
˚˚ 
)
˚˚  
{
¸¸ 
return
˝˝ 

StatusCode
˝˝ !
(
˝˝! "
$num
˝˝" %
,
˝˝% &
new
˝˝' *
{
˝˝+ ,
message
˝˝- 4
=
˝˝5 6
$str
˝˝7 U
,
˝˝U V
details
˝˝W ^
=
˝˝_ `
ex
˝˝a c
.
˝˝c d
Message
˝˝d k
}
˝˝l m
)
˝˝m n
;
˝˝n o
}
˛˛ 
}
ˇˇ 	
[
ÅÅ 	
HttpGet
ÅÅ	 
(
ÅÅ 
$str
ÅÅ &
)
ÅÅ& '
]
ÅÅ' (
public
ÇÇ 
async
ÇÇ 
Task
ÇÇ 
<
ÇÇ 
ActionResult
ÇÇ &
<
ÇÇ& '
IEnumerable
ÇÇ' 2
<
ÇÇ2 3
UserDTO
ÇÇ3 :
>
ÇÇ: ;
>
ÇÇ; <
>
ÇÇ< =#
GetAvailableEmployees
ÇÇ> S
(
ÇÇS T
)
ÇÇT U
{
ÉÉ 	
try
ÑÑ 
{
ÖÖ 
var
ÜÜ  
availableEmployees
ÜÜ &
=
ÜÜ' (
await
ÜÜ) .
_managerService
ÜÜ/ >
.
ÜÜ> ?(
GetAvailableEmployeesAsync
ÜÜ? Y
(
ÜÜY Z
)
ÜÜZ [
;
ÜÜ[ \
return
áá 
Ok
áá 
(
áá  
availableEmployees
áá ,
)
áá, -
;
áá- .
}
àà 
catch
ââ 
(
ââ 
	Exception
ââ 
ex
ââ 
)
ââ  
{
ää 
return
ãã 

StatusCode
ãã !
(
ãã! "
$num
ãã" %
,
ãã% &
new
ãã' *
{
ãã+ ,
message
ãã- 4
=
ãã5 6
$str
ãã7 \
,
ãã\ ]
details
ãã^ e
=
ããf g
ex
ããh j
.
ããj k
Message
ããk r
}
ããs t
)
ããt u
;
ããu v
}
åå 
}
çç 	
[
èè 	
HttpPost
èè	 
(
èè 
$str
èè )
)
èè) *
]
èè* +
public
êê 
async
êê 
Task
êê 
<
êê 
ActionResult
êê &
>
êê& '
AddEmployeeToTeam
êê( 9
(
êê9 :
int
êê: =

employeeId
êê> H
)
êêH I
{
ëë 	
if
íí 
(
íí 

employeeId
íí 
<=
íí 
$num
íí 
)
íí  
return
ìì 

BadRequest
ìì !
(
ìì! "
new
ìì" %
{
ìì& '
message
ìì( /
=
ìì0 1
$str
ìì2 R
}
ììS T
)
ììT U
;
ììU V
try
ïï 
{
ññ 
var
óó 
managerIdClaim
óó "
=
óó# $
User
óó% )
.
óó) *
	FindFirst
óó* 3
(
óó3 4

ClaimTypes
óó4 >
.
óó> ?
NameIdentifier
óó? M
)
óóM N
;
óóN O
if
òò 
(
òò 
managerIdClaim
òò "
==
òò# %
null
òò& *
||
òò+ -
!
òò. /
int
òò/ 2
.
òò2 3
TryParse
òò3 ;
(
òò; <
managerIdClaim
òò< J
.
òòJ K
Value
òòK P
,
òòP Q
out
òòR U
var
òòV Y
	managerId
òòZ c
)
òòc d
)
òòd e
{
ôô 
return
öö 
Unauthorized
öö '
(
öö' (
)
öö( )
;
öö) *
}
õõ 
await
ùù 
_managerService
ùù %
.
ùù% &$
AddEmployeeToTeamAsync
ùù& <
(
ùù< =
	managerId
ùù= F
,
ùùF G

employeeId
ùùH R
)
ùùR S
;
ùùS T
return
ûû 
Ok
ûû 
(
ûû 
new
ûû 
{
ûû 
message
ûû  '
=
ûû( )
$str
ûû* O
}
ûûP Q
)
ûûQ R
;
ûûR S
}
üü 
catch
†† 
(
†† 
ArgumentException
†† $
ex
††% '
)
††' (
{
°° 
return
¢¢ 

BadRequest
¢¢ !
(
¢¢! "
new
¢¢" %
{
¢¢& '
message
¢¢( /
=
¢¢0 1
ex
¢¢2 4
.
¢¢4 5
Message
¢¢5 <
}
¢¢= >
)
¢¢> ?
;
¢¢? @
}
££ 
catch
§§ 
(
§§ 
	Exception
§§ 
ex
§§ 
)
§§  
{
•• 
return
¶¶ 

StatusCode
¶¶ !
(
¶¶! "
$num
¶¶" %
,
¶¶% &
new
¶¶' *
{
¶¶+ ,
message
¶¶- 4
=
¶¶5 6
$str
¶¶7 W
,
¶¶W X
details
¶¶Y `
=
¶¶a b
ex
¶¶c e
.
¶¶e f
Message
¶¶f m
}
¶¶n o
)
¶¶o p
;
¶¶p q
}
ßß 
}
®® 	
[
™™ 	

HttpDelete
™™	 
(
™™ 
$str
™™ .
)
™™. /
]
™™/ 0
public
´´ 
async
´´ 
Task
´´ 
<
´´ 
ActionResult
´´ &
>
´´& '$
RemoveEmployeeFromTeam
´´( >
(
´´> ?
int
´´? B

employeeId
´´C M
)
´´M N
{
¨¨ 	
if
≠≠ 
(
≠≠ 

employeeId
≠≠ 
<=
≠≠ 
$num
≠≠ 
)
≠≠  
return
ÆÆ 

BadRequest
ÆÆ !
(
ÆÆ! "
new
ÆÆ" %
{
ÆÆ& '
message
ÆÆ( /
=
ÆÆ0 1
$str
ÆÆ2 R
}
ÆÆS T
)
ÆÆT U
;
ÆÆU V
try
∞∞ 
{
±± 
var
≤≤ 
managerIdClaim
≤≤ "
=
≤≤# $
User
≤≤% )
.
≤≤) *
	FindFirst
≤≤* 3
(
≤≤3 4

ClaimTypes
≤≤4 >
.
≤≤> ?
NameIdentifier
≤≤? M
)
≤≤M N
;
≤≤N O
if
≥≥ 
(
≥≥ 
managerIdClaim
≥≥ "
==
≥≥# %
null
≥≥& *
||
≥≥+ -
!
≥≥. /
int
≥≥/ 2
.
≥≥2 3
TryParse
≥≥3 ;
(
≥≥; <
managerIdClaim
≥≥< J
.
≥≥J K
Value
≥≥K P
,
≥≥P Q
out
≥≥R U
var
≥≥V Y
	managerId
≥≥Z c
)
≥≥c d
)
≥≥d e
{
¥¥ 
return
µµ 
Unauthorized
µµ '
(
µµ' (
)
µµ( )
;
µµ) *
}
∂∂ 
var
∏∏ 
result
∏∏ 
=
∏∏ 
await
∏∏ "
_managerService
∏∏# 2
.
∏∏2 3)
RemoveEmployeeFromTeamAsync
∏∏3 N
(
∏∏N O
	managerId
∏∏O X
,
∏∏X Y

employeeId
∏∏Z d
)
∏∏d e
;
∏∏e f
if
ππ 
(
ππ 
!
ππ 
result
ππ 
)
ππ 
{
∫∫ 
return
ªª 
NotFound
ªª #
(
ªª# $
new
ªª$ '
{
ªª( )
message
ªª* 1
=
ªª2 3
$str
ªª4 P
}
ªªQ R
)
ªªR S
;
ªªS T
}
ºº 
return
ΩΩ 
Ok
ΩΩ 
(
ΩΩ 
new
ΩΩ 
{
ΩΩ 
message
ΩΩ  '
=
ΩΩ( )
$str
ΩΩ* S
}
ΩΩT U
)
ΩΩU V
;
ΩΩV W
}
ææ 
catch
øø 
(
øø 
	Exception
øø 
ex
øø 
)
øø  
{
¿¿ 
return
¡¡ 

StatusCode
¡¡ !
(
¡¡! "
$num
¡¡" %
,
¡¡% &
new
¡¡' *
{
¡¡+ ,
message
¡¡- 4
=
¡¡5 6
$str
¡¡7 \
,
¡¡\ ]
details
¡¡^ e
=
¡¡f g
ex
¡¡h j
.
¡¡j k
Message
¡¡k r
}
¡¡s t
)
¡¡t u
;
¡¡u v
}
¬¬ 
}
√√ 	
[
   	
HttpGet
  	 
(
   
$str
   $
)
  $ %
]
  % &
public
ÀÀ 
async
ÀÀ 
Task
ÀÀ 
<
ÀÀ 
ActionResult
ÀÀ &
<
ÀÀ& '
IEnumerable
ÀÀ' 2
<
ÀÀ2 3
ObjectiveDTO
ÀÀ3 ?
>
ÀÀ? @
>
ÀÀ@ A
>
ÀÀA B!
GetActiveObjectives
ÀÀC V
(
ÀÀV W
)
ÀÀW X
{
ÃÃ 	
try
ÕÕ 
{
ŒŒ 
var
œœ 
managerIdClaim
œœ "
=
œœ# $
User
œœ% )
.
œœ) *
	FindFirst
œœ* 3
(
œœ3 4

ClaimTypes
œœ4 >
.
œœ> ?
NameIdentifier
œœ? M
)
œœM N
;
œœN O
if
–– 
(
–– 
managerIdClaim
–– "
==
––# %
null
––& *
||
––+ -
!
––. /
int
––/ 2
.
––2 3
TryParse
––3 ;
(
––; <
managerIdClaim
––< J
.
––J K
Value
––K P
,
––P Q
out
––R U
var
––V Y
	managerId
––Z c
)
––c d
)
––d e
{
—— 
return
““ 
Unauthorized
““ '
(
““' (
)
““( )
;
““) *
}
”” 
var
’’ 
activeObjectives
’’ $
=
’’% &
await
’’' ,
_managerService
’’- <
.
’’< =&
GetActiveObjectivesAsync
’’= U
(
’’U V
	managerId
’’V _
)
’’_ `
;
’’` a
return
÷÷ 
Ok
÷÷ 
(
÷÷ 
activeObjectives
÷÷ *
)
÷÷* +
;
÷÷+ ,
}
◊◊ 
catch
ÿÿ 
(
ÿÿ 
	Exception
ÿÿ 
ex
ÿÿ 
)
ÿÿ  
{
ŸŸ 
return
⁄⁄ 

StatusCode
⁄⁄ !
(
⁄⁄! "
$num
⁄⁄" %
,
⁄⁄% &
new
⁄⁄' *
{
⁄⁄+ ,
message
⁄⁄- 4
=
⁄⁄5 6
$str
⁄⁄7 Z
,
⁄⁄Z [
details
⁄⁄\ c
=
⁄⁄d e
ex
⁄⁄f h
.
⁄⁄h i
Message
⁄⁄i p
}
⁄⁄q r
)
⁄⁄r s
;
⁄⁄s t
}
€€ 
}
‹‹ 	
[
·· 	
HttpPost
··	 
(
·· 
$str
·· >
)
··> ?
]
··? @
public
‚‚ 
async
‚‚ 
Task
‚‚ 
<
‚‚ 
ActionResult
‚‚ &
>
‚‚& ''
SubmitObjectiveCompletion
‚‚( A
(
‚‚A B
int
‚‚B E
objectiveId
‚‚F Q
,
‚‚Q R
[
‚‚S T
FromBody
‚‚T \
]
‚‚\ ]*
SubmitObjectiveCompletionDTO
‚‚^ z
completionDto‚‚{ à
)‚‚à â
{
„„ 	
if
‰‰ 
(
‰‰ 
objectiveId
‰‰ 
<=
‰‰ 
$num
‰‰  
)
‰‰  !
return
ÂÂ 

BadRequest
ÂÂ !
(
ÂÂ! "
new
ÂÂ" %
{
ÂÂ& '
message
ÂÂ( /
=
ÂÂ0 1
$str
ÂÂ2 S
}
ÂÂT U
)
ÂÂU V
;
ÂÂV W
if
ÁÁ 
(
ÁÁ 
!
ÁÁ 

ModelState
ÁÁ 
.
ÁÁ 
IsValid
ÁÁ #
)
ÁÁ# $
return
ËË 

BadRequest
ËË !
(
ËË! "

ModelState
ËË" ,
)
ËË, -
;
ËË- .
try
ÍÍ 
{
ÎÎ 
var
ÏÏ 
managerIdClaim
ÏÏ "
=
ÏÏ# $
User
ÏÏ% )
.
ÏÏ) *
	FindFirst
ÏÏ* 3
(
ÏÏ3 4

ClaimTypes
ÏÏ4 >
.
ÏÏ> ?
NameIdentifier
ÏÏ? M
)
ÏÏM N
;
ÏÏN O
if
ÌÌ 
(
ÌÌ 
managerIdClaim
ÌÌ "
==
ÌÌ# %
null
ÌÌ& *
||
ÌÌ+ -
!
ÌÌ. /
int
ÌÌ/ 2
.
ÌÌ2 3
TryParse
ÌÌ3 ;
(
ÌÌ; <
managerIdClaim
ÌÌ< J
.
ÌÌJ K
Value
ÌÌK P
,
ÌÌP Q
out
ÌÌR U
var
ÌÌV Y
	managerId
ÌÌZ c
)
ÌÌc d
)
ÌÌd e
{
ÓÓ 
return
ÔÔ 
Unauthorized
ÔÔ '
(
ÔÔ' (
)
ÔÔ( )
;
ÔÔ) *
}
 
var
ÚÚ 
result
ÚÚ 
=
ÚÚ 
await
ÚÚ "
_managerService
ÚÚ# 2
.
ÚÚ2 3,
SubmitObjectiveCompletionAsync
ÚÚ3 Q
(
ÚÚQ R
objectiveId
ÛÛ 
,
ÛÛ  
	managerId
ÛÛ! *
,
ÛÛ* +
completionDto
ÛÛ, 9
.
ÛÛ9 :
CompletionNotes
ÛÛ: I
)
ÛÛI J
;
ÛÛJ K
if
ıı 
(
ıı 
result
ıı 
)
ıı 
{
ˆˆ 
return
˜˜ 
Ok
˜˜ 
(
˜˜ 
new
˜˜ !
{
˜˜" #
message
¯¯ 
=
¯¯  !
$str
¯¯" b
,
¯¯b c
objectiveId
˘˘ #
=
˘˘$ %
objectiveId
˘˘& 1
}
˙˙ 
)
˙˙ 
;
˙˙ 
}
˚˚ 
return
˝˝ 

BadRequest
˝˝ !
(
˝˝! "
new
˝˝" %
{
˝˝& '
message
˝˝( /
=
˝˝0 1
$str
˝˝2 Y
}
˝˝Z [
)
˝˝[ \
;
˝˝\ ]
}
˛˛ 
catch
ˇˇ 
(
ˇˇ 
ArgumentException
ˇˇ $
ex
ˇˇ% '
)
ˇˇ' (
{
ÄÄ 
return
ÅÅ 

BadRequest
ÅÅ !
(
ÅÅ! "
new
ÅÅ" %
{
ÅÅ& '
message
ÅÅ( /
=
ÅÅ0 1
ex
ÅÅ2 4
.
ÅÅ4 5
Message
ÅÅ5 <
}
ÅÅ= >
)
ÅÅ> ?
;
ÅÅ? @
}
ÇÇ 
catch
ÉÉ 
(
ÉÉ )
UnauthorizedAccessException
ÉÉ .
ex
ÉÉ/ 1
)
ÉÉ1 2
{
ÑÑ 
return
ÖÖ 
Forbid
ÖÖ 
(
ÖÖ 
ex
ÖÖ  
.
ÖÖ  !
Message
ÖÖ! (
)
ÖÖ( )
;
ÖÖ) *
}
ÜÜ 
catch
áá 
(
áá '
InvalidOperationException
áá ,
ex
áá- /
)
áá/ 0
{
àà 
return
ââ 

BadRequest
ââ !
(
ââ! "
new
ââ" %
{
ââ& '
message
ââ( /
=
ââ0 1
ex
ââ2 4
.
ââ4 5
Message
ââ5 <
}
ââ= >
)
ââ> ?
;
ââ? @
}
ää 
catch
ãã 
(
ãã 
	Exception
ãã 
ex
ãã 
)
ãã  
{
åå 
return
çç 

StatusCode
çç !
(
çç! "
$num
çç" %
,
çç% &
new
çç' *
{
çç+ ,
message
çç- 4
=
çç5 6
$str
çç7 ^
,
çç^ _
details
çç` g
=
ççh i
ex
ççj l
.
ççl m
Message
ççm t
}
ççu v
)
ççv w
;
ççw x
}
éé 
}
èè 	
[
îî 	
HttpGet
îî	 
(
îî 
$str
îî %
)
îî% &
]
îî& '
public
ïï 
async
ïï 
Task
ïï 
<
ïï 
ActionResult
ïï &
<
ïï& '
IEnumerable
ïï' 2
<
ïï2 3
ObjectiveDTO
ïï3 ?
>
ïï? @
>
ïï@ A
>
ïïA B!
GetObjectiveHistory
ïïC V
(
ïïV W
)
ïïW X
{
ññ 	
try
óó 
{
òò 
var
ôô 
managerIdClaim
ôô "
=
ôô# $
User
ôô% )
.
ôô) *
	FindFirst
ôô* 3
(
ôô3 4

ClaimTypes
ôô4 >
.
ôô> ?
NameIdentifier
ôô? M
)
ôôM N
;
ôôN O
if
öö 
(
öö 
managerIdClaim
öö "
==
öö# %
null
öö& *
||
öö+ -
!
öö. /
int
öö/ 2
.
öö2 3
TryParse
öö3 ;
(
öö; <
managerIdClaim
öö< J
.
ööJ K
Value
ööK P
,
ööP Q
out
ööR U
var
ööV Y
	managerId
ööZ c
)
ööc d
)
ööd e
{
õõ 
return
úú 
Unauthorized
úú '
(
úú' (
)
úú( )
;
úú) *
}
ùù 
var
üü !
completedObjectives
üü '
=
üü( )
await
üü* /
_managerService
üü0 ?
.
üü? @&
GetObjectiveHistoryAsync
üü@ X
(
üüX Y
	managerId
üüY b
)
üüb c
;
üüc d
return
†† 
Ok
†† 
(
†† !
completedObjectives
†† -
)
††- .
;
††. /
}
°° 
catch
¢¢ 
(
¢¢ 
	Exception
¢¢ 
ex
¢¢ 
)
¢¢  
{
££ 
return
§§ 

StatusCode
§§ !
(
§§! "
$num
§§" %
,
§§% &
new
§§' *
{
§§+ ,
message
§§- 4
=
§§5 6
$str
§§7 Z
,
§§Z [
details
§§\ c
=
§§d e
ex
§§f h
.
§§h i
Message
§§i p
}
§§q r
)
§§r s
;
§§s t
}
•• 
}
¶¶ 	
[
´´ 	
HttpGet
´´	 
(
´´ 
$str
´´ .
)
´´. /
]
´´/ 0
public
¨¨ 
async
¨¨ 
Task
¨¨ 
<
¨¨ 
ActionResult
¨¨ &
<
¨¨& '
IEnumerable
¨¨' 2
<
¨¨2 3
ObjectiveDTO
¨¨3 ?
>
¨¨? @
>
¨¨@ A
>
¨¨A B*
GetObjectivesPendingApproval
¨¨C _
(
¨¨_ `
)
¨¨` a
{
≠≠ 	
try
ÆÆ 
{
ØØ 
var
∞∞ 
managerIdClaim
∞∞ "
=
∞∞# $
User
∞∞% )
.
∞∞) *
	FindFirst
∞∞* 3
(
∞∞3 4

ClaimTypes
∞∞4 >
.
∞∞> ?
NameIdentifier
∞∞? M
)
∞∞M N
;
∞∞N O
if
±± 
(
±± 
managerIdClaim
±± "
==
±±# %
null
±±& *
||
±±+ -
!
±±. /
int
±±/ 2
.
±±2 3
TryParse
±±3 ;
(
±±; <
managerIdClaim
±±< J
.
±±J K
Value
±±K P
,
±±P Q
out
±±R U
var
±±V Y
	managerId
±±Z c
)
±±c d
)
±±d e
{
≤≤ 
return
≥≥ 
Unauthorized
≥≥ '
(
≥≥' (
)
≥≥( )
;
≥≥) *
}
¥¥ 
var
∂∂ 
activeObjectives
∂∂ $
=
∂∂% &
await
∂∂' ,
_managerService
∂∂- <
.
∂∂< =&
GetActiveObjectivesAsync
∂∂= U
(
∂∂U V
	managerId
∂∂V _
)
∂∂_ `
;
∂∂` a
var
∑∑ 
pendingApproval
∑∑ #
=
∑∑$ %
activeObjectives
∑∑& 6
.
∑∑6 7
Where
∑∑7 <
(
∑∑< =
o
∑∑= >
=>
∑∑? A
o
∑∑B C
.
∑∑C D 
IsManagerCompleted
∑∑D V
&&
∑∑W Y
!
∑∑Z [
o
∑∑[ \
.
∑∑\ ]
IsAdminApproved
∑∑] l
)
∑∑l m
;
∑∑m n
return
ππ 
Ok
ππ 
(
ππ 
pendingApproval
ππ )
)
ππ) *
;
ππ* +
}
∫∫ 
catch
ªª 
(
ªª 
	Exception
ªª 
ex
ªª 
)
ªª  
{
ºº 
return
ΩΩ 

StatusCode
ΩΩ !
(
ΩΩ! "
$num
ΩΩ" %
,
ΩΩ% &
new
ΩΩ' *
{
ΩΩ+ ,
message
ΩΩ- 4
=
ΩΩ5 6
$str
ΩΩ7 d
,
ΩΩd e
details
ΩΩf m
=
ΩΩn o
ex
ΩΩp r
.
ΩΩr s
Message
ΩΩs z
}
ΩΩ{ |
)
ΩΩ| }
;
ΩΩ} ~
}
ææ 
}
øø 	
}
¿¿ 
public
√√ 

class
√√ 
AddCommentDTO
√√ 
{
ƒƒ 
public
≈≈ 
string
≈≈ 
CommentText
≈≈ !
{
≈≈" #
get
≈≈$ '
;
≈≈' (
set
≈≈) ,
;
≈≈, -
}
≈≈. /
=
≈≈0 1
string
≈≈2 8
.
≈≈8 9
Empty
≈≈9 >
;
≈≈> ?
}
∆∆ 
public
   

class
   %
RejectProgressUpdateDTO
   (
{
ÀÀ 
[
ÃÃ 	
Required
ÃÃ	 
(
ÃÃ 
ErrorMessage
ÃÃ 
=
ÃÃ  
$str
ÃÃ! F
)
ÃÃF G
]
ÃÃG H
public
ÕÕ 
string
ÕÕ 
Comments
ÕÕ 
{
ÕÕ  
get
ÕÕ! $
;
ÕÕ$ %
set
ÕÕ& )
;
ÕÕ) *
}
ÕÕ+ ,
=
ÕÕ- .
string
ÕÕ/ 5
.
ÕÕ5 6
Empty
ÕÕ6 ;
;
ÕÕ; <
}
ŒŒ 
}œœ ÕW
\D:\Training\Micro Project\MicroProject\OKRManagementSystem\Controllers\EmployeeController.cs
	namespace 	
OKRManagementSystem
 
. 
Controllers )
{ 
[		 
ApiController		 
]		 
[

 
Route

 

(


 
$str

 
)

 
]

 
[ 
	Authorize 
( 
Roles 
= 
$str !
)! "
]" #
public 

class 
EmployeeController #
:$ %
ControllerBase& 4
{ 
private 
readonly 
IEmployeeService )
_employeeService* :
;: ;
public 
EmployeeController !
(! "
IEmployeeService" 2
employeeService3 B
)B C
{ 	
_employeeService 
= 
employeeService .
;. /
} 	
[ 	
HttpGet	 
( 
$str 
) 
] 
[ 	
	Authorize	 
( 
Roles 
= 
$str %
)% &
]& '
public 
async 
Task 
< 
ActionResult &
<& '
IEnumerable' 2
<2 3
KeyResultDTO3 ?
>? @
>@ A
>A B!
GetAssignedKeyResultsC X
(X Y
)Y Z
{ 	
try 
{ 
var 
employeeIdClaim #
=$ %
User& *
.* +
	FindFirst+ 4
(4 5

ClaimTypes5 ?
.? @
NameIdentifier@ N
)N O
;O P
if 
( 
employeeIdClaim #
==$ &
null' +
||, .
!/ 0
int0 3
.3 4
TryParse4 <
(< =
employeeIdClaim= L
.L M
ValueM R
,R S
outT W
varX [

employeeId\ f
)f g
)g h
{ 
return 
Unauthorized '
(' (
)( )
;) *
} 
var!! 

keyResults!! 
=!!  
await!!! &
_employeeService!!' 7
.!!7 8&
GetAssignedKeyResultsAsync!!8 R
(!!R S

employeeId!!S ]
)!!] ^
;!!^ _
return"" 
Ok"" 
("" 

keyResults"" $
)""$ %
;""% &
}## 
catch$$ 
($$ 
	Exception$$ 
ex$$ 
)$$  
{%% 
Console'' 
.'' 
	WriteLine'' !
(''! "
$"''" $
$str''$ D
{''D E
ex''E G
.''G H
Message''H O
}''O P
"''P Q
)''Q R
;''R S
Console(( 
.(( 
	WriteLine(( !
(((! "
$"((" $
$str(($ 1
{((1 2
ex((2 4
.((4 5

StackTrace((5 ?
}((? @
"((@ A
)((A B
;((B C
return)) 

StatusCode)) !
())! "
$num))" %
,))% &
new))' *
{))+ ,
message))- 4
=))5 6
$str))7 N
,))N O
details))P W
=))X Y
ex))Z \
.))\ ]
Message))] d
}))e f
)))f g
;))g h
}** 
}++ 	
[.. 	
HttpPost..	 
(.. 
$str.. $
)..$ %
]..% &
public// 
async// 
Task// 
<// 
ActionResult// 
<// 
ProgressUpdateDTO// 0
>//0 1
>//1 2 
SubmitProgressUpdate//3 G
(//G H
[//H I
FromBody//I Q
]//Q R#
CreateProgressUpdateDTO//S j$
createProgressUpdateDto	//k Ç
)
//Ç É
{00 
if11 
(11 
!11 	

ModelState11	 
.11 
IsValid11 
)11 
{22 
return33 

BadRequest33 
(33 

ModelState33 $
)33$ %
;33% &
}44 
try66 
{77 
var88 
employeeIdClaim88 
=88 
User88 "
.88" #
	FindFirst88# ,
(88, -

ClaimTypes88- 7
.887 8
NameIdentifier888 F
)88F G
;88G H
if99 

(99 
employeeIdClaim99 
==99 
null99 #
||99$ &
!99' (
int99( +
.99+ ,
TryParse99, 4
(994 5
employeeIdClaim995 D
.99D E
Value99E J
,99J K
out99L O
var99P S

employeeId99T ^
)99^ _
)99_ `
{:: 	
return;; 
Unauthorized;; 
(;;  
);;  !
;;;! "
}<< 	
var>> 
progressUpdate>> 
=>> 
await>> "
_employeeService>># 3
.>>3 4%
SubmitProgressUpdateAsync>>4 M
(>>M N#
createProgressUpdateDto>>N e
,>>e f

employeeId>>g q
)>>q r
;>>r s
return?? 
CreatedAtAction?? 
(?? 
nameof?? %
(??% & 
GetMyProgressUpdates??& :
)??: ;
,??; <
new??= @
{??A B
id??C E
=??F G
progressUpdate??H V
.??V W
ProgressUpdateId??W g
}??h i
,??i j
progressUpdate??k y
)??y z
;??z {
}@@ 
catchAA 	
(AA
 
	ExceptionAA 
exAA 
)AA 
{BB 
ConsoleCC 
.CC 
	WriteLineCC 
(CC 
$"CC 
$strCC ;
{CC; <
exCC< >
.CC> ?
MessageCC? F
}CCF G
"CCG H
)CCH I
;CCI J
ConsoleDD 
.DD 
	WriteLineDD 
(DD 
$"DD 
$strDD )
{DD) *
exDD* ,
.DD, -

StackTraceDD- 7
}DD7 8
"DD8 9
)DD9 :
;DD: ;
returnEE 

StatusCodeEE 
(EE 
$numEE 
,EE 
newEE "
{EE# $
messageEE% ,
=EE- .
$strEE/ Q
,EEQ R
detailsEES Z
=EE[ \
exEE] _
.EE_ `
MessageEE` g
}EEh i
)EEi j
;EEj k
}FF 
}GG 
[JJ 	
HttpGetJJ	 
(JJ 
$strJJ #
)JJ# $
]JJ$ %
publicKK 
asyncKK 
TaskKK 
<KK 
ActionResultKK &
<KK& '
IEnumerableKK' 2
<KK2 3
ProgressUpdateDTOKK3 D
>KKD E
>KKE F
>KKF G 
GetMyProgressUpdatesKKH \
(KK\ ]
)KK] ^
{LL 	
varMM 
employeeIdClaimMM 
=MM  !
UserMM" &
.MM& '
	FindFirstMM' 0
(MM0 1

ClaimTypesMM1 ;
.MM; <
NameIdentifierMM< J
)MMJ K
;MMK L
ifNN 
(NN 
employeeIdClaimNN 
==NN  "
nullNN# '
||NN( *
!NN+ ,
intNN, /
.NN/ 0
TryParseNN0 8
(NN8 9
employeeIdClaimNN9 H
.NNH I
ValueNNI N
,NNN O
outNNP S
varNNT W

employeeIdNNX b
)NNb c
)NNc d
{OO 
returnPP 
UnauthorizedPP #
(PP# $
)PP$ %
;PP% &
}QQ 
varSS 
progressUpdatesSS 
=SS  !
awaitSS" '
_employeeServiceSS( 8
.SS8 9%
GetMyProgressUpdatesAsyncSS9 R
(SSR S

employeeIdSSS ]
)SS] ^
;SS^ _
returnTT 
OkTT 
(TT 
progressUpdatesTT %
)TT% &
;TT& '
}UU 	
[WW 	
HttpGetWW	 
(WW 
$strWW  
)WW  !
]WW! "
publicXX 
asyncXX 
TaskXX 
<XX 
ActionResultXX &
<XX& '
IEnumerableXX' 2
<XX2 3
NotificationDTOXX3 B
>XXB C
>XXC D
>XXD E
GetMyNotificationsXXF X
(XXX Y
)XXY Z
{YY 	
varZZ 
employeeIdClaimZZ 
=ZZ  !
UserZZ" &
.ZZ& '
	FindFirstZZ' 0
(ZZ0 1

ClaimTypesZZ1 ;
.ZZ; <
NameIdentifierZZ< J
)ZZJ K
;ZZK L
if[[ 
([[ 
employeeIdClaim[[ 
==[[  "
null[[# '
||[[( *
![[+ ,
int[[, /
.[[/ 0
TryParse[[0 8
([[8 9
employeeIdClaim[[9 H
.[[H I
Value[[I N
,[[N O
out[[P S
var[[T W

employeeId[[X b
)[[b c
)[[c d
{\\ 
return]] 
Unauthorized]] #
(]]# $
)]]$ %
;]]% &
}^^ 
var`` 
notifications`` 
=`` 
await``  %
_employeeService``& 6
.``6 7#
GetMyNotificationsAsync``7 N
(``N O

employeeId``O Y
)``Y Z
;``Z [
returnaa 
Okaa 
(aa 
notificationsaa #
)aa# $
;aa$ %
}bb 	
[dd 	
HttpPutdd	 
(dd 
$strdd *
)dd* +
]dd+ ,
publicee 
asyncee 
Taskee 
<ee 
ActionResultee &
>ee& '"
MarkNotificationAsReadee( >
(ee> ?
intee? B
ideeC E
)eeE F
{ff 	
vargg 
employeeIdClaimgg 
=gg  !
Usergg" &
.gg& '
	FindFirstgg' 0
(gg0 1

ClaimTypesgg1 ;
.gg; <
NameIdentifiergg< J
)ggJ K
;ggK L
ifhh 
(hh 
employeeIdClaimhh 
==hh  "
nullhh# '
||hh( *
!hh+ ,
inthh, /
.hh/ 0
TryParsehh0 8
(hh8 9
employeeIdClaimhh9 H
.hhH I
ValuehhI N
,hhN O
outhhP S
varhhT W

employeeIdhhX b
)hhb c
)hhc d
{ii 
returnjj 
Unauthorizedjj #
(jj# $
)jj$ %
;jj% &
}kk 
varmm 
resultmm 
=mm 
awaitmm 
_employeeServicemm /
.mm/ 0'
MarkNotificationAsReadAsyncmm0 K
(mmK L
idmmL N
,mmN O

employeeIdmmP Z
)mmZ [
;mm[ \
ifnn 
(nn 
!nn 
resultnn 
)nn 
{oo 
returnpp 
NotFoundpp 
(pp  
)pp  !
;pp! "
}qq 
returnrr 
Okrr 
(rr 
)rr 
;rr 
}ss 	
}tt 
}uu ˆN
XD:\Training\Micro Project\MicroProject\OKRManagementSystem\Controllers\AuthController.cs
	namespace 	
OKRManagementSystem
 
. 
Controllers )
{		 
[

 
ApiController

 
]

 
[ 
Route 

(
 
$str 
) 
] 
public 

class 
AuthController 
:  !
ControllerBase" 0
{ 
private 
readonly 
IAuthService %
_authService& 2
;2 3
private 
readonly 
IOtpService $
_otpService% 0
;0 1
private 
readonly  
ApplicationDbContext -
_context. 6
;6 7
public 
AuthController 
( 
IAuthService 
authService $
,$ %
IOtpService 

otpService "
," # 
ApplicationDbContext  
context! (
)( )
{ 	
_authService 
= 
authService &
;& '
_otpService 
= 

otpService $
;$ %
_context 
= 
context 
; 
} 	
[ 	
HttpPost	 
( 
$str 
) 
] 
public 
async 
Task 
< 
ActionResult &
<& '
LoginResponseDTO' 7
>7 8
>8 9
Login: ?
(? @
[@ A
FromBodyA I
]I J
LoginDTOK S
loginDtoT \
)\ ]
{ 	
if 
( 
! 

ModelState 
. 
IsValid #
)# $
{   
return!! 

BadRequest!! !
(!!! "

ModelState!!" ,
)!!, -
;!!- .
}"" 
var$$ 
result$$ 
=$$ 
await$$ 
_authService$$ +
.$$+ ,

LoginAsync$$, 6
($$6 7
loginDto$$7 ?
)$$? @
;$$@ A
if%% 
(%% 
result%% 
==%% 
null%% 
)%% 
{&& 
return'' 
Unauthorized'' #
(''# $
new''$ '
{''( )
message''* 1
=''2 3
$str''4 O
}''P Q
)''Q R
;''R S
}(( 
return** 
Ok** 
(** 
result** 
)** 
;** 
}++ 	
[-- 	
HttpPost--	 
(-- 
$str-- 
)-- 
]-- 
public.. 
async.. 
Task.. 
<.. 
ActionResult.. &
<..& '
UserDTO..' .
>... /
>../ 0
Register..1 9
(..9 :
[..: ;
FromBody..; C
]..C D
CreateUserDTO..E R
createUserDto..S `
)..` a
{// 	
if00 
(00 
!00 

ModelState00 
.00 
IsValid00 #
)00# $
{11 
return22 

BadRequest22 !
(22! "

ModelState22" ,
)22, -
;22- .
}33 
try55 
{66 
var77 
result77 
=77 
await77 "
_authService77# /
.77/ 0
RegisterAsync770 =
(77= >
createUserDto77> K
)77K L
;77L M
if88 
(88 
result88 
==88 
null88 "
)88" #
{99 
return:: 

BadRequest:: %
(::% &
new::& )
{::* +
message::, 3
=::4 5
$str::6 [
}::\ ]
)::] ^
;::^ _
};; 
return== 
CreatedAtAction== &
(==& '
nameof==' -
(==- .
Register==. 6
)==6 7
,==7 8
new==9 <
{=== >
id==? A
===B C
result==D J
.==J K
UserId==K Q
}==R S
,==S T
result==U [
)==[ \
;==\ ]
}>> 
catch?? 
(?? 
ArgumentException?? $
ex??% '
)??' (
{@@ 
returnAA 

BadRequestAA !
(AA! "
newAA" %
{AA& '
messageAA( /
=AA0 1
exAA2 4
.AA4 5
MessageAA5 <
}AA= >
)AA> ?
;AA? @
}BB 
}CC 	
[EE 	
HttpPostEE	 
(EE 
$strEE "
)EE" #
]EE# $
publicFF 
asyncFF 
TaskFF 
<FF 
ActionResultFF &
<FF& '
boolFF' +
>FF+ ,
>FF, -
ValidateTokenFF. ;
(FF; <
[FF< =
FromBodyFF= E
]FFE F
stringFFG M
tokenFFN S
)FFS T
{GG 	
varHH 
isValidHH 
=HH 
awaitHH 
_authServiceHH  ,
.HH, -
ValidateTokenAsyncHH- ?
(HH? @
tokenHH@ E
)HHE F
;HHF G
returnII 
OkII 
(II 
newII 
{II 
isValidII #
}II$ %
)II% &
;II& '
}JJ 	
[LL 	
HttpPostLL	 
(LL 
$strLL #
)LL# $
]LL$ %
publicMM 
asyncMM 
TaskMM 
<MM 
ActionResultMM &
>MM& '
ForgotPasswordMM( 6
(MM6 7
[MM7 8
FromBodyMM8 @
]MM@ A
ForgotPasswordDTOMMB S
forgotPasswordDtoMMT e
)MMe f
{NN 	
tryOO 
{PP 
varQQ 
userQQ 
=QQ 
awaitQQ  
_contextQQ! )
.QQ) *
UsersQQ* /
.QQ/ 0
FirstOrDefaultAsyncQQ0 C
(QQC D
uQQD E
=>QQF H
uQQI J
.QQJ K
EmailQQK P
==QQQ S
forgotPasswordDtoQQT e
.QQe f
EmailQQf k
)QQk l
;QQl m
ifRR 
(RR 
userRR 
==RR 
nullRR  
)RR  !
{SS 
returnTT 
OkTT 
(TT 
newTT !
{TT" #
messageTT$ +
=TT, -
$strTT. Z
}TT[ \
)TT\ ]
;TT] ^
}UU 
awaitWW 
_otpServiceWW !
.WW! "
GenerateOtpAsyncWW" 2
(WW2 3
forgotPasswordDtoWW3 D
.WWD E
EmailWWE J
,WWJ K
OtpTypeWWL S
.WWS T
PasswordResetWWT a
)WWa b
;WWb c
returnXX 
OkXX 
(XX 
newXX 
{XX 
messageXX  '
=XX( )
$strXX* K
}XXL M
)XXM N
;XXN O
}YY 
catchZZ 
(ZZ 
	ExceptionZZ 
exZZ 
)ZZ  
{[[ 
return\\ 

StatusCode\\ !
(\\! "
$num\\" %
,\\% &
new\\' *
{\\+ ,
message\\- 4
=\\5 6
$str\\7 K
}\\L M
)\\M N
;\\N O
}]] 
}^^ 	
[`` 	
HttpPost``	 
(`` 
$str`` 
)`` 
]``  
publicaa 
asyncaa 
Taskaa 
<aa 
ActionResultaa &
>aa& '
	VerifyOtpaa( 1
(aa1 2
[aa2 3
FromBodyaa3 ;
]aa; <
VerifyOtpDTOaa= I
verifyOtpDtoaaJ V
)aaV W
{bb 	
varcc 
isValidcc 
=cc 
awaitcc 
_otpServicecc  +
.cc+ ,
VerifyOtpAsynccc, :
(cc: ;
verifyOtpDtocc; G
.ccG H
EmailccH M
,ccM N
verifyOtpDtoccO [
.cc[ \
OtpCodecc\ c
,ccc d
OtpTypecce l
.ccl m
PasswordResetccm z
)ccz {
;cc{ |
returndd 
Okdd 
(dd 
newdd 
{dd 
isValiddd #
}dd$ %
)dd% &
;dd& '
}ee 	
[gg 	
HttpPostgg	 
(gg 
$strgg "
)gg" #
]gg# $
publichh 
asynchh 
Taskhh 
<hh 
ActionResulthh &
>hh& '
ResetPasswordhh( 5
(hh5 6
[hh6 7
FromBodyhh7 ?
]hh? @
ResetPasswordDTOhhA Q
resetPasswordDtohhR b
)hhb c
{ii 	
tryjj 
{kk 
varll 
successll 
=ll 
awaitll #
_otpServicell$ /
.ll/ 0%
ResetPasswordWithOtpAsyncll0 I
(llI J
resetPasswordDtomm $
.mm$ %
Emailmm% *
,mm* +
resetPasswordDtonn $
.nn$ %
OtpCodenn% ,
,nn, -
resetPasswordDtooo $
.oo$ %
NewPasswordoo% 0
)pp 
;pp 
ifrr 
(rr 
!rr 
successrr 
)rr 
{ss 
returntt 

BadRequesttt %
(tt% &
newtt& )
{tt* +
messagett, 3
=tt4 5
$strtt6 N
}ttO P
)ttP Q
;ttQ R
}uu 
returnww 
Okww 
(ww 
newww 
{ww 
messageww  '
=ww( )
$strww* G
}wwH I
)wwI J
;wwJ K
}xx 
catchyy 
(yy 
	Exceptionyy 
exyy 
)yy  
{zz 
return{{ 

StatusCode{{ !
({{! "
$num{{" %
,{{% &
new{{' *
{{{+ ,
message{{- 4
={{5 6
$str{{7 Q
}{{R S
){{S T
;{{T U
}|| 
}}} 	
} 
}ÄÄ ˝ç
YD:\Training\Micro Project\MicroProject\OKRManagementSystem\Controllers\AdminController.cs
	namespace 	
OKRManagementSystem
 
. 
Controllers )
{ 
[ 
ApiController 
] 
[ 
Route 

(
 
$str 
) 
] 
[ 
	Authorize 
( 
Roles 
= 
$str 
) 
]  
public 

class 
AdminController  
:! "
ControllerBase# 1
{ 
private 
readonly 
IAdminService &
_adminService' 4
;4 5
private 
readonly  
ApplicationDbContext -
_context. 6
;6 7
public 
AdminController 
( 
IAdminService ,
adminService- 9
,9 : 
ApplicationDbContext; O
contextP W
)W X
{ 	
_adminService 
= 
adminService (
;( )
_context 
= 
context 
; 
} 	
[ 	
HttpGet	 
( 
$str 
) 
] 
public 
async 
Task 
< 
ActionResult &
<& '
IEnumerable' 2
<2 3
UserDTO3 :
>: ;
>; <
>< =
GetAllUsers> I
(I J
)J K
{ 	
try 
{   
var!! 
users!! 
=!! 
await!! !
_adminService!!" /
.!!/ 0
GetAllUsersAsync!!0 @
(!!@ A
)!!A B
;!!B C
return"" 
Ok"" 
("" 
users"" 
)""  
;""  !
}## 
catch$$ 
($$ 
	Exception$$ 
ex$$ 
)$$  
{%% 
return&& 

StatusCode&& !
(&&! "
$num&&" %
,&&% &
new&&' *
{&&+ ,
message&&- 4
=&&5 6
$str&&7 N
,&&N O
details&&P W
=&&X Y
ex&&Z \
.&&\ ]
Message&&] d
}&&e f
)&&f g
;&&g h
}'' 
}(( 	
[** 	
HttpGet**	 
(** 
$str** +
)**+ ,
]**, -
public++ 
async++ 
Task++ 
<++ 
ActionResult++ &
<++& '
IEnumerable++' 2
<++2 3
UserDTO++3 :
>++: ;
>++; <
>++< =
GetUsersByRole++> L
(++L M
string++M S
roleName++T \
)++\ ]
{,, 	
try-- 
{.. 
if// 
(// 
!// 
Enum// 
.// 
TryParse// "
<//" #
Role//# '
>//' (
(//( )
roleName//) 1
,//1 2
true//3 7
,//7 8
out//9 <
var//= @
role//A E
)//E F
)//F G
return00 

BadRequest00 %
(00% &
$str00& ?
)00? @
;00@ A
var22 
users22 
=22 
await22 !
_context22" *
.22* +
Users22+ 0
.33 
Include33 
(33 
u33 
=>33 !
u33" #
.33# $

Department33$ .
)33. /
.44 
Include44 
(44 
u44 
=>44 !
u44" #
.44# $
Designation44$ /
)44/ 0
.55 
Where55 
(55 
u55 
=>55 
u55  !
.55! "
Role55" &
==55' )
role55* .
&&55/ 1
u552 3
.553 4
IsActive554 <
)55< =
.66 
Select66 
(66 
u66 
=>66  
new66! $
UserDTO66% ,
{77 
UserId88 
=88  
u88! "
.88" #
UserId88# )
,88) *
FullName99  
=99! "
u99# $
.99$ %
FullName99% -
,99- .
Email:: 
=:: 
u::  !
.::! "
Email::" '
,::' (
Role;; 
=;; 
u;;  
.;;  !
Role;;! %
.;;% &
ToString;;& .
(;;. /
);;/ 0
,;;0 1
DepartmentName<< &
=<<' (
u<<) *
.<<* +

Department<<+ 5
!=<<6 8
null<<9 =
?<<> ?
u<<@ A
.<<A B

Department<<B L
.<<L M
Name<<M Q
:<<R S
null<<T X
,<<X Y
DesignationTitle== (
===) *
u==+ ,
.==, -
Designation==- 8
!===9 ;
null==< @
?==A B
u==C D
.==D E
Designation==E P
.==P Q
Title==Q V
:==W X
null==Y ]
,==] ^
IsActive>>  
=>>! "
u>># $
.>>$ %
IsActive>>% -
,>>- .
	CreatedAt?? !
=??" #
u??$ %
.??% &
	CreatedAt??& /
}@@ 
)@@ 
.AA 
ToListAsyncAA  
(AA  !
)AA! "
;AA" #
returnCC 
OkCC 
(CC 
usersCC 
)CC  
;CC  !
}DD 
catchEE 
(EE 
	ExceptionEE 
exEE 
)EE  
{FF 
returnGG 

StatusCodeGG !
(GG! "
$numGG" %
,GG% &
newGG' *
{GG+ ,
messageGG- 4
=GG5 6
$strGG7 V
,GGV W
detailsGGX _
=GG` a
exGGb d
.GGd e
MessageGGe l
}GGm n
)GGn o
;GGo p
}HH 
}II 	
[KK 	
HttpGetKK	 
(KK 
$strKK 
)KK 
]KK 
publicLL 
asyncLL 
TaskLL 
<LL 
ActionResultLL &
<LL& '
UserDTOLL' .
>LL. /
>LL/ 0
GetUserLL1 8
(LL8 9
intLL9 <
idLL= ?
)LL? @
{MM 	
tryNN 
{OO 
varPP 
userPP 
=PP 
awaitPP  
_adminServicePP! .
.PP. /
GetUserByIdAsyncPP/ ?
(PP? @
idPP@ B
)PPB C
;PPC D
ifQQ 
(QQ 
userQQ 
==QQ 
nullQQ  
)QQ  !
{RR 
returnSS 
NotFoundSS #
(SS# $
)SS$ %
;SS% &
}TT 
returnUU 
OkUU 
(UU 
userUU 
)UU 
;UU  
}VV 
catchWW 
(WW 
	ExceptionWW 
exWW 
)WW  
{XX 
returnYY 

StatusCodeYY !
(YY! "
$numYY" %
,YY% &
newYY' *
{YY+ ,
messageYY- 4
=YY5 6
$strYY7 M
,YYM N
detailsYYO V
=YYW X
exYYY [
.YY[ \
MessageYY\ c
}YYd e
)YYe f
;YYf g
}ZZ 
}[[ 	
[]] 	
HttpPost]]	 
(]] 
$str]] 
)]] 
]]] 
public^^ 
async^^ 
Task^^ 
<^^ 
ActionResult^^ &
<^^& '
UserDTO^^' .
>^^. /
>^^/ 0

CreateUser^^1 ;
(^^; <
[^^< =
FromBody^^= E
]^^E F
CreateUserDTO^^G T
createUserDto^^U b
)^^b c
{__ 	
if`` 
(`` 
!`` 

ModelState`` 
.`` 
IsValid`` #
)``# $
{aa 
returnbb 

BadRequestbb !
(bb! "

ModelStatebb" ,
)bb, -
;bb- .
}cc 
tryee 
{ff 
vargg 
usergg 
=gg 
awaitgg  
_adminServicegg! .
.gg. /
CreateUserAsyncgg/ >
(gg> ?
createUserDtogg? L
)ggL M
;ggM N
returnhh 
CreatedAtActionhh &
(hh& '
nameofhh' -
(hh- .
GetUserhh. 5
)hh5 6
,hh6 7
newhh8 ;
{hh< =
idhh> @
=hhA B
userhhC G
.hhG H
UserIdhhH N
}hhO P
,hhP Q
userhhR V
)hhV W
;hhW X
}ii 
catchjj 
(jj 
ArgumentExceptionjj $
exjj% '
)jj' (
{kk 
returnll 

BadRequestll !
(ll! "
newll" %
{ll& '
messagell( /
=ll0 1
exll2 4
.ll4 5
Messagell5 <
}ll= >
)ll> ?
;ll? @
}mm 
catchnn 
(nn 
	Exceptionnn 
exnn 
)nn  
{oo 
returnpp 

StatusCodepp !
(pp! "
$numpp" %
,pp% &
newpp' *
{pp+ ,
messagepp- 4
=pp5 6
$strpp7 N
,ppN O
detailsppP W
=ppX Y
exppZ \
.pp\ ]
Messagepp] d
}ppe f
)ppf g
;ppg h
}qq 
}rr 	
[tt 	
HttpPuttt	 
(tt 
$strtt 
)tt 
]tt 
publicuu 
asyncuu 
Taskuu 
<uu 
ActionResultuu &
<uu& '
UserDTOuu' .
>uu. /
>uu/ 0

UpdateUseruu1 ;
(uu; <
intuu< ?
iduu@ B
,uuB C
[uuD E
FromBodyuuE M
]uuM N
UpdateUserDTOuuO \
updateUserDtouu] j
)uuj k
{vv 	
ifww 
(ww 
!ww 

ModelStateww 
.ww 
IsValidww #
)ww# $
{xx 
returnyy 

BadRequestyy !
(yy! "

ModelStateyy" ,
)yy, -
;yy- .
}zz 
try|| 
{}} 
var~~ 
user~~ 
=~~ 
await~~  
_adminService~~! .
.~~. /
UpdateUserAsync~~/ >
(~~> ?
id~~? A
,~~A B
updateUserDto~~C P
)~~P Q
;~~Q R
if 
( 
user 
== 
null  
)  !
{
ÄÄ 
return
ÅÅ 
NotFound
ÅÅ #
(
ÅÅ# $
)
ÅÅ$ %
;
ÅÅ% &
}
ÇÇ 
return
ÉÉ 
Ok
ÉÉ 
(
ÉÉ 
user
ÉÉ 
)
ÉÉ 
;
ÉÉ  
}
ÑÑ 
catch
ÖÖ 
(
ÖÖ 
ArgumentException
ÖÖ $
ex
ÖÖ% '
)
ÖÖ' (
{
ÜÜ 
return
áá 

BadRequest
áá !
(
áá! "
new
áá" %
{
áá& '
message
áá( /
=
áá0 1
ex
áá2 4
.
áá4 5
Message
áá5 <
}
áá= >
)
áá> ?
;
áá? @
}
àà 
catch
ââ 
(
ââ 
	Exception
ââ 
ex
ââ 
)
ââ  
{
ää 
return
ãã 

StatusCode
ãã !
(
ãã! "
$num
ãã" %
,
ãã% &
new
ãã' *
{
ãã+ ,
message
ãã- 4
=
ãã5 6
$str
ãã7 N
,
ããN O
details
ããP W
=
ããX Y
ex
ããZ \
.
ãã\ ]
Message
ãã] d
}
ããe f
)
ããf g
;
ããg h
}
åå 
}
çç 	
[
èè 	

HttpDelete
èè	 
(
èè 
$str
èè  
)
èè  !
]
èè! "
public
êê 
async
êê 
Task
êê 
<
êê 
ActionResult
êê &
>
êê& '

DeleteUser
êê( 2
(
êê2 3
int
êê3 6
id
êê7 9
)
êê9 :
{
ëë 	
try
íí 
{
ìì 
var
îî 
result
îî 
=
îî 
await
îî "
_adminService
îî# 0
.
îî0 1
DeleteUserAsync
îî1 @
(
îî@ A
id
îîA C
)
îîC D
;
îîD E
if
ïï 
(
ïï 
!
ïï 
result
ïï 
)
ïï 
{
ññ 
return
óó 
NotFound
óó #
(
óó# $
)
óó$ %
;
óó% &
}
òò 
return
ôô 
	NoContent
ôô  
(
ôô  !
)
ôô! "
;
ôô" #
}
öö 
catch
õõ 
(
õõ 
	Exception
õõ 
ex
õõ 
)
õõ  
{
úú 
return
ùù 

StatusCode
ùù !
(
ùù! "
$num
ùù" %
,
ùù% &
new
ùù' *
{
ùù+ ,
message
ùù- 4
=
ùù5 6
$str
ùù7 N
,
ùùN O
details
ùùP W
=
ùùX Y
ex
ùùZ \
.
ùù\ ]
Message
ùù] d
}
ùùe f
)
ùùf g
;
ùùg h
}
ûû 
}
üü 	
[
°° 	
HttpGet
°°	 
(
°° 
$str
°° 
)
°° 
]
°° 
public
¢¢ 
async
¢¢ 
Task
¢¢ 
<
¢¢ 
ActionResult
¢¢ &
<
¢¢& '
IEnumerable
¢¢' 2
<
¢¢2 3
ObjectiveDTO
¢¢3 ?
>
¢¢? @
>
¢¢@ A
>
¢¢A B
GetAllObjectives
¢¢C S
(
¢¢S T
)
¢¢T U
{
££ 	
try
§§ 
{
•• 
var
¶¶ 

objectives
¶¶ 
=
¶¶  
await
¶¶! &
_adminService
¶¶' 4
.
¶¶4 5#
GetAllObjectivesAsync
¶¶5 J
(
¶¶J K
)
¶¶K L
;
¶¶L M
return
ßß 
Ok
ßß 
(
ßß 

objectives
ßß $
)
ßß$ %
;
ßß% &
}
®® 
catch
©© 
(
©© 
	Exception
©© 
ex
©© 
)
©©  
{
™™ 
return
´´ 

StatusCode
´´ !
(
´´! "
$num
´´" %
,
´´% &
new
´´' *
{
´´+ ,
message
´´- 4
=
´´5 6
$str
´´7 S
,
´´S T
details
´´U \
=
´´] ^
ex
´´_ a
.
´´a b
Message
´´b i
}
´´j k
)
´´k l
;
´´l m
}
¨¨ 
}
≠≠ 	
[
ØØ 	
HttpPost
ØØ	 
(
ØØ 
$str
ØØ 
)
ØØ 
]
ØØ  
public
∞∞ 
async
∞∞ 
Task
∞∞ 
<
∞∞ 
ActionResult
∞∞ &
<
∞∞& '
ObjectiveDTO
∞∞' 3
>
∞∞3 4
>
∞∞4 5
CreateObjective
∞∞6 E
(
∞∞E F
[
∞∞F G
FromBody
∞∞G O
]
∞∞O P 
CreateObjectiveDTO
∞∞Q c 
createObjectiveDto
∞∞d v
)
∞∞v w
{
±± 	
if
≤≤ 
(
≤≤ 
!
≤≤ 

ModelState
≤≤ 
.
≤≤ 
IsValid
≤≤ #
)
≤≤# $
{
≥≥ 
return
¥¥ 

BadRequest
¥¥ !
(
¥¥! "

ModelState
¥¥" ,
)
¥¥, -
;
¥¥- .
}
µµ 
try
∑∑ 
{
∏∏ 
var
ππ 
adminIdClaim
ππ  
=
ππ! "
User
ππ# '
.
ππ' (
	FindFirst
ππ( 1
(
ππ1 2

ClaimTypes
ππ2 <
.
ππ< =
NameIdentifier
ππ= K
)
ππK L
;
ππL M
if
∫∫ 
(
∫∫ 
adminIdClaim
∫∫  
==
∫∫! #
null
∫∫$ (
||
∫∫) +
!
∫∫, -
int
∫∫- 0
.
∫∫0 1
TryParse
∫∫1 9
(
∫∫9 :
adminIdClaim
∫∫: F
.
∫∫F G
Value
∫∫G L
,
∫∫L M
out
∫∫N Q
var
∫∫R U
adminId
∫∫V ]
)
∫∫] ^
)
∫∫^ _
{
ªª 
return
ºº 
Unauthorized
ºº '
(
ºº' (
)
ºº( )
;
ºº) *
}
ΩΩ 
var
øø 
	objective
øø 
=
øø 
await
øø  %
_adminService
øø& 3
.
øø3 4"
CreateObjectiveAsync
øø4 H
(
øøH I 
createObjectiveDto
øøI [
,
øø[ \
adminId
øø] d
)
øød e
;
øøe f
return
¿¿ 
CreatedAtAction
¿¿ &
(
¿¿& '
nameof
¿¿' -
(
¿¿- .
GetAllObjectives
¿¿. >
)
¿¿> ?
,
¿¿? @
new
¿¿A D
{
¿¿E F
id
¿¿G I
=
¿¿J K
	objective
¿¿L U
.
¿¿U V
ObjectiveId
¿¿V a
}
¿¿b c
,
¿¿c d
	objective
¿¿e n
)
¿¿n o
;
¿¿o p
}
¡¡ 
catch
¬¬ 
(
¬¬ 
	Exception
¬¬ 
ex
¬¬ 
)
¬¬  
{
√√ 
Console
ƒƒ 
.
ƒƒ 
Error
ƒƒ 
.
ƒƒ 
	WriteLine
ƒƒ '
(
ƒƒ' (
$"
ƒƒ( *
$str
ƒƒ* B
{
ƒƒB C
ex
ƒƒC E
}
ƒƒE F
"
ƒƒF G
)
ƒƒG H
;
ƒƒH I
return
≈≈ 

StatusCode
≈≈ !
(
≈≈! "
$num
≈≈" %
,
≈≈% &
new
≈≈' *
{
≈≈+ ,
message
≈≈- 4
=
≈≈5 6
$str
≈≈7 S
,
≈≈S T
details
≈≈U \
=
≈≈] ^
ex
≈≈_ a
.
≈≈a b
Message
≈≈b i
}
≈≈j k
)
≈≈k l
;
≈≈l m
}
∆∆ 
}
«« 	
[
…… 	
HttpPut
……	 
(
…… 
$str
…… "
)
……" #
]
……# $
public
   
async
   
Task
   
<
   
ActionResult
   &
<
  & '
ObjectiveDTO
  ' 3
>
  3 4
>
  4 5
UpdateObjective
  6 E
(
  E F
int
  F I
id
  J L
,
  L M
[
  N O
FromBody
  O W
]
  W X 
UpdateObjectiveDTO
  Y k 
updateObjectiveDto
  l ~
)
  ~ 
{
ÀÀ 	
if
ÃÃ 
(
ÃÃ 
!
ÃÃ 

ModelState
ÃÃ 
.
ÃÃ 
IsValid
ÃÃ #
)
ÃÃ# $
{
ÕÕ 
return
ŒŒ 

BadRequest
ŒŒ !
(
ŒŒ! "

ModelState
ŒŒ" ,
)
ŒŒ, -
;
ŒŒ- .
}
œœ 
try
—— 
{
““ 
var
”” 
	objective
”” 
=
”” 
await
””  %
_adminService
””& 3
.
””3 4"
UpdateObjectiveAsync
””4 H
(
””H I
id
””I K
,
””K L 
updateObjectiveDto
””M _
)
””_ `
;
””` a
if
‘‘ 
(
‘‘ 
	objective
‘‘ 
==
‘‘  
null
‘‘! %
)
‘‘% &
{
’’ 
return
÷÷ 
NotFound
÷÷ #
(
÷÷# $
)
÷÷$ %
;
÷÷% &
}
◊◊ 
return
ÿÿ 
Ok
ÿÿ 
(
ÿÿ 
	objective
ÿÿ #
)
ÿÿ# $
;
ÿÿ$ %
}
ŸŸ 
catch
⁄⁄ 
(
⁄⁄ 
ArgumentException
⁄⁄ $
ex
⁄⁄% '
)
⁄⁄' (
{
€€ 
return
‹‹ 

BadRequest
‹‹ !
(
‹‹! "
new
‹‹" %
{
‹‹& '
message
‹‹( /
=
‹‹0 1
ex
‹‹2 4
.
‹‹4 5
Message
‹‹5 <
}
‹‹= >
)
‹‹> ?
;
‹‹? @
}
›› 
catch
ﬁﬁ 
(
ﬁﬁ 
	Exception
ﬁﬁ 
ex
ﬁﬁ 
)
ﬁﬁ  
{
ﬂﬂ 
return
‡‡ 

StatusCode
‡‡ !
(
‡‡! "
$num
‡‡" %
,
‡‡% &
new
‡‡' *
{
‡‡+ ,
message
‡‡- 4
=
‡‡5 6
$str
‡‡7 S
,
‡‡S T
details
‡‡U \
=
‡‡] ^
ex
‡‡_ a
.
‡‡a b
Message
‡‡b i
}
‡‡j k
)
‡‡k l
;
‡‡l m
}
·· 
}
‚‚ 	
[
‰‰ 	

HttpDelete
‰‰	 
(
‰‰ 
$str
‰‰ %
)
‰‰% &
]
‰‰& '
public
ÂÂ 
async
ÂÂ 
Task
ÂÂ 
<
ÂÂ 
ActionResult
ÂÂ &
>
ÂÂ& '
DeleteObjective
ÂÂ( 7
(
ÂÂ7 8
int
ÂÂ8 ;
id
ÂÂ< >
)
ÂÂ> ?
{
ÊÊ 	
try
ÁÁ 
{
ËË 
var
ÈÈ 
result
ÈÈ 
=
ÈÈ 
await
ÈÈ "
_adminService
ÈÈ# 0
.
ÈÈ0 1"
DeleteObjectiveAsync
ÈÈ1 E
(
ÈÈE F
id
ÈÈF H
)
ÈÈH I
;
ÈÈI J
if
ÍÍ 
(
ÍÍ 
!
ÍÍ 
result
ÍÍ 
)
ÍÍ 
{
ÎÎ 
return
ÏÏ 
NotFound
ÏÏ #
(
ÏÏ# $
)
ÏÏ$ %
;
ÏÏ% &
}
ÌÌ 
return
ÓÓ 
	NoContent
ÓÓ  
(
ÓÓ  !
)
ÓÓ! "
;
ÓÓ" #
}
ÔÔ 
catch
 
(
 
	Exception
 
ex
 
)
  
{
ÒÒ 
return
ÚÚ 

StatusCode
ÚÚ !
(
ÚÚ! "
$num
ÚÚ" %
,
ÚÚ% &
new
ÚÚ' *
{
ÚÚ+ ,
message
ÚÚ- 4
=
ÚÚ5 6
$str
ÚÚ7 S
,
ÚÚS T
details
ÚÚU \
=
ÚÚ] ^
ex
ÚÚ_ a
.
ÚÚa b
Message
ÚÚb i
}
ÚÚj k
)
ÚÚk l
;
ÚÚl m
}
ÛÛ 
}
ÙÙ 	
[
ˆˆ 	
HttpGet
ˆˆ	 
(
ˆˆ 
$str
ˆˆ #
)
ˆˆ# $
]
ˆˆ$ %
public
˜˜ 
async
˜˜ 
Task
˜˜ 
<
˜˜ 
ActionResult
˜˜ &
<
˜˜& '
IEnumerable
˜˜' 2
<
˜˜2 3
AdminProgressDTO
˜˜3 C
>
˜˜C D
>
˜˜D E
>
˜˜E F"
GetPendingObjectives
˜˜G [
(
˜˜[ \
)
˜˜\ ]
{
¯¯ 	
try
˘˘ 
{
˙˙ 
var
˚˚ 
adminIdClaim
˚˚  
=
˚˚! "
User
˚˚# '
.
˚˚' (
	FindFirst
˚˚( 1
(
˚˚1 2

ClaimTypes
˚˚2 <
.
˚˚< =
NameIdentifier
˚˚= K
)
˚˚K L
;
˚˚L M
if
¸¸ 
(
¸¸ 
adminIdClaim
¸¸  
==
¸¸! #
null
¸¸$ (
||
¸¸) +
!
¸¸, -
int
¸¸- 0
.
¸¸0 1
TryParse
¸¸1 9
(
¸¸9 :
adminIdClaim
¸¸: F
.
¸¸F G
Value
¸¸G L
,
¸¸L M
out
¸¸N Q
var
¸¸R U
adminId
¸¸V ]
)
¸¸] ^
)
¸¸^ _
{
˝˝ 
return
˛˛ 
Unauthorized
˛˛ '
(
˛˛' (
)
˛˛( )
;
˛˛) *
}
ˇˇ 
var
ÅÅ 
pendingObjectives
ÅÅ %
=
ÅÅ& '
await
ÅÅ( -
_adminService
ÅÅ. ;
.
ÅÅ; <2
$GetPendingObjectivesForApprovalAsync
ÅÅ< `
(
ÅÅ` a
adminId
ÅÅa h
)
ÅÅh i
;
ÅÅi j
return
ÇÇ 
Ok
ÇÇ 
(
ÇÇ 
pendingObjectives
ÇÇ +
)
ÇÇ+ ,
;
ÇÇ, -
}
ÉÉ 
catch
ÑÑ 
(
ÑÑ 
	Exception
ÑÑ 
ex
ÑÑ 
)
ÑÑ  
{
ÖÖ 
return
ÜÜ 

StatusCode
ÜÜ !
(
ÜÜ! "
$num
ÜÜ" %
,
ÜÜ% &
new
ÜÜ' *
{
ÜÜ+ ,
message
ÜÜ- 4
=
ÜÜ5 6
$str
ÜÜ7 [
,
ÜÜ[ \
details
ÜÜ] d
=
ÜÜe f
ex
ÜÜg i
.
ÜÜi j
Message
ÜÜj q
}
ÜÜr s
)
ÜÜs t
;
ÜÜt u
}
áá 
}
àà 	
[
ää 	
HttpPost
ää	 
(
ää 
$str
ää =
)
ää= >
]
ää> ?
public
ãã 
async
ãã 
Task
ãã 
<
ãã 
ActionResult
ãã &
>
ãã& '
ApproveObjective
ãã( 8
(
ãã8 9
int
ãã9 <
objectiveId
ãã= H
,
ããH I
[
ããJ K
FromBody
ããK S
]
ããS T!
ApproveObjectiveDTO
ããU h

approveDto
ããi s
)
ããs t
{
åå 	
try
çç 
{
éé 
var
èè 
adminIdClaim
èè  
=
èè! "
User
èè# '
.
èè' (
	FindFirst
èè( 1
(
èè1 2

ClaimTypes
èè2 <
.
èè< =
NameIdentifier
èè= K
)
èèK L
;
èèL M
if
êê 
(
êê 
adminIdClaim
êê  
==
êê! #
null
êê$ (
||
êê) +
!
êê, -
int
êê- 0
.
êê0 1
TryParse
êê1 9
(
êê9 :
adminIdClaim
êê: F
.
êêF G
Value
êêG L
,
êêL M
out
êêN Q
var
êêR U
adminId
êêV ]
)
êê] ^
)
êê^ _
{
ëë 
return
íí 
Unauthorized
íí '
(
íí' (
)
íí( )
;
íí) *
}
ìì 
var
ïï 
result
ïï 
=
ïï 
await
ïï "
_adminService
ïï# 0
.
ïï0 1#
ApproveObjectiveAsync
ïï1 F
(
ïïF G
adminId
ïïG N
,
ïïN O
objectiveId
ïïP [
,
ïï[ \

approveDto
ïï] g
.
ïïg h
Comments
ïïh p
)
ïïp q
;
ïïq r
if
ññ 
(
ññ 
!
ññ 
result
ññ 
)
ññ 
{
óó 
return
òò 
NotFound
òò #
(
òò# $
$str
òò$ N
)
òòN O
;
òòO P
}
ôô 
return
öö 
Ok
öö 
(
öö 
new
öö 
{
öö 
message
öö  '
=
öö( )
$str
öö* K
}
ööL M
)
ööM N
;
ööN O
}
õõ 
catch
úú 
(
úú 
	Exception
úú 
ex
úú 
)
úú  
{
ùù 
return
ûû 

StatusCode
ûû !
(
ûû! "
$num
ûû" %
,
ûû% &
new
ûû' *
{
ûû+ ,
message
ûû- 4
=
ûû5 6
$str
ûû7 T
,
ûûT U
details
ûûV ]
=
ûû^ _
ex
ûû` b
.
ûûb c
Message
ûûc j
}
ûûk l
)
ûûl m
;
ûûm n
}
üü 
}
†† 	
[
¢¢ 	
HttpPost
¢¢	 
(
¢¢ 
$str
¢¢ >
)
¢¢> ?
]
¢¢? @
public
££ 
async
££ 
Task
££ 
<
££ 
ActionResult
££ &
>
££& '
RequestRevision
££( 7
(
££7 8
int
££8 ;
objectiveId
££< G
,
££G H
[
££I J
FromBody
££J R
]
££R S!
ApproveObjectiveDTO
££T g
revisionDto
££h s
)
££s t
{
§§ 	
try
•• 
{
¶¶ 
var
ßß 
adminIdClaim
ßß  
=
ßß! "
User
ßß# '
.
ßß' (
	FindFirst
ßß( 1
(
ßß1 2

ClaimTypes
ßß2 <
.
ßß< =
NameIdentifier
ßß= K
)
ßßK L
;
ßßL M
if
®® 
(
®® 
adminIdClaim
®®  
==
®®! #
null
®®$ (
||
®®) +
!
®®, -
int
®®- 0
.
®®0 1
TryParse
®®1 9
(
®®9 :
adminIdClaim
®®: F
.
®®F G
Value
®®G L
,
®®L M
out
®®N Q
var
®®R U
adminId
®®V ]
)
®®] ^
)
®®^ _
{
©© 
return
™™ 
Unauthorized
™™ '
(
™™' (
)
™™( )
;
™™) *
}
´´ 
var
≠≠ 
result
≠≠ 
=
≠≠ 
await
≠≠ "
_adminService
≠≠# 0
.
≠≠0 1+
RequestObjectiveRevisionAsync
≠≠1 N
(
≠≠N O
adminId
≠≠O V
,
≠≠V W
objectiveId
≠≠X c
,
≠≠c d
revisionDto
≠≠e p
.
≠≠p q
Comments
≠≠q y
)
≠≠y z
;
≠≠z {
if
ÆÆ 
(
ÆÆ 
!
ÆÆ 
result
ÆÆ 
)
ÆÆ 
{
ØØ 
return
∞∞ 
NotFound
∞∞ #
(
∞∞# $
$str
∞∞$ N
)
∞∞N O
;
∞∞O P
}
±± 
return
≤≤ 
Ok
≤≤ 
(
≤≤ 
new
≤≤ 
{
≤≤ 
message
≤≤  '
=
≤≤( )
$str
≤≤* K
}
≤≤L M
)
≤≤M N
;
≤≤N O
}
≥≥ 
catch
¥¥ 
(
¥¥ 
	Exception
¥¥ 
ex
¥¥ 
)
¥¥  
{
µµ 
return
∂∂ 

StatusCode
∂∂ !
(
∂∂! "
$num
∂∂" %
,
∂∂% &
new
∂∂' *
{
∂∂+ ,
message
∂∂- 4
=
∂∂5 6
$str
∂∂7 S
,
∂∂S T
details
∂∂U \
=
∂∂] ^
ex
∂∂_ a
.
∂∂a b
Message
∂∂b i
}
∂∂j k
)
∂∂k l
;
∂∂l m
}
∑∑ 
}
∏∏ 	
[
∫∫ 	
HttpGet
∫∫	 
(
∫∫ 
$str
∫∫ $
)
∫∫$ %
]
∫∫% &
public
ªª 
async
ªª 
Task
ªª 
<
ªª 
ActionResult
ªª &
<
ªª& '
IEnumerable
ªª' 2
<
ªª2 3
ObjectiveDTO
ªª3 ?
>
ªª? @
>
ªª@ A
>
ªªA B
SearchObjectives
ªªC S
(
ªªS T
[
ªªT U
	FromQuery
ªªU ^
]
ªª^ _
string
ªª` f
query
ªªg l
)
ªªl m
{
ºº 	
try
ΩΩ 
{
ææ 
if
øø 
(
øø 
string
øø 
.
øø  
IsNullOrWhiteSpace
øø -
(
øø- .
query
øø. 3
)
øø3 4
)
øø4 5
{
¿¿ 
return
¡¡ 

BadRequest
¡¡ %
(
¡¡% &
$str
¡¡& D
)
¡¡D E
;
¡¡E F
}
¬¬ 
var
ƒƒ 

objectives
ƒƒ 
=
ƒƒ  
await
ƒƒ! &
_adminService
ƒƒ' 4
.
ƒƒ4 5#
SearchObjectivesAsync
ƒƒ5 J
(
ƒƒJ K
query
ƒƒK P
)
ƒƒP Q
;
ƒƒQ R
return
≈≈ 
Ok
≈≈ 
(
≈≈ 

objectives
≈≈ $
)
≈≈$ %
;
≈≈% &
}
∆∆ 
catch
«« 
(
«« 
	Exception
«« 
ex
«« 
)
««  
{
»» 
return
…… 

StatusCode
…… !
(
……! "
$num
……" %
,
……% &
new
……' *
{
……+ ,
message
……- 4
=
……5 6
$str
……7 T
,
……T U
details
……V ]
=
……^ _
ex
……` b
.
……b c
Message
……c j
}
……k l
)
……l m
;
……m n
}
   
}
ÀÀ 	
[
ÕÕ 	
HttpGet
ÕÕ	 
(
ÕÕ 
$str
ÕÕ 
)
ÕÕ 
]
ÕÕ  
public
ŒŒ 
async
ŒŒ 
Task
ŒŒ 
<
ŒŒ 
ActionResult
ŒŒ &
<
ŒŒ& '
IEnumerable
ŒŒ' 2
<
ŒŒ2 3

Department
ŒŒ3 =
>
ŒŒ= >
>
ŒŒ> ?
>
ŒŒ? @
GetDepartments
ŒŒA O
(
ŒŒO P
)
ŒŒP Q
{
œœ 	
try
–– 
{
—— 
var
““ 
departments
““ 
=
““  !
await
““" '
_context
““( 0
.
““0 1
Departments
““1 <
.
““< =
Where
““= B
(
““B C
d
““C D
=>
““E G
d
““H I
.
““I J
IsActive
““J R
)
““R S
.
““S T
ToListAsync
““T _
(
““_ `
)
““` a
;
““a b
return
”” 
Ok
”” 
(
”” 
departments
”” %
)
””% &
;
””& '
}
‘‘ 
catch
’’ 
(
’’ 
	Exception
’’ 
ex
’’ 
)
’’  
{
÷÷ 
return
◊◊ 

StatusCode
◊◊ !
(
◊◊! "
$num
◊◊" %
,
◊◊% &
new
◊◊' *
{
◊◊+ ,
message
◊◊- 4
=
◊◊5 6
$str
◊◊7 T
,
◊◊T U
details
◊◊V ]
=
◊◊^ _
ex
◊◊` b
.
◊◊b c
Message
◊◊c j
}
◊◊k l
)
◊◊l m
;
◊◊m n
}
ÿÿ 
}
ŸŸ 	
[
€€ 	
HttpGet
€€	 
(
€€ 
$str
€€ 
)
€€  
]
€€  !
public
‹‹ 
async
‹‹ 
Task
‹‹ 
<
‹‹ 
ActionResult
‹‹ &
<
‹‹& '
IEnumerable
‹‹' 2
<
‹‹2 3
Designation
‹‹3 >
>
‹‹> ?
>
‹‹? @
>
‹‹@ A
GetDesignations
‹‹B Q
(
‹‹Q R
)
‹‹R S
{
›› 	
try
ﬁﬁ 
{
ﬂﬂ 
var
‡‡ 
designations
‡‡  
=
‡‡! "
await
‡‡# (
_context
‡‡) 1
.
‡‡1 2
Designations
‡‡2 >
.
‡‡> ?
Where
‡‡? D
(
‡‡D E
d
‡‡E F
=>
‡‡G I
d
‡‡J K
.
‡‡K L
IsActive
‡‡L T
)
‡‡T U
.
‡‡U V
ToListAsync
‡‡V a
(
‡‡a b
)
‡‡b c
;
‡‡c d
return
·· 
Ok
·· 
(
·· 
designations
·· &
)
··& '
;
··' (
}
‚‚ 
catch
„„ 
(
„„ 
	Exception
„„ 
ex
„„ 
)
„„  
{
‰‰ 
return
ÂÂ 

StatusCode
ÂÂ !
(
ÂÂ! "
$num
ÂÂ" %
,
ÂÂ% &
new
ÂÂ' *
{
ÂÂ+ ,
message
ÂÂ- 4
=
ÂÂ5 6
$str
ÂÂ7 U
,
ÂÂU V
details
ÂÂW ^
=
ÂÂ_ `
ex
ÂÂa c
.
ÂÂc d
Message
ÂÂd k
}
ÂÂl m
)
ÂÂm n
;
ÂÂn o
}
ÊÊ 
}
ÁÁ 	
[
ÈÈ 	
HttpGet
ÈÈ	 
(
ÈÈ 
$str
ÈÈ 
)
ÈÈ 
]
ÈÈ 
public
ÍÍ 
async
ÍÍ 
Task
ÍÍ 
<
ÍÍ 
ActionResult
ÍÍ &
<
ÍÍ& '
IEnumerable
ÍÍ' 2
<
ÍÍ2 3
HistoryItemDTO
ÍÍ3 A
>
ÍÍA B
>
ÍÍB C
>
ÍÍC D
GetAdminHistory
ÍÍE T
(
ÍÍT U
)
ÍÍU V
{
ÎÎ 	
try
ÏÏ 
{
ÌÌ 
var
ÓÓ 
adminIdClaim
ÓÓ  
=
ÓÓ! "
User
ÓÓ# '
.
ÓÓ' (
	FindFirst
ÓÓ( 1
(
ÓÓ1 2

ClaimTypes
ÓÓ2 <
.
ÓÓ< =
NameIdentifier
ÓÓ= K
)
ÓÓK L
;
ÓÓL M
if
ÔÔ 
(
ÔÔ 
adminIdClaim
ÔÔ  
==
ÔÔ! #
null
ÔÔ$ (
||
ÔÔ) +
!
ÔÔ, -
int
ÔÔ- 0
.
ÔÔ0 1
TryParse
ÔÔ1 9
(
ÔÔ9 :
adminIdClaim
ÔÔ: F
.
ÔÔF G
Value
ÔÔG L
,
ÔÔL M
out
ÔÔN Q
var
ÔÔR U
adminId
ÔÔV ]
)
ÔÔ] ^
)
ÔÔ^ _
{
 
return
ÒÒ 
Unauthorized
ÒÒ '
(
ÒÒ' (
)
ÒÒ( )
;
ÒÒ) *
}
ÚÚ 
var
ÙÙ 
history
ÙÙ 
=
ÙÙ 
await
ÙÙ #
_adminService
ÙÙ$ 1
.
ÙÙ1 2"
GetAdminHistoryAsync
ÙÙ2 F
(
ÙÙF G
adminId
ÙÙG N
)
ÙÙN O
;
ÙÙO P
return
ıı 
Ok
ıı 
(
ıı 
history
ıı !
)
ıı! "
;
ıı" #
}
ˆˆ 
catch
˜˜ 
(
˜˜ 
	Exception
˜˜ 
ex
˜˜ 
)
˜˜  
{
¯¯ 
return
˘˘ 

StatusCode
˘˘ !
(
˘˘! "
$num
˘˘" %
,
˘˘% &
new
˘˘' *
{
˘˘+ ,
message
˘˘- 4
=
˘˘5 6
$str
˘˘7 V
,
˘˘V W
details
˘˘X _
=
˘˘` a
ex
˘˘b d
.
˘˘d e
Message
˘˘e l
}
˘˘m n
)
˘˘n o
;
˘˘o p
}
˙˙ 
}
˚˚ 	
[
˝˝ 	
HttpGet
˝˝	 
(
˝˝ 
$str
˝˝ 
)
˝˝ 
]
˝˝ 
public
˛˛ 
async
˛˛ 
Task
˛˛ 
<
˛˛ 
ActionResult
˛˛ &
>
˛˛& '
GenerateReport
˛˛( 6
(
˛˛6 7
)
˛˛7 8
{
ˇˇ 	
try
ÄÄ 
{
ÅÅ 
var
ÇÇ 

reportData
ÇÇ 
=
ÇÇ  
await
ÇÇ! &
_adminService
ÇÇ' 4
.
ÇÇ4 5!
GenerateReportAsync
ÇÇ5 H
(
ÇÇH I
)
ÇÇI J
;
ÇÇJ K
return
ÉÉ 
File
ÉÉ 
(
ÉÉ 

reportData
ÉÉ &
,
ÉÉ& '
$str
ÉÉ( 4
,
ÉÉ4 5
$"
ÉÉ6 8
$str
ÉÉ8 C
{
ÉÉC D
DateTime
ÉÉD L
.
ÉÉL M
UtcNow
ÉÉM S
:
ÉÉS T
$str
ÉÉT ^
}
ÉÉ^ _
$str
ÉÉ_ c
"
ÉÉc d
)
ÉÉd e
;
ÉÉe f
}
ÑÑ 
catch
ÖÖ 
(
ÖÖ 
	Exception
ÖÖ 
ex
ÖÖ 
)
ÖÖ  
{
ÜÜ 
return
áá 

StatusCode
áá !
(
áá! "
$num
áá" %
,
áá% &
new
áá' *
{
áá+ ,
message
áá- 4
=
áá5 6
$str
áá7 R
,
ááR S
details
ááT [
=
áá\ ]
ex
áá^ `
.
áá` a
Message
ááa h
}
áái j
)
ááj k
;
áák l
}
àà 
}
ââ 	
[
ãã 	
HttpGet
ãã	 
(
ãã 
$str
ãã 
)
ãã 
]
ãã 
public
åå 
async
åå 
Task
åå 
<
åå 
ActionResult
åå &
>
åå& '
	ExportCSV
åå( 1
(
åå1 2
[
åå2 3
	FromQuery
åå3 <
]
åå< =
DateTime
åå> F
?
ååF G
	startDate
ååH Q
=
ååR S
null
ååT X
,
ååX Y
[
ååZ [
	FromQuery
åå[ d
]
ååd e
DateTime
ååf n
?
åån o
endDate
ååp w
=
ååx y
null
ååz ~
)
åå~ 
{
çç 	
try
éé 
{
èè 
var
êê 
csvData
êê 
=
êê 
await
êê #
_adminService
êê$ 1
.
êê1 2)
GenerateFilteredReportAsync
êê2 M
(
êêM N
	startDate
êêN W
,
êêW X
endDate
êêY `
)
êê` a
;
êêa b
var
ëë 
fileName
ëë 
=
ëë 
$"
ëë !
$str
ëë! ,
{
ëë, -
DateTime
ëë- 5
.
ëë5 6
UtcNow
ëë6 <
:
ëë< =
$str
ëë= P
}
ëëP Q
$str
ëëQ U
"
ëëU V
;
ëëV W
return
ìì 
File
ìì 
(
ìì 
csvData
ìì #
,
ìì# $
$str
ìì% /
,
ìì/ 0
fileName
ìì1 9
)
ìì9 :
;
ìì: ;
}
îî 
catch
ïï 
(
ïï 
	Exception
ïï 
ex
ïï 
)
ïï  
{
ññ 
return
óó 

StatusCode
óó !
(
óó! "
$num
óó" %
,
óó% &
new
óó' *
{
óó+ ,
message
óó- 4
=
óó5 6
$str
óó7 V
,
óóV W
details
óóX _
=
óó` a
ex
óób d
.
óód e
Message
óóe l
}
óóm n
)
óón o
;
óóo p
}
òò 
}
ôô 	
[
õõ 	
HttpGet
õõ	 
(
õõ 
$str
õõ (
)
õõ( )
]
õõ) *
public
úú 
async
úú 
Task
úú 
<
úú 
ActionResult
úú &
>
úú& '!
ExportObjectivesCSV
úú( ;
(
úú; <
[
úú< =
	FromQuery
úú= F
]
úúF G
DateTime
úúH P
?
úúP Q
	startDate
úúR [
=
úú\ ]
null
úú^ b
,
úúb c
[
úúd e
	FromQuery
úúe n
]
úún o
DateTime
úúp x
?
úúx y
endDateúúz Å
=úúÇ É
nullúúÑ à
)úúà â
{
ùù 	
try
ûû 
{
üü 
var
†† 

objectives
†† 
=
††  
await
††! &
_adminService
††' 4
.
††4 5#
GetAllObjectivesAsync
††5 J
(
††J K
)
††K L
;
††L M
if
¢¢ 
(
¢¢ 
	startDate
¢¢ 
.
¢¢ 
HasValue
¢¢ &
||
¢¢' )
endDate
¢¢* 1
.
¢¢1 2
HasValue
¢¢2 :
)
¢¢: ;
{
££ 

objectives
§§ 
=
§§  

objectives
§§! +
.
§§+ ,
Where
§§, 1
(
§§1 2
o
§§2 3
=>
§§4 6
(
•• 
!
•• 
	startDate
•• #
.
••# $
HasValue
••$ ,
||
••- /
DateTime
••0 8
.
••8 9
Parse
••9 >
(
••> ?
o
••? @
.
••@ A
	StartDate
••A J
.
••J K
ToString
••K S
(
••S T
)
••T U
)
••U V
>=
••W Y
	startDate
••Z c
.
••c d
Value
••d i
)
••i j
&&
••k m
(
¶¶ 
!
¶¶ 
endDate
¶¶ !
.
¶¶! "
HasValue
¶¶" *
||
¶¶+ -
DateTime
¶¶. 6
.
¶¶6 7
Parse
¶¶7 <
(
¶¶< =
o
¶¶= >
.
¶¶> ?
EndDate
¶¶? F
.
¶¶F G
ToString
¶¶G O
(
¶¶O P
)
¶¶P Q
)
¶¶Q R
<=
¶¶S U
endDate
¶¶V ]
.
¶¶] ^
Value
¶¶^ c
)
¶¶c d
)
ßß 
;
ßß 
}
®® 
var
™™ 
csv
™™ 
=
™™ 
new
™™ 
StringBuilder
™™ +
(
™™+ ,
)
™™, -
;
™™- .
csv
´´ 
.
´´ 

AppendLine
´´ 
(
´´ 
$str
´´ z
)
´´z {
;
´´{ |
foreach
≠≠ 
(
≠≠ 
var
≠≠ 
obj
≠≠  
in
≠≠! #

objectives
≠≠$ .
)
≠≠. /
{
ÆÆ 
csv
ØØ 
.
ØØ 

AppendLine
ØØ "
(
ØØ" #
$"
ØØ# %
{
ØØ% &
obj
ØØ& )
.
ØØ) *
ObjectiveId
ØØ* 5
}
ØØ5 6
$str
ØØ6 7
"
ØØ7 8
+
ØØ9 :
$"
∞∞" $
$str
∞∞$ &
{
∞∞& '
obj
∞∞' *
.
∞∞* +
Title
∞∞+ 0
}
∞∞0 1
$str
∞∞1 4
"
∞∞4 5
+
∞∞6 7
$"
±±" $
$str
±±$ &
{
±±& '
obj
±±' *
.
±±* +
Description
±±+ 6
}
±±6 7
$str
±±7 :
"
±±: ;
+
±±< =
$"
≤≤" $
$str
≤≤$ &
{
≤≤& '
obj
≤≤' *
.
≤≤* +
Priority
≤≤+ 3
}
≤≤3 4
$str
≤≤4 7
"
≤≤7 8
+
≤≤9 :
$"
≥≥" $
{
≥≥$ %
obj
≥≥% (
.
≥≥( )
	StartDate
≥≥) 2
:
≥≥2 3
$str
≥≥3 =
}
≥≥= >
$str
≥≥> ?
"
≥≥? @
+
≥≥A B
$"
¥¥" $
{
¥¥$ %
obj
¥¥% (
.
¥¥( )
EndDate
¥¥) 0
:
¥¥0 1
$str
¥¥1 ;
}
¥¥; <
$str
¥¥< =
"
¥¥= >
+
¥¥? @
$"
µµ" $
$str
µµ$ &
{
µµ& '
obj
µµ' *
.
µµ* +
	CreatedBy
µµ+ 4
}
µµ4 5
$str
µµ5 8
"
µµ8 9
+
µµ: ;
$"
∂∂" $
$str
∂∂$ &
{
∂∂& '
obj
∂∂' *
.
∂∂* +

AssignedTo
∂∂+ 5
}
∂∂5 6
$str
∂∂6 9
"
∂∂9 :
+
∂∂; <
$"
∑∑" $
{
∑∑$ %
obj
∑∑% (
.
∑∑( )
Status
∑∑) /
}
∑∑/ 0
"
∑∑0 1
)
∑∑1 2
;
∑∑2 3
foreach
ππ 
(
ππ 
var
ππ  
kr
ππ! #
in
ππ$ &
obj
ππ' *
.
ππ* +

KeyResults
ππ+ 5
)
ππ5 6
{
∫∫ 
csv
ªª 
.
ªª 

AppendLine
ªª &
(
ªª& '
$"
ªª' )
$str
ªª) *
"
ªª* +
+
ªª, -
$"
ºº& (
{
ºº( )
kr
ºº) +
.
ºº+ ,
KeyResultId
ºº, 7
}
ºº7 8
$str
ºº8 9
"
ºº9 :
+
ºº; <
$"
ΩΩ& (
$str
ΩΩ( *
{
ΩΩ* +
kr
ΩΩ+ -
.
ΩΩ- .
Title
ΩΩ. 3
}
ΩΩ3 4
$str
ΩΩ4 7
"
ΩΩ7 8
+
ΩΩ9 :
$"
ææ& (
{
ææ( )
kr
ææ) +
.
ææ+ ,

TargetType
ææ, 6
}
ææ6 7
$str
ææ7 8
"
ææ8 9
+
ææ: ;
$"
øø& (
{
øø( )
kr
øø) +
.
øø+ ,
TargetValue
øø, 7
}
øø7 8
$str
øø8 9
"
øø9 :
+
øø; <
$"
¿¿& (
{
¿¿( )
kr
¿¿) +
.
¿¿+ ,
CurrentValue
¿¿, 8
}
¿¿8 9
$str
¿¿9 :
"
¿¿: ;
+
¿¿< =
$"
¡¡& (
$str
¡¡( *
{
¡¡* +
kr
¡¡+ -
.
¡¡- .

AssignedTo
¡¡. 8
}
¡¡8 9
$str
¡¡9 <
"
¡¡< =
+
¡¡> ?
$"
¬¬& (
{
¬¬( )
kr
¬¬) +
.
¬¬+ ,
Status
¬¬, 2
}
¬¬2 3
"
¬¬3 4
)
¬¬4 5
;
¬¬5 6
}
√√ 
csv
ƒƒ 
.
ƒƒ 

AppendLine
ƒƒ "
(
ƒƒ" #
)
ƒƒ# $
;
ƒƒ$ %
}
≈≈ 
var
«« 
csvData
«« 
=
«« 
Encoding
«« &
.
««& '
UTF8
««' +
.
««+ ,
GetBytes
««, 4
(
««4 5
csv
««5 8
.
««8 9
ToString
««9 A
(
««A B
)
««B C
)
««C D
;
««D E
var
»» 
fileName
»» 
=
»» 
$"
»» !
$str
»»! 3
{
»»3 4
DateTime
»»4 <
.
»»< =
UtcNow
»»= C
:
»»C D
$str
»»D N
}
»»N O
$str
»»O S
"
»»S T
;
»»T U
return
   
File
   
(
   
csvData
   #
,
  # $
$str
  % /
,
  / 0
fileName
  1 9
)
  9 :
;
  : ;
}
ÀÀ 
catch
ÃÃ 
(
ÃÃ 
	Exception
ÃÃ 
ex
ÃÃ 
)
ÃÃ  
{
ÕÕ 
return
ŒŒ 

StatusCode
ŒŒ !
(
ŒŒ! "
$num
ŒŒ" %
,
ŒŒ% &
new
ŒŒ' *
{
ŒŒ+ ,
message
ŒŒ- 4
=
ŒŒ5 6
$str
ŒŒ7 T
,
ŒŒT U
details
ŒŒV ]
=
ŒŒ^ _
ex
ŒŒ` b
.
ŒŒb c
Message
ŒŒc j
}
ŒŒk l
)
ŒŒl m
;
ŒŒm n
}
œœ 
}
–– 	
[
““ 	
HttpGet
““	 
(
““ 
$str
““  
)
““  !
]
““! "
public
”” 
async
”” 
Task
”” 
<
”” 
ActionResult
”” &
<
””& '
TeamOverviewDTO
””' 6
>
””6 7
>
””7 8"
GetAdminTeamOverview
””9 M
(
””M N
)
””N O
{
‘‘ 	
try
’’ 
{
÷÷ 
var
◊◊ 
teamService
◊◊ 
=
◊◊  !
HttpContext
◊◊" -
.
◊◊- .
RequestServices
◊◊. =
.
◊◊= > 
GetRequiredService
◊◊> P
<
◊◊P Q$
ITeamManagementService
◊◊Q g
>
◊◊g h
(
◊◊h i
)
◊◊i j
;
◊◊j k
var
ÿÿ 
overview
ÿÿ 
=
ÿÿ 
await
ÿÿ $
teamService
ÿÿ% 0
.
ÿÿ0 1"
GetTeamOverviewAsync
ÿÿ1 E
(
ÿÿE F
)
ÿÿF G
;
ÿÿG H
return
ŸŸ 
Ok
ŸŸ 
(
ŸŸ 
overview
ŸŸ "
)
ŸŸ" #
;
ŸŸ# $
}
⁄⁄ 
catch
€€ 
(
€€ 
	Exception
€€ 
ex
€€ 
)
€€  
{
‹‹ 
return
›› 

StatusCode
›› !
(
››! "
$num
››" %
,
››% &
new
››' *
{
››+ ,
message
››- 4
=
››5 6
$str
››7 V
,
››V W
details
››X _
=
››` a
ex
››b d
.
››d e
Message
››e l
}
››m n
)
››n o
;
››o p
}
ﬁﬁ 
}
ﬂﬂ 	
[
·· 	
HttpGet
··	 
(
·· 
$str
·· /
)
··/ 0
]
··0 1
public
‚‚ 
async
‚‚ 
Task
‚‚ 
<
‚‚ 
ActionResult
‚‚ &
<
‚‚& '
IEnumerable
‚‚' 2
<
‚‚2 3
UserDTO
‚‚3 :
>
‚‚: ;
>
‚‚; <
>
‚‚< =+
GetPromotionEligibleEmployees
‚‚> [
(
‚‚[ \
)
‚‚\ ]
{
„„ 	
try
‰‰ 
{
ÂÂ 
var
ÊÊ 
users
ÊÊ 
=
ÊÊ 
await
ÊÊ !
_context
ÊÊ" *
.
ÊÊ* +
Users
ÊÊ+ 0
.
ÁÁ 
Include
ÁÁ 
(
ÁÁ 
u
ÁÁ 
=>
ÁÁ !
u
ÁÁ" #
.
ÁÁ# $

Department
ÁÁ$ .
)
ÁÁ. /
.
ËË 
Include
ËË 
(
ËË 
u
ËË 
=>
ËË !
u
ËË" #
.
ËË# $
Designation
ËË$ /
)
ËË/ 0
.
ÈÈ 
Where
ÈÈ 
(
ÈÈ 
u
ÈÈ 
=>
ÈÈ 
u
ÈÈ  !
.
ÈÈ! "
Role
ÈÈ" &
==
ÈÈ' )
Models
ÈÈ* 0
.
ÈÈ0 1
Role
ÈÈ1 5
.
ÈÈ5 6
Employee
ÈÈ6 >
&&
ÈÈ? A
u
ÈÈB C
.
ÈÈC D
IsActive
ÈÈD L
)
ÈÈL M
.
ÍÍ 
Select
ÍÍ 
(
ÍÍ 
u
ÍÍ 
=>
ÍÍ  
new
ÍÍ! $
UserDTO
ÍÍ% ,
{
ÎÎ 
UserId
ÏÏ 
=
ÏÏ  
u
ÏÏ! "
.
ÏÏ" #
UserId
ÏÏ# )
,
ÏÏ) *
FullName
ÌÌ  
=
ÌÌ! "
u
ÌÌ# $
.
ÌÌ$ %
FullName
ÌÌ% -
,
ÌÌ- .
Email
ÓÓ 
=
ÓÓ 
u
ÓÓ  !
.
ÓÓ! "
Email
ÓÓ" '
,
ÓÓ' (
Role
ÔÔ 
=
ÔÔ 
u
ÔÔ  
.
ÔÔ  !
Role
ÔÔ! %
.
ÔÔ% &
ToString
ÔÔ& .
(
ÔÔ. /
)
ÔÔ/ 0
,
ÔÔ0 1
DepartmentName
 &
=
' (
u
) *
.
* +

Department
+ 5
!=
6 8
null
9 =
?
> ?
u
@ A
.
A B

Department
B L
.
L M
Name
M Q
:
R S
null
T X
,
X Y
DesignationTitle
ÒÒ (
=
ÒÒ) *
u
ÒÒ+ ,
.
ÒÒ, -
Designation
ÒÒ- 8
!=
ÒÒ9 ;
null
ÒÒ< @
?
ÒÒA B
u
ÒÒC D
.
ÒÒD E
Designation
ÒÒE P
.
ÒÒP Q
Title
ÒÒQ V
:
ÒÒW X
null
ÒÒY ]
,
ÒÒ] ^
IsActive
ÚÚ  
=
ÚÚ! "
u
ÚÚ# $
.
ÚÚ$ %
IsActive
ÚÚ% -
,
ÚÚ- .
	CreatedAt
ÛÛ !
=
ÛÛ" #
u
ÛÛ$ %
.
ÛÛ% &
	CreatedAt
ÛÛ& /
}
ÙÙ 
)
ÙÙ 
.
ıı 
OrderBy
ıı 
(
ıı 
u
ıı 
=>
ıı !
u
ıı" #
.
ıı# $
FullName
ıı$ ,
)
ıı, -
.
ˆˆ 
ToListAsync
ˆˆ  
(
ˆˆ  !
)
ˆˆ! "
;
ˆˆ" #
return
¯¯ 
Ok
¯¯ 
(
¯¯ 
users
¯¯ 
)
¯¯  
;
¯¯  !
}
˘˘ 
catch
˙˙ 
(
˙˙ 
	Exception
˙˙ 
ex
˙˙ 
)
˙˙  
{
˚˚ 
return
¸¸ 

StatusCode
¸¸ !
(
¸¸! "
$num
¸¸" %
,
¸¸% &
new
¸¸' *
{
¸¸+ ,
message
¸¸- 4
=
¸¸5 6
$str
¸¸7 e
,
¸¸e f
details
¸¸g n
=
¸¸o p
ex
¸¸q s
.
¸¸s t
Message
¸¸t {
}
¸¸| }
)
¸¸} ~
;
¸¸~ 
}
˝˝ 
}
˛˛ 	
[
ÄÄ 	
HttpGet
ÄÄ	 
(
ÄÄ 
$str
ÄÄ -
)
ÄÄ- .
]
ÄÄ. /
public
ÅÅ 
async
ÅÅ 
Task
ÅÅ 
<
ÅÅ 
ActionResult
ÅÅ &
<
ÅÅ& '
IEnumerable
ÅÅ' 2
<
ÅÅ2 3
UserDTO
ÅÅ3 :
>
ÅÅ: ;
>
ÅÅ; <
>
ÅÅ< =)
GetDemotionEligibleManagers
ÅÅ> Y
(
ÅÅY Z
)
ÅÅZ [
{
ÇÇ 	
try
ÉÉ 
{
ÑÑ 
var
ÖÖ 
teamService
ÖÖ 
=
ÖÖ  !
HttpContext
ÖÖ" -
.
ÖÖ- .
RequestServices
ÖÖ. =
.
ÖÖ= > 
GetRequiredService
ÖÖ> P
<
ÖÖP Q$
ITeamManagementService
ÖÖQ g
>
ÖÖg h
(
ÖÖh i
)
ÖÖi j
;
ÖÖj k
var
áá 
managersWithTeams
áá %
=
áá& '
await
áá( -
teamService
áá. 9
.
áá9 :*
GetAllManagersWithTeamsAsync
áá: V
(
ááV W
)
ááW X
;
ááX Y
var
ââ 
eligibleManagers
ââ $
=
ââ% &
managersWithTeams
ââ' 8
.
ää 
Where
ää 
(
ää 
m
ää 
=>
ää 
m
ää  !
.
ää! "
TotalEmployees
ää" 0
==
ää1 3
$num
ää4 5
)
ää5 6
.
ãã 
Select
ãã 
(
ãã 
m
ãã 
=>
ãã  
new
ãã! $
UserDTO
ãã% ,
{
åå 
UserId
çç 
=
çç  
m
çç! "
.
çç" #
UserId
çç# )
,
çç) *
FullName
éé  
=
éé! "
m
éé# $
.
éé$ %
FullName
éé% -
,
éé- .
Email
èè 
=
èè 
m
èè  !
.
èè! "
Email
èè" '
,
èè' (
Role
êê 
=
êê 
$str
êê (
,
êê( )
DepartmentName
ëë &
=
ëë' (
m
ëë) *
.
ëë* +
DepartmentName
ëë+ 9
,
ëë9 :
DesignationTitle
íí (
=
íí) *
m
íí+ ,
.
íí, -
DesignationTitle
íí- =
,
íí= >
IsActive
ìì  
=
ìì! "
true
ìì# '
,
ìì' (
	CreatedAt
îî !
=
îî" #
m
îî$ %
.
îî% &#
PromotedToManagerDate
îî& ;
}
ïï 
)
ïï 
.
ññ 
OrderBy
ññ 
(
ññ 
u
ññ 
=>
ññ !
u
ññ" #
.
ññ# $
FullName
ññ$ ,
)
ññ, -
;
ññ- .
return
òò 
Ok
òò 
(
òò 
eligibleManagers
òò *
)
òò* +
;
òò+ ,
}
ôô 
catch
öö 
(
öö 
	Exception
öö 
ex
öö 
)
öö  
{
õõ 
return
úú 

StatusCode
úú !
(
úú! "
$num
úú" %
,
úú% &
new
úú' *
{
úú+ ,
message
úú- 4
=
úú5 6
$str
úú7 c
,
úúc d
details
úúe l
=
úúm n
ex
úúo q
.
úúq r
Message
úúr y
}
úúz {
)
úú{ |
;
úú| }
}
ùù 
}
ûû 	
[
†† 	
HttpPost
††	 
(
†† 
$str
†† %
)
††% &
]
††& '
public
°° 
async
°° 
Task
°° 
<
°° 
ActionResult
°° &
>
°°& '!
QuickAssignEmployee
°°( ;
(
°°; <
[
°°< =
FromBody
°°= E
]
°°E F
QuickAssignDTO
°°G U
quickAssignDto
°°V d
)
°°d e
{
¢¢ 	
if
££ 
(
££ 
!
££ 

ModelState
££ 
.
££ 
IsValid
££ #
)
££# $
return
§§ 

BadRequest
§§ !
(
§§! "

ModelState
§§" ,
)
§§, -
;
§§- .
try
¶¶ 
{
ßß 
var
®® 
adminIdClaim
®®  
=
®®! "
User
®®# '
.
®®' (
	FindFirst
®®( 1
(
®®1 2

ClaimTypes
®®2 <
.
®®< =
NameIdentifier
®®= K
)
®®K L
;
®®L M
if
©© 
(
©© 
adminIdClaim
©©  
==
©©! #
null
©©$ (
||
©©) +
!
©©, -
int
©©- 0
.
©©0 1
TryParse
©©1 9
(
©©9 :
adminIdClaim
©©: F
.
©©F G
Value
©©G L
,
©©L M
out
©©N Q
var
©©R U
adminId
©©V ]
)
©©] ^
)
©©^ _
return
™™ 
Unauthorized
™™ '
(
™™' (
)
™™( )
;
™™) *
var
¨¨ 
teamService
¨¨ 
=
¨¨  !
HttpContext
¨¨" -
.
¨¨- .
RequestServices
¨¨. =
.
¨¨= > 
GetRequiredService
¨¨> P
<
¨¨P Q$
ITeamManagementService
¨¨Q g
>
¨¨g h
(
¨¨h i
)
¨¨i j
;
¨¨j k
var
ÆÆ 
	assignDto
ÆÆ 
=
ÆÆ 
new
ÆÆ  #(
AssignEmployeeToManagerDTO
ÆÆ$ >
{
ØØ 
	ManagerId
∞∞ 
=
∞∞ 
quickAssignDto
∞∞  .
.
∞∞. /
	ManagerId
∞∞/ 8
,
∞∞8 9
EmployeeIds
±± 
=
±±  !
new
±±" %
List
±±& *
<
±±* +
int
±±+ .
>
±±. /
{
±±0 1
quickAssignDto
±±2 @
.
±±@ A

EmployeeId
±±A K
}
±±L M
,
±±M N
Notes
≤≤ 
=
≤≤ 
quickAssignDto
≤≤ *
.
≤≤* +
Notes
≤≤+ 0
}
≥≥ 
;
≥≥ 
var
µµ 
assignments
µµ 
=
µµ  !
await
µµ" '
teamService
µµ( 3
.
µµ3 4+
AssignEmployeesToManagerAsync
µµ4 Q
(
µµQ R
	assignDto
µµR [
,
µµ[ \
adminId
µµ] d
)
µµd e
;
µµe f
return
∑∑ 
Ok
∑∑ 
(
∑∑ 
new
∑∑ 
{
∑∑ 
message
∑∑  '
=
∑∑( )
$str
∑∑* J
,
∑∑J K

assignment
∑∑L V
=
∑∑W X
assignments
∑∑Y d
.
∑∑d e
First
∑∑e j
(
∑∑j k
)
∑∑k l
}
∑∑m n
)
∑∑n o
;
∑∑o p
}
∏∏ 
catch
ππ 
(
ππ 
ArgumentException
ππ $
ex
ππ% '
)
ππ' (
{
∫∫ 
return
ªª 

BadRequest
ªª !
(
ªª! "
new
ªª" %
{
ªª& '
message
ªª( /
=
ªª0 1
ex
ªª2 4
.
ªª4 5
Message
ªª5 <
}
ªª= >
)
ªª> ?
;
ªª? @
}
ºº 
catch
ΩΩ 
(
ΩΩ 
	Exception
ΩΩ 
ex
ΩΩ 
)
ΩΩ  
{
ææ 
return
øø 

StatusCode
øø !
(
øø! "
$num
øø" %
,
øø% &
new
øø' *
{
øø+ ,
message
øø- 4
=
øø5 6
$str
øø7 R
,
øøR S
details
øøT [
=
øø\ ]
ex
øø^ `
.
øø` a
Message
øøa h
}
øøi j
)
øøj k
;
øøk l
}
¿¿ 
}
¡¡ 	
[
√√ 	
HttpGet
√√	 
(
√√ 
$str
√√ "
)
√√" #
]
√√# $
public
ƒƒ 
async
ƒƒ 
Task
ƒƒ 
<
ƒƒ 
ActionResult
ƒƒ &
<
ƒƒ& '
TeamStatisticsDTO
ƒƒ' 8
>
ƒƒ8 9
>
ƒƒ9 :
GetTeamStatistics
ƒƒ; L
(
ƒƒL M
)
ƒƒM N
{
≈≈ 	
try
∆∆ 
{
«« 
var
»» 
teamService
»» 
=
»»  !
HttpContext
»»" -
.
»»- .
RequestServices
»». =
.
»»= > 
GetRequiredService
»»> P
<
»»P Q$
ITeamManagementService
»»Q g
>
»»g h
(
»»h i
)
»»i j
;
»»j k
var
…… 
overview
…… 
=
…… 
await
…… $
teamService
……% 0
.
……0 1"
GetTeamOverviewAsync
……1 E
(
……E F
)
……F G
;
……G H
var
ÀÀ 

statistics
ÀÀ 
=
ÀÀ  
new
ÀÀ! $
TeamStatisticsDTO
ÀÀ% 6
{
ÃÃ 
TotalManagers
ÕÕ !
=
ÕÕ" #
overview
ÕÕ$ ,
.
ÕÕ, -
TotalManagers
ÕÕ- :
,
ÕÕ: ;
TotalEmployees
ŒŒ "
=
ŒŒ# $
overview
ŒŒ% -
.
ŒŒ- .
TotalEmployees
ŒŒ. <
,
ŒŒ< =!
UnassignedEmployees
œœ '
=
œœ( )
overview
œœ* 2
.
œœ2 3!
UnassignedEmployees
œœ3 F
,
œœF G
AssignedEmployees
–– %
=
––& '
overview
––( 0
.
––0 1
TotalEmployees
––1 ?
-
––@ A
overview
––B J
.
––J K!
UnassignedEmployees
––K ^
,
––^ _
AverageTeamSize
—— #
=
——$ %
overview
——& .
.
——. /
TotalManagers
——/ <
>
——= >
$num
——? @
?
——A B
(
““ 
double
““ 
)
““  
(
““  !
overview
““! )
.
““) *
TotalEmployees
““* 8
-
““9 :
overview
““; C
.
““C D!
UnassignedEmployees
““D W
)
““W X
/
““Y Z
overview
““[ c
.
““c d
TotalManagers
““d q
:
““r s
$num
““t u
,
““u v
LargestTeamSize
”” #
=
””$ %
overview
””& .
.
””. /
Managers
””/ 7
.
””7 8
Any
””8 ;
(
””; <
)
””< =
?
””> ?
overview
””@ H
.
””H I
Managers
””I Q
.
””Q R
Max
””R U
(
””U V
m
””V W
=>
””X Z
m
””[ \
.
””\ ]
TotalEmployees
””] k
)
””k l
:
””m n
$num
””o p
,
””p q 
ManagersWithNoTeam
‘‘ &
=
‘‘' (
overview
‘‘) 1
.
‘‘1 2
Managers
‘‘2 :
.
‘‘: ;
Count
‘‘; @
(
‘‘@ A
m
‘‘A B
=>
‘‘C E
m
‘‘F G
.
‘‘G H
TotalEmployees
‘‘H V
==
‘‘W Y
$num
‘‘Z [
)
‘‘[ \
,
‘‘\ ]
ManagersWithTeams
’’ %
=
’’& '
overview
’’( 0
.
’’0 1
Managers
’’1 9
.
’’9 :
Count
’’: ?
(
’’? @
m
’’@ A
=>
’’B D
m
’’E F
.
’’F G
TotalEmployees
’’G U
>
’’V W
$num
’’X Y
)
’’Y Z
}
÷÷ 
;
÷÷ 
return
ÿÿ 
Ok
ÿÿ 
(
ÿÿ 

statistics
ÿÿ $
)
ÿÿ$ %
;
ÿÿ% &
}
ŸŸ 
catch
⁄⁄ 
(
⁄⁄ 
	Exception
⁄⁄ 
ex
⁄⁄ 
)
⁄⁄  
{
€€ 
return
‹‹ 

StatusCode
‹‹ !
(
‹‹! "
$num
‹‹" %
,
‹‹% &
new
‹‹' *
{
‹‹+ ,
message
‹‹- 4
=
‹‹5 6
$str
‹‹7 X
,
‹‹X Y
details
‹‹Z a
=
‹‹b c
ex
‹‹d f
.
‹‹f g
Message
‹‹g n
}
‹‹o p
)
‹‹p q
;
‹‹q r
}
›› 
}
ﬁﬁ 	
[
‡‡ 	
HttpGet
‡‡	 
(
‡‡ 
$str
‡‡ $
)
‡‡$ %
]
‡‡% &
public
·· 
async
·· 
Task
·· 
<
·· 
ActionResult
·· &
<
··& '
IEnumerable
··' 2
<
··2 3
ObjectiveDTO
··3 ?
>
··? @
>
··@ A
>
··A B#
GetFilteredObjectives
··C X
(
··X Y
[
‚‚ 
	FromQuery
‚‚ 
]
‚‚ 
DateTime
‚‚  
?
‚‚  !
	startDate
‚‚" +
=
‚‚, -
null
‚‚. 2
,
‚‚2 3
[
„„ 
	FromQuery
„„ 
]
„„ 
DateTime
„„  
?
„„  !
endDate
„„" )
=
„„* +
null
„„, 0
,
„„0 1
[
‰‰ 
	FromQuery
‰‰ 
]
‰‰ 
string
‰‰ 
?
‰‰ 
searchTitle
‰‰  +
=
‰‰, -
null
‰‰. 2
,
‰‰2 3
[
ÂÂ 
	FromQuery
ÂÂ 
]
ÂÂ 
string
ÂÂ 
?
ÂÂ 
status
ÂÂ  &
=
ÂÂ' (
null
ÂÂ) -
,
ÂÂ- .
[
ÊÊ 
	FromQuery
ÊÊ 
]
ÊÊ 
int
ÊÊ 
page
ÊÊ  
=
ÊÊ! "
$num
ÊÊ# $
,
ÊÊ$ %
[
ÁÁ 
	FromQuery
ÁÁ 
]
ÁÁ 
int
ÁÁ 
pageSize
ÁÁ $
=
ÁÁ% &
$num
ÁÁ' )
)
ÁÁ) *
{
ËË 	
try
ÈÈ 
{
ÍÍ 
if
ÎÎ 
(
ÎÎ 
	startDate
ÎÎ 
.
ÎÎ 
HasValue
ÎÎ &
&&
ÎÎ' )
endDate
ÎÎ* 1
.
ÎÎ1 2
HasValue
ÎÎ2 :
&&
ÎÎ; =
	startDate
ÎÎ> G
>
ÎÎH I
endDate
ÎÎJ Q
)
ÎÎQ R
{
ÏÏ 
return
ÌÌ 

BadRequest
ÌÌ %
(
ÌÌ% &
new
ÌÌ& )
{
ÌÌ* +
message
ÌÌ, 3
=
ÌÌ4 5
$str
ÌÌ6 a
}
ÌÌb c
)
ÌÌc d
;
ÌÌd e
}
ÓÓ 
if
 
(
 
page
 
<
 
$num
 
)
 
page
 "
=
# $
$num
% &
;
& '
if
ÒÒ 
(
ÒÒ 
pageSize
ÒÒ 
<
ÒÒ 
$num
ÒÒ  
||
ÒÒ! #
pageSize
ÒÒ$ ,
>
ÒÒ- .
$num
ÒÒ/ 2
)
ÒÒ2 3
pageSize
ÒÒ4 <
=
ÒÒ= >
$num
ÒÒ? A
;
ÒÒA B
var
ÛÛ 

objectives
ÛÛ 
=
ÛÛ  
await
ÛÛ! &
_adminService
ÛÛ' 4
.
ÛÛ4 5(
GetFilteredObjectivesAsync
ÛÛ5 O
(
ÛÛO P
	startDate
ÙÙ 
,
ÙÙ 
endDate
ÙÙ &
,
ÙÙ& '
searchTitle
ÙÙ( 3
,
ÙÙ3 4
status
ÙÙ5 ;
,
ÙÙ; <
page
ÙÙ= A
,
ÙÙA B
pageSize
ÙÙC K
)
ÙÙK L
;
ÙÙL M
var
ˆˆ 

totalCount
ˆˆ 
=
ˆˆ  
await
ˆˆ! &
_adminService
ˆˆ' 4
.
ˆˆ4 5-
GetFilteredObjectivesCountAsync
ˆˆ5 T
(
ˆˆT U
	startDate
˜˜ 
,
˜˜ 
endDate
˜˜ &
,
˜˜& '
searchTitle
˜˜( 3
,
˜˜3 4
status
˜˜5 ;
)
˜˜; <
;
˜˜< =
var
˘˘ 
response
˘˘ 
=
˘˘ 
new
˘˘ "
{
˙˙ 

objectives
˚˚ 
=
˚˚  

objectives
˚˚! +
,
˚˚+ ,

totalCount
¸¸ 
=
¸¸  

totalCount
¸¸! +
,
¸¸+ ,
currentPage
˝˝ 
=
˝˝  !
page
˝˝" &
,
˝˝& '
pageSize
˛˛ 
=
˛˛ 
pageSize
˛˛ '
,
˛˛' (

totalPages
ˇˇ 
=
ˇˇ  
(
ˇˇ! "
int
ˇˇ" %
)
ˇˇ% &
Math
ˇˇ& *
.
ˇˇ* +
Ceiling
ˇˇ+ 2
(
ˇˇ2 3
(
ˇˇ3 4
double
ˇˇ4 :
)
ˇˇ: ;

totalCount
ˇˇ; E
/
ˇˇF G
pageSize
ˇˇH P
)
ˇˇP Q
}
ÄÄ 
;
ÄÄ 
return
ÇÇ 
Ok
ÇÇ 
(
ÇÇ 
response
ÇÇ "
)
ÇÇ" #
;
ÇÇ# $
}
ÉÉ 
catch
ÑÑ 
(
ÑÑ 
	Exception
ÑÑ 
ex
ÑÑ 
)
ÑÑ  
{
ÖÖ 
return
ÜÜ 

StatusCode
ÜÜ !
(
ÜÜ! "
$num
ÜÜ" %
,
ÜÜ% &
new
ÜÜ' *
{
ÜÜ+ ,
message
ÜÜ- 4
=
ÜÜ5 6
$str
ÜÜ7 \
,
ÜÜ\ ]
details
ÜÜ^ e
=
ÜÜf g
ex
ÜÜh j
.
ÜÜj k
Message
ÜÜk r
}
ÜÜs t
)
ÜÜt u
;
ÜÜu v
}
áá 
}
àà 	
[
èè 	
HttpGet
èè	 
(
èè 
$str
èè 8
)
èè8 9
]
èè9 :
public
êê 
async
êê 
Task
êê 
<
êê 
ActionResult
êê &
<
êê& '
IEnumerable
êê' 2
<
êê2 3
ObjectiveDTO
êê3 ?
>
êê? @
>
êê@ A
>
êêA B3
%GetObjectivesPendingManagerCompletion
êêC h
(
êêh i
)
êêi j
{
ëë 	
try
íí 
{
ìì 
var
îî 
pendingObjectives
îî %
=
îî& '
await
îî( -
_adminService
îî. ;
.
îî; <@
2GetObjectivesPendingManagerCompletionApprovalAsync
îî< n
(
îîn o
)
îîo p
;
îîp q
return
ïï 
Ok
ïï 
(
ïï 
pendingObjectives
ïï +
)
ïï+ ,
;
ïï, -
}
ññ 
catch
óó 
(
óó 
	Exception
óó 
ex
óó 
)
óó  
{
òò 
return
ôô 

StatusCode
ôô !
(
ôô! "
$num
ôô" %
,
ôô% &
new
ôô' *
{
ôô+ ,
message
ôô- 4
=
ôô5 6
$str
ôô7 w
,
ôôw x
detailsôôy Ä
=ôôÅ Ç
exôôÉ Ö
.ôôÖ Ü
MessageôôÜ ç
}ôôé è
)ôôè ê
;ôôê ë
}
öö 
}
õõ 	
[
†† 	
HttpPost
††	 
(
†† 
$str
†† ?
)
††? @
]
††@ A
public
°° 
async
°° 
Task
°° 
<
°° 
ActionResult
°° &
>
°°& '/
!ApproveManagerObjectiveCompletion
°°( I
(
°°I J
int
°°J M
objectiveId
°°N Y
,
°°Y Z
[
°°[ \
FromBody
°°\ d
]
°°d e"
ObjectiveApprovalDTO
°°f z
approvalDto°°{ Ü
)°°Ü á
{
¢¢ 	
if
££ 
(
££ 
objectiveId
££ 
<=
££ 
$num
££  
)
££  !
return
§§ 

BadRequest
§§ !
(
§§! "
new
§§" %
{
§§& '
message
§§( /
=
§§0 1
$str
§§2 S
}
§§T U
)
§§U V
;
§§V W
if
¶¶ 
(
¶¶ 
!
¶¶ 

ModelState
¶¶ 
.
¶¶ 
IsValid
¶¶ #
)
¶¶# $
return
ßß 

BadRequest
ßß !
(
ßß! "

ModelState
ßß" ,
)
ßß, -
;
ßß- .
try
©© 
{
™™ 
var
´´ 
adminIdClaim
´´  
=
´´! "
User
´´# '
.
´´' (
	FindFirst
´´( 1
(
´´1 2

ClaimTypes
´´2 <
.
´´< =
NameIdentifier
´´= K
)
´´K L
;
´´L M
if
¨¨ 
(
¨¨ 
adminIdClaim
¨¨  
==
¨¨! #
null
¨¨$ (
||
¨¨) +
!
¨¨, -
int
¨¨- 0
.
¨¨0 1
TryParse
¨¨1 9
(
¨¨9 :
adminIdClaim
¨¨: F
.
¨¨F G
Value
¨¨G L
,
¨¨L M
out
¨¨N Q
var
¨¨R U
adminId
¨¨V ]
)
¨¨] ^
)
¨¨^ _
{
≠≠ 
return
ÆÆ 
Unauthorized
ÆÆ '
(
ÆÆ' (
)
ÆÆ( )
;
ÆÆ) *
}
ØØ 
var
±± 
result
±± 
=
±± 
await
±± "
_adminService
±±# 0
.
±±0 14
&ApproveManagerObjectiveCompletionAsync
±±1 W
(
±±W X
objectiveId
≤≤ 
,
≤≤  
adminId
≤≤! (
,
≤≤( )
approvalDto
≤≤* 5
.
≤≤5 6

IsApproved
≤≤6 @
,
≤≤@ A
approvalDto
≤≤B M
.
≤≤M N
ApprovalNotes
≤≤N [
)
≤≤[ \
;
≤≤\ ]
if
¥¥ 
(
¥¥ 
result
¥¥ 
)
¥¥ 
{
µµ 
var
∂∂ 
action
∂∂ 
=
∂∂  
approvalDto
∂∂! ,
.
∂∂, -

IsApproved
∂∂- 7
?
∂∂8 9
$str
∂∂: D
:
∂∂E F
$str
∂∂G Q
;
∂∂Q R
return
∑∑ 
Ok
∑∑ 
(
∑∑ 
new
∑∑ !
{
∑∑" #
message
∏∏ 
=
∏∏  !
$"
∏∏" $
$str
∏∏$ A
{
∏∏A B
action
∏∏B H
}
∏∏H I
$str
∏∏I V
"
∏∏V W
,
∏∏W X
objectiveId
ππ #
=
ππ$ %
objectiveId
ππ& 1
,
ππ1 2
approved
∫∫  
=
∫∫! "
approvalDto
∫∫# .
.
∫∫. /

IsApproved
∫∫/ 9
}
ªª 
)
ªª 
;
ªª 
}
ºº 
return
ææ 

BadRequest
ææ !
(
ææ! "
new
ææ" %
{
ææ& '
message
ææ( /
=
ææ0 1
$str
ææ2 c
}
ææd e
)
ææe f
;
ææf g
}
øø 
catch
¿¿ 
(
¿¿ 
ArgumentException
¿¿ $
ex
¿¿% '
)
¿¿' (
{
¡¡ 
return
¬¬ 

BadRequest
¬¬ !
(
¬¬! "
new
¬¬" %
{
¬¬& '
message
¬¬( /
=
¬¬0 1
ex
¬¬2 4
.
¬¬4 5
Message
¬¬5 <
}
¬¬= >
)
¬¬> ?
;
¬¬? @
}
√√ 
catch
ƒƒ 
(
ƒƒ '
InvalidOperationException
ƒƒ ,
ex
ƒƒ- /
)
ƒƒ/ 0
{
≈≈ 
return
∆∆ 

BadRequest
∆∆ !
(
∆∆! "
new
∆∆" %
{
∆∆& '
message
∆∆( /
=
∆∆0 1
ex
∆∆2 4
.
∆∆4 5
Message
∆∆5 <
}
∆∆= >
)
∆∆> ?
;
∆∆? @
}
«« 
catch
»» 
(
»» 
	Exception
»» 
ex
»» 
)
»»  
{
…… 
return
   

StatusCode
   !
(
  ! "
$num
  " %
,
  % &
new
  ' *
{
  + ,
message
  - 4
=
  5 6
$str
  7 h
,
  h i
details
  j q
=
  r s
ex
  t v
.
  v w
Message
  w ~
}   Ä
)  Ä Å
;  Å Ç
}
ÀÀ 
}
ÃÃ 	
[
—— 	
HttpGet
——	 
(
—— 
$str
—— '
)
——' (
]
——( )
public
““ 
async
““ 
Task
““ 
<
““ 
ActionResult
““ &
<
““& '
IEnumerable
““' 2
<
““2 3
ObjectiveDTO
““3 ?
>
““? @
>
““@ A
>
““A B$
GetCompletedObjectives
““C Y
(
““Y Z
)
““Z [
{
”” 	
try
‘‘ 
{
’’ 
var
÷÷ 
adminIdClaim
÷÷  
=
÷÷! "
User
÷÷# '
.
÷÷' (
	FindFirst
÷÷( 1
(
÷÷1 2

ClaimTypes
÷÷2 <
.
÷÷< =
NameIdentifier
÷÷= K
)
÷÷K L
;
÷÷L M
if
◊◊ 
(
◊◊ 
adminIdClaim
◊◊  
==
◊◊! #
null
◊◊$ (
||
◊◊) +
!
◊◊, -
int
◊◊- 0
.
◊◊0 1
TryParse
◊◊1 9
(
◊◊9 :
adminIdClaim
◊◊: F
.
◊◊F G
Value
◊◊G L
,
◊◊L M
out
◊◊N Q
var
◊◊R U
adminId
◊◊V ]
)
◊◊] ^
)
◊◊^ _
{
ÿÿ 
return
ŸŸ 
Unauthorized
ŸŸ '
(
ŸŸ' (
)
ŸŸ( )
;
ŸŸ) *
}
⁄⁄ 
var
‹‹ !
completedObjectives
‹‹ '
=
‹‹( )
await
‹‹* /
_adminService
‹‹0 =
.
‹‹= >1
#GetCompletedObjectivesForAdminAsync
‹‹> a
(
‹‹a b
adminId
‹‹b i
)
‹‹i j
;
‹‹j k
return
›› 
Ok
›› 
(
›› !
completedObjectives
›› -
)
››- .
;
››. /
}
ﬁﬁ 
catch
ﬂﬂ 
(
ﬂﬂ 
	Exception
ﬂﬂ 
ex
ﬂﬂ 
)
ﬂﬂ  
{
‡‡ 
return
·· 

StatusCode
·· !
(
··! "
$num
··" %
,
··% &
new
··' *
{
··+ ,
message
··- 4
=
··5 6
$str
··7 ]
,
··] ^
details
··_ f
=
··g h
ex
··i k
.
··k l
Message
··l s
}
··t u
)
··u v
;
··v w
}
‚‚ 
}
„„ 	
[
ÍÍ 	
HttpPost
ÍÍ	 
(
ÍÍ 
$str
ÍÍ K
)
ÍÍK L
]
ÍÍL M
public
ÎÎ 
async
ÎÎ 
Task
ÎÎ 
<
ÎÎ 
ActionResult
ÎÎ &
>
ÎÎ& '-
ApproveProgressUpdateWithImpact
ÎÎ( G
(
ÎÎG H
int
ÎÎH K
progressUpdateId
ÎÎL \
,
ÎÎ\ ]
[
ÎÎ^ _
FromBody
ÎÎ_ g
]
ÎÎg h'
ApproveProgressUpdateDTOÎÎi Å

approveDtoÎÎÇ å
)ÎÎå ç
{
ÏÏ 	
if
ÌÌ 
(
ÌÌ 
progressUpdateId
ÌÌ  
<=
ÌÌ! #
$num
ÌÌ$ %
)
ÌÌ% &
return
ÓÓ 

BadRequest
ÓÓ !
(
ÓÓ! "
new
ÓÓ" %
{
ÓÓ& '
message
ÓÓ( /
=
ÓÓ0 1
$str
ÓÓ2 Y
}
ÓÓZ [
)
ÓÓ[ \
;
ÓÓ\ ]
if
 
(
 
!
 

ModelState
 
.
 
IsValid
 #
)
# $
return
ÒÒ 

BadRequest
ÒÒ !
(
ÒÒ! "

ModelState
ÒÒ" ,
)
ÒÒ, -
;
ÒÒ- .
try
ÛÛ 
{
ÙÙ 
var
ıı 
adminIdClaim
ıı  
=
ıı! "
User
ıı# '
.
ıı' (
	FindFirst
ıı( 1
(
ıı1 2

ClaimTypes
ıı2 <
.
ıı< =
NameIdentifier
ıı= K
)
ııK L
;
ııL M
if
ˆˆ 
(
ˆˆ 
adminIdClaim
ˆˆ  
==
ˆˆ! #
null
ˆˆ$ (
||
ˆˆ) +
!
ˆˆ, -
int
ˆˆ- 0
.
ˆˆ0 1
TryParse
ˆˆ1 9
(
ˆˆ9 :
adminIdClaim
ˆˆ: F
.
ˆˆF G
Value
ˆˆG L
,
ˆˆL M
out
ˆˆN Q
var
ˆˆR U
adminId
ˆˆV ]
)
ˆˆ] ^
)
ˆˆ^ _
{
˜˜ 
return
¯¯ 
Unauthorized
¯¯ '
(
¯¯' (
)
¯¯( )
;
¯¯) *
}
˘˘ 
var
˚˚ 
result
˚˚ 
=
˚˚ 
await
˚˚ "
_adminService
˚˚# 0
.
˚˚0 1;
-ApproveProgressUpdateWithObjectiveImpactAsync
˚˚1 ^
(
˚˚^ _
progressUpdateId
¸¸ $
,
¸¸$ %
adminId
¸¸& -
,
¸¸- .

approveDto
¸¸/ 9
.
¸¸9 :
Comments
¸¸: B
)
¸¸B C
;
¸¸C D
if
˛˛ 
(
˛˛ 
result
˛˛ 
)
˛˛ 
{
ˇˇ 
return
ÄÄ 
Ok
ÄÄ 
(
ÄÄ 
new
ÄÄ !
{
ÄÄ" #
message
ÅÅ 
=
ÅÅ  !
$str
ÅÅ" h
,
ÅÅh i
progressUpdateId
ÇÇ (
=
ÇÇ) *
progressUpdateId
ÇÇ+ ;
}
ÉÉ 
)
ÉÉ 
;
ÉÉ 
}
ÑÑ 
return
ÜÜ 

BadRequest
ÜÜ !
(
ÜÜ! "
new
ÜÜ" %
{
ÜÜ& '
message
ÜÜ( /
=
ÜÜ0 1
$str
ÜÜ2 U
}
ÜÜV W
)
ÜÜW X
;
ÜÜX Y
}
áá 
catch
àà 
(
àà 
ArgumentException
àà $
ex
àà% '
)
àà' (
{
ââ 
return
ää 

BadRequest
ää !
(
ää! "
new
ää" %
{
ää& '
message
ää( /
=
ää0 1
ex
ää2 4
.
ää4 5
Message
ää5 <
}
ää= >
)
ää> ?
;
ää? @
}
ãã 
catch
åå 
(
åå '
InvalidOperationException
åå ,
ex
åå- /
)
åå/ 0
{
çç 
return
éé 

BadRequest
éé !
(
éé! "
new
éé" %
{
éé& '
message
éé( /
=
éé0 1
ex
éé2 4
.
éé4 5
Message
éé5 <
}
éé= >
)
éé> ?
;
éé? @
}
èè 
catch
êê 
(
êê 
	Exception
êê 
ex
êê 
)
êê  
{
ëë 
return
íí 

StatusCode
íí !
(
íí! "
$num
íí" %
,
íí% &
new
íí' *
{
íí+ ,
message
íí- 4
=
íí5 6
$str
íí7 Z
,
ííZ [
details
íí\ c
=
ííd e
ex
ííf h
.
ííh i
Message
ííi p
}
ííq r
)
íír s
;
íís t
}
ìì 
}
îî 	
[
ôô 	
HttpGet
ôô	 
(
ôô 
$str
ôô 9
)
ôô9 :
]
ôô: ;
public
öö 
async
öö 
Task
öö 
<
öö 
ActionResult
öö &
<
öö& '
IEnumerable
öö' 2
<
öö2 3
ObjectiveDTO
öö3 ?
>
öö? @
>
öö@ A
>
ööA B4
&GetObjectivesRequiringProgressApproval
ööC i
(
ööi j
)
ööj k
{
õõ 	
try
úú 
{
ùù 
var
ûû 
adminIdClaim
ûû  
=
ûû! "
User
ûû# '
.
ûû' (
	FindFirst
ûû( 1
(
ûû1 2

ClaimTypes
ûû2 <
.
ûû< =
NameIdentifier
ûû= K
)
ûûK L
;
ûûL M
if
üü 
(
üü 
adminIdClaim
üü  
==
üü! #
null
üü$ (
||
üü) +
!
üü, -
int
üü- 0
.
üü0 1
TryParse
üü1 9
(
üü9 :
adminIdClaim
üü: F
.
üüF G
Value
üüG L
,
üüL M
out
üüN Q
var
üüR U
adminId
üüV ]
)
üü] ^
)
üü^ _
{
†† 
return
°° 
Unauthorized
°° '
(
°°' (
)
°°( )
;
°°) *
}
¢¢ 
var
§§ 

objectives
§§ 
=
§§  
await
§§! &
_adminService
§§' 4
.
§§4 5>
0GetObjectivesRequiringAdminProgressApprovalAsync
§§5 e
(
§§e f
adminId
§§f m
)
§§m n
;
§§n o
return
•• 
Ok
•• 
(
•• 

objectives
•• $
)
••$ %
;
••% &
}
¶¶ 
catch
ßß 
(
ßß 
	Exception
ßß 
ex
ßß 
)
ßß  
{
®® 
return
©© 

StatusCode
©© !
(
©©! "
$num
©©" %
,
©©% &
new
©©' *
{
©©+ ,
message
©©- 4
=
©©5 6
$str
©©7 o
,
©©o p
details
©©q x
=
©©y z
ex
©©{ }
.
©©} ~
Message©©~ Ö
}©©Ü á
)©©á à
;©©à â
}
™™ 
}
´´ 	
}
¨¨ 
public
ØØ 

class
ØØ &
ApproveProgressUpdateDTO
ØØ )
{
∞∞ 
public
±± 
string
±± 
?
±± 
Comments
±± 
{
±±  !
get
±±" %
;
±±% &
set
±±' *
;
±±* +
}
±±, -
}
≤≤ 
}≥≥ 