SELECT
  client.Geo.City AS cidade,
  client.Network.ASNumber AS asn,
  client.Network.ASName AS operadora,
  COUNT(*) AS n_testes
FROM `measurement-lab.ndt.unified_downloads`
WHERE date BETWEEN '2026-08-01' AND '2026-10-31'
  AND client.Geo.CountryCode = 'BR'
  AND client.Geo.City IN ('Rio de Janeiro', 'São Paulo')
GROUP BY cidade, asn, operadora
ORDER BY n_testes DESC
LIMIT 20