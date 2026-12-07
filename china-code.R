# Transcribed from the appendix of china-modernization-boundaries-report.pdf (part 2, pages 14-16); these are the
# model-comparison codes that were run to see which specification is better.

#build another model using stepwise output
df$unwilling <- ifelse(df$HOMOSEXUAL_NEIGHBORS == "Unwilling", 1, 0)

logistic_model_china_step <- glm(unwilling ~WORK_IS_A_DUTY+RESPECT_FOR_AUTHORITY+ AGE_GROUP+ LOCATION,
                                 data = df, family = binomial)

summary(logistic_model_china_step)

##calculate the deviance difference for the model vs the model with intercept only
with(logistic_model_china_step, null.deviance - deviance)
with(logistic_model_china_step, df.null - df.residual)#df
#p-value for th LRT
with(logistic_model_china_step, 1-pchisq(null.deviance - deviance, df.null - df.residual))#H0 the model with intercept is better
# P-VALUE < 0.05 -> reject H0 means my current model is better
#go back to complete after VIF

options(scipen = 999) # to avoid scientific notation # Pseudo R-squared pR2(logistic_model)

#odds ratios only
exp(coef(logistic_model_china_step)) ## odds ratios and 95% CI

#build anothe model using depeded var
df$unwilling <- ifelse(df$HOMOSEXUAL_NEIGHBORS == "Unwilling", 1, 0)

logistic_model_china_d <- glm(unwilling ~WORK_IS_A_DUTY+RESPECT_FOR_AUTHORITY+ AGE_GROUP+ LOCATION,
                              data = df, family = binomial)
#
summary(logistic_model_china_d)
# [transcription note: one line here is cut off by the page's horizontal scrollbar and is not visible]

#
logistic_model_china_int <- glm(
  unwilling ~
    RESPECT_FOR_AUTHORITY * SEX +
    WORK_IS_A_DUTY * SEX +
    AGE_GROUP +
    LOCATION,
  data = df,
  family = binomial
)

summary(logistic_model_china_int)
#                                                             #
logistic_model_china_int <- glm(
  unwilling ~
    WORK_IS_A_DUTY * SEX +
    RESPECT_FOR_AUTHORITY * SEX +
    MORE_EMPHASIS_ON_TECHNOLOGY +
    HAPPINESS +
    AGE_GROUP +
    Freedom +
    LOCATION,
  data = df,
  family = binomial
)

summary(logistic_model_china_int)

#
# Test individual interactions
interaction_model_1 <- glm(unwilling ~ WORK_IS_A_DUTY + RESPECT_FOR_AUTHORITY +
                             HAPPINESS + AGE_GROUP + LOCATION + SEX + Freedom +
                             MORE_EMPHASIS_ON_TECHNOLOGY +
                             SEX * RESPECT_FOR_AUTHORITY,  # interaction term
                           data = df, family = binomial)

summary(interaction_model_1)

# Test multiple interactions
interaction_model_2 <- glm(unwilling ~ WORK_IS_A_DUTY + RESPECT_FOR_AUTHORITY +
                             HAPPINESS + AGE_GROUP + LOCATION + SEX + Freedom +
                             MORE_EMPHASIS_ON_TECHNOLOGY +
                             AGE_GROUP*Freedom+
                             SEX * RESPECT_FOR_AUTHORITY +
                             LOCATION * MORE_EMPHASIS_ON_TECHNOLOGY +
                             SEX*WORK_IS_A_DUTY+
                             HAPPINESS*LOCATION ,
                           data = df, family = binomial)

summary(interaction_model_2)

interaction_model_3 <- glm(unwilling ~ WORK_IS_A_DUTY + RESPECT_FOR_AUTHORITY +
                             HAPPINESS + AGE_GROUP + LOCATION + SEX + Freedom +
                             MORE_EMPHASIS_ON_TECHNOLOGY +

                             SEX * RESPECT_FOR_AUTHORITY +

                             SEX*WORK_IS_A_DUTY+
                             HAPPINESS*LOCATION ,
                           data = df, family = binomial)
summary(interaction_model_3)
interaction_model_4 <- glm(unwilling ~ WORK_IS_A_DUTY + RESPECT_FOR_AUTHORITY +
                             HAPPINESS + AGE_GROUP + LOCATION + SEX + Freedom +
                             MORE_EMPHASIS_ON_TECHNOLOGY +
                             SEX * RESPECT_FOR_AUTHORITY +
                             SEX*WORK_IS_A_DUTY
                           ,
                           data = df, family = binomial)

summary(interaction_model_4)
#_____________________________________________#
#those are location
interaction_model_5 <- glm(unwilling ~ WORK_IS_A_DUTY + RESPECT_FOR_AUTHORITY +
                             HAPPINESS + AGE_GROUP + LOCATION + SEX + Freedom +
                             MORE_EMPHASIS_ON_TECHNOLOGY +
                             SEX *RESPECT_FOR_AUTHORITY +
                             SEX*WORK_IS_A_DUTY+
                             AGE_GROUP*LOCATION
                           ,
                           data = df, family = binomial)

summary(interaction_model_5)

interaction_model_6 <- glm(unwilling ~ WORK_IS_A_DUTY + RESPECT_FOR_AUTHORITY +
                             HAPPINESS + AGE_GROUP + LOCATION + SEX + Freedom +
                             MORE_EMPHASIS_ON_TECHNOLOGY +
                             SEX *RESPECT_FOR_AUTHORITY +
                             SEX*WORK_IS_A_DUTY+
                             SEX*LOCATION
                           ,
                           data = df, family = binomial)

summary(interaction_model_6)

interaction_model_7 <- glm(unwilling ~ WORK_IS_A_DUTY + RESPECT_FOR_AUTHORITY +
                             HAPPINESS + AGE_GROUP + LOCATION + SEX + Freedom +
                             MORE_EMPHASIS_ON_TECHNOLOGY +
                             SEX *RESPECT_FOR_AUTHORITY +
                             SEX*WORK_IS_A_DUTY
                           ,
                           data = df, family = binomial)

summary(interaction_model_7)

#_____________________________________________#
stepmodel<- step(logistic_model_china,direction = "backward")
summary(stepmodel)

stepmodel<- step(logistic_model_china,direction = "forward")
summary(stepmodel)

stepmodel<- step(logistic_model_china,direction = "both")
summary(stepmodel)
#_____________________________________________#

# Method 2: Include ALL pairwise interactions (can be VERY large!)
logistic_all_interactions <- glm(
  unwilling ~ (WORK_IS_A_DUTY + RESPECT_FOR_AUTHORITY + HAPPINESS +
                 AGE_GROUP + LOCATION)^2,  # ^2 means all pairwise interactions
  data = df,
  family = binomial
)

step_all_interactions <- step(logistic_all_interactions, direction = "both")
summary(step_all_interactions)
# [transcription note: one line here is cut off by the page's scrollbar and is not visible]
step_all_interactions <- step(logistic_all_interactions, direction = "forward")
summary(step_all_interactions)

step_all_interactions <- step(logistic_all_interactions, direction = "backward")
summary(step_all_interactions)

# Compare with your stepwise model
anova(stepmodel, step_all_interactions, test = "Chisq")

#Check for multicollinearity
vif(logistic_all_interactions)
