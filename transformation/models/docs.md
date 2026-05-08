{% docs dim_surrogate_key %}
Opaque surrogate key generated from the natural business key columns using `dbt_utils.generate_surrogate_key`. Used as the primary key on dimensions and as foreign keys on facts.
{% enddocs %}

{% docs opportunity_id %}
Salesforce Opportunity identifier (`Opportunity.Id`).
{% enddocs %}

{% docs account_id %}
Salesforce Account identifier (`Account.Id`).
{% enddocs %}

{% docs case_id %}
Salesforce Case identifier (`Case.Id`).
{% enddocs %}

{% docs user_id %}
Salesforce User identifier (`User.Id`). Typically represents an owner or actor on CRM records.
{% enddocs %}

{% docs contact_id %}
Salesforce Contact identifier (`Contact.Id`).
{% enddocs %}

{% docs campaign_id %}
Salesforce Campaign identifier (`Campaign.Id`).
{% enddocs %}

{% docs product_id %}
Salesforce Product2 identifier (`Product2.Id`).
{% enddocs %}

{% docs opportunity_history_id %}
Salesforce Opportunity History row identifier.
{% enddocs %}
