# refresh_20261029 note

Run of analysis/refresh_4853.py against the HighStakes LCD (terra2.tdrsys.com refused TLS handshakes at capture time).
The run aborted at the `Hub already voted` assertion AFTER all raw captures were saved: the ampLUNA hub had cast a native ABSTAIN ballot, so the full-hub-YES counterfactual precondition no longer holds and scenario.json was intentionally NOT generated. capture_manifest.json was written post-hoc from the saved raw bytes. Scenario model needs a hub-already-voted baseline before any further use.
