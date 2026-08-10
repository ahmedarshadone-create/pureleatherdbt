select
  f.date,
  coalesce(c.campaign_name, 'Unknown Campaign') as campaign_name,
  coalesce(c.objective, 'Unknown Objective') as objective,
  coalesce(a.adset_name, 'Unknown adset name') as adset_name,
  coalesce(a.ad_name, 'Unknown Ad name') as ad_name,

  sum(f.spend) as total_spend,
  sum(f.impressions) as total_impressions,
  sum(f.clicks) as total_clicks,

  safe_divide(sum(f.clicks), sum(f.impressions)) as ctr,
  safe_divide(sum(f.spend), sum(f.clicks)) as cpc,
  safe_divide(sum(f.spend), sum(f.impressions)) * 1000 as cpm

from `pureleathertwo.meta_ads_raw.fb_fact_daily_ad_performance` as f
left join `pureleathertwo.meta_ads_raw.fb_dim_ads` as a
  on f.ad_id = a.ad_id
left join `pureleathertwo.meta_ads_raw.fb_dim_campaigns` as c
  on f.campaign_id = c.campaign_id
group by 1, 2, 3, 4, 5
order by f.date desc, total_spend desc