WITH cohort_pnl AS (
    SELECT
        s.cik,
        s.name,
        s.sic,
        s.form,
        n.ddate,
        MAX(CASE WHEN n.tag IN (
            'Revenues',
            'RevenueFromContractWithCustomerExcludingAssessedTax',
            'SalesRevenueNet'
        ) THEN n.value END) AS revenue,
        MAX(CASE WHEN n.tag = 'OperatingIncomeLoss' THEN n.value END) AS operating_income,
        MAX(CASE WHEN n.tag = 'NetIncomeLoss' THEN n.value END) AS net_income
    FROM raw_sub s
    INNER JOIN raw_num n
        ON s.adsh = n.adsh
    WHERE s.cik IN (
        '796343',
        '2488',
        '1559720',
        '1652044',
        '320193',
        '1535527',
        '1561550',
        '50863',
        '1326801',
        '789019',
        '1065280',
        '1045810',
        '1341439',
        '1321655',
        '1108524'
    )
      AND s.form IN ('10-K', '10-Q')
      AND n.uom = 'USD'
      AND n.segments IS NULL
      AND n.qtrs = 1
    GROUP BY s.cik, s.name, s.sic, s.form, n.ddate
),
cohort_metrics AS (
    SELECT
        cik,
        name,
        sic,
        form,
        ddate,
        revenue,
        operating_income,
        net_income,
        ROUND((operating_income / NULLIF(revenue, 0)) * 100, 2) AS operating_margin_pct,
        ROUND((net_income / NULLIF(revenue, 0)) * 100, 2) AS net_margin_pct
    FROM cohort_pnl
    WHERE revenue IS NOT NULL
)
SELECT
    name,
    sic,
    ddate,
    ROUND(revenue / 1e9, 2) AS revenue_billions,
    ROUND(operating_income / 1e9, 2) AS op_income_billions,
    ROUND(net_income / 1e9, 2) AS net_income_billions,
    operating_margin_pct,
    net_margin_pct,
    ROUND(
        ((revenue - LAG(revenue) OVER (PARTITION BY cik ORDER BY ddate))
         / NULLIF(LAG(revenue) OVER (PARTITION BY cik ORDER BY ddate), 0)) * 100,
        2
    ) AS yoy_revenue_growth_pct,
    RANK() OVER (ORDER BY operating_margin_pct DESC) AS op_margin_rank
FROM cohort_metrics
ORDER BY ddate DESC, operating_margin_pct DESC;
