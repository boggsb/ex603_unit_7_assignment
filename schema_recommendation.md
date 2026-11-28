# Schema recommendation

I would create a regions table with a region ID, unique code, display name, and parent region ID, then add a region_id foreign key to listeners.
Because every play creates a new row, storing the region once per listener avoids repeating region data and maintaining an additional region index on millions of plays.
The regional report would pay for joins from regions to listeners to plays, with a listener region index considered after measuring that report.
That listener index would be much smaller than a region index on plays, while the existing listener-leading plays index could support access to the selected listeners' plays.
Report A's measured index-only scan showed the benefit of putting listener equality before the date range, illustrating why index column order should match the report's filters; a broad region could still require scanning many plays, so I would verify its plan before adding another index.
This design assigns past plays to a listener's current region, so a requirement for region at playback time would justify recording historical region information separately or on each play.
