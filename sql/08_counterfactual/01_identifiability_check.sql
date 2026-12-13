-- Counterfactual identifiability check.
-- The supplied observable targeting fields do not expose a discrete strategy-policy intervention.

SELECT
  'targeting intervention' AS object,
  'not identifiable from supplied observable targeting/campaign fields' AS conclusion,
  'Requires strategy-change date + treatment definition + policy/model metadata for causal estimation' AS required_input;
