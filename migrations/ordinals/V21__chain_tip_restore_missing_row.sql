-- BLOCKSPACE-312: a schema whose chain_tip row is gone (btc_signet_ordinals on chain-db lost it) kept
-- re-indexing from 0, because the UPDATE in update_chain_tip touched no row. Restore the row from the
-- last indexed location, as V18 did; a no-op where the row exists.
INSERT INTO chain_tip (id, block_height, block_hash)
SELECT TRUE, l.block_height, l.block_hash
FROM (SELECT 1) AS one
LEFT JOIN LATERAL (
    SELECT block_height, block_hash FROM locations ORDER BY block_height DESC LIMIT 1
) AS l ON TRUE
WHERE NOT EXISTS (SELECT 1 FROM chain_tip);
