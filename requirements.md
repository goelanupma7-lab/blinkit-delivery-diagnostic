                                Blinkit Delivery Diagnostic Project

##

 1. Stakeholder Grid

STAKEHOLDER                              INTEREST        INFLUENCE           QUADRANT                             ACTION
Regional operation director           High                  High                  Manage closely             Review weekly findings                                                                                                                                                       and make operational                                                                                                                                                                 decisions 

Dark store managers                       High                   High                 Manage closely                Share cluster level                                                                                                                                                                     performance

Rider fleet lead                                High                   High                 Manage closely              Share rider allocation                                                                                                                                                                 findings 

Finance team                                   Low                    High                  Keep satisfied                 Share staffing cost                                                                                                                                                                      implications 

Data team                                        High                   Low                    Keep informed              Coordinate data                                                                                                                                                                         validation

Category team                                 Low                     Low                    Monitor                           Share relevant                                                                                                                                                                     category findings 

** OFFICIAL NUMBER OWNERSHIP**

~KPI TARGET OWNER : Regional Operational Director 
~DATA ACCURACY AND CACULATION  RESONSIBILITY : Data Team
~DELIVERY TIME OPERATIONAL RESPONSIBILITY : Rider Fleet Lead 

2. QUESTIONS AND PLAYBACK 

ORIGINAL QUESTION                         IMPROVED QUESTION                                          WHY ORIGINAL QUESTION                                                                                                                                                             WAS POOR

Do you want a bar chart             How would you like to compare delivery               It assumes the chat type before
 or a line chart?                          compliance across clusters and hour bands?               understanding the decision

Should it be real time ?           How frequenty do you need updated information         It focuses on tech features
                                                          to make operational decisions?                              instead of the buisness need

Do you need every late             What level  of order value detail would help you         It assumes all individual 
order listed?                                      identify the reasons behind poor delivery                  records are necessary
                                                                         performance?

~~PLAYBACK~~

The regional operational director needs a weekly diagnostic view of delivery performance across dark store cluster, store bands and product categories. She wants to identify three worst performing segments and understand where additional riders or staff are required. She does not need the real time monitoring or a list of every late order. The make objective is to make informed operational decisions and achieve at least 80% delivery compliance in every cluster and hour band. 

3.  ASK - NEED - BUILD

   ASK                                                                     NEED                                                           BUILD

Real time dashboard of                    Weekly performance overview                      Weekly compliance dashboard
every late order                                                                                                                       specification

Information about late                    Identify worst performing segments                Lowest performing segment 
order                                                                                                                                            analysis

Add riders everywhere                    Identify which clusters and hours need                  Cluster and hour band 
                                                                               more riders                                                 comparison

Understand delivery                       Compare performance across categories              Product category breakdown
performance

~~NEED STATEMENT~~

The regional operational director needs to review delivery compliance of dark store cluster and hour band weekly so that she can identify underperforming areas and makeszwaQ informed staffing and rider-allocation decisions.

4.  KPI DEFINATION
 
KPI NAME : Sub -10-Minute compliance 
DEFINITION : Percentage of delivered orders completed within 10 min of the order
QUESTION ANSWERED : What percentage of delivered orders arrive within 10 minutes?
FORMULA :        On-time deliverd orders/Total delivered orders *100
NUMERATOR : Number of deliverd orders where delivery_minutes <=10.
DENOMINATOR : Total numbers of delivered orders
DATA FIELD : delivery_minutes (and the derived within_sla field).
SOURCE : orders Table in blinkit_sla.db
TARGET : At least 80%
DEADLINE : End of the next quarter
STARTING POINT :  79.01% (overall compliance using the fixed <= 10 minute SLA rule).

                                                !!!!!!!!!!! IMPORTANT : BOUNDARY NOTE !!!!!!!!!!!!!!!!!!

The assignment specifically asks to compare two possible rules : 
~ delivery_mintues <10 
~ delivery_mintues <=10
The calculated overall compliance figures are:

~
Strict rule (< 10): 57.75%

~
Fixed SLA rule (<= 10): 79.01%
The fixed SLA rule is <=10, so an order taking 10 mintues counts as on time .
The difference between the two results is 21.26 percentage points. This shows why the boundary condition matters: excluding orders delivered in exactly 10 minutes significantly reduces the reported compliance.

Therefore, all official KPI calculations and performance comparisons use the fixed <= 10 minute rule.

5. DECISION LOG AND OUT OF SCOPE 

     DATE                                     DECISION                                    Agreed by                             Why it matters

Actual decision date       Use delivery_mintues<=10         
Director/analyst,if agreed        Keep KPI calculation
                                              as the SLA rule                                                                                     consistent

Actual decision date        Use weekly reporting rather      
Director/analyst,if agreed        Matches the director's
                                             than real time reporting                                                                 review frequency

~~~OUT OF SCOPE~~~

ITEM                                                                                              REASON

Real time dashboard updates               Weekly reporting is sufficient for the director's review

Automation rider allocation                  The project provides insights; it does not automatically change operations

Predictive delivery time modelling       The project focuses on diagnosing the supplied historical data




