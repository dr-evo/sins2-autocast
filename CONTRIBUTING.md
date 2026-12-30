# Contribution guidelines

## 1 Overview
Basic guidelines for people wanting to contribute changes


## 2 Process

### 2.1 Read documentation first
- see [patterns readme](/docs/patterns/readme.md) for overview of how autocast scripting works
- do not try to fix all possibilities, try to keep the logic simple, autocast should work in most common scenarios, not every single one
- this mod is strictly intended to change autocast logic, it does NOT fix bugs or balance (those are best kept as separate mods)


### 2.2 Update ability backlog documentation
in [ability list backlog](/docs/bug-tracking/backlog/ability_list.md)
- find or add the ability being changed
- add status
  - WONTFIX (if the ability has autocast, but its base implementation is sufficient and does not have to change)
  - FIXED (if the ability autocast is modified by this mod)
  - TODO (if the ability autocast is not modified, but is a candidate for modification)
- add list of applicable [patterns](/docs/patterns)
  - if you're introducing a new pattern, add it here
  - see the patterns for additional guidelines for your changes
- add short description of the changes or rationale
- if necessary add additional bullet points under the ability, but keep it concise

examples
```
- kol
  - beam - WONTFIX (no issues)
  - fusillade - FIXED (trigger) - only trigger if threats are around (ignore e.g. scouts)
  - force field - FIXED (trigger) - trigger only if at least 10% shields lost and recently damaged
  - finest hour - FIXED (trigger) - only trigger if threats are around (ignore e.g. scouts)
    - TODO: consider limiting other abilities to minimum 100 antimatter, so that kol can use finest hour as a priority?
```

#### 2.2.1 Additional documentation
If more extensive documentation is necessary
- create a separate markdown file in [backlog](/docs/bug-tracking/backlog) or [fixed](/docs/bug-tracking/fixed) 
- link to it from [ability list backlog](/docs/bug-tracking/backlog/ability_list.md)

This can contain for example
- more detailed reasoning of ability changes or scenarios
- links to bug reports or discussions from sins2 forums or discord

### 2.3 Add original entities
Unmodified copy of any base game entity files changed by this mod have to be present in [original-entities](/docs/original-entities).

These are present in current sins2 installation folder, e.g. `C:\Program Files (x86)\Steam\steamapps\common\Sins2\entities`.

Reason for this is twofold
- it enables easy comparison/presentation of changes done by this mod
- it makes updates for new game versions easier by utilizing [update original entities script](/pipeline/update_original_entities.bat)
  - this updates all `original entities` in the mod to correspond to current game patch, allowing for easier reconciliation of any potentially breaking changes

### 2.4 Commit original entities first
As first commit, always add unmodified [original-entities](/docs/original-entities) to the [mod entities](/src/autocast/entities).
This allows for easier comparison of changes.

### 2.5 Formatting
- Follow the JSON style already present in existing files.
- Do not reformat the file, only changes visible between `original entities` and mod `entities` in git must be the changes you made

example:
```json
{
        "auto_cast":
        {
            "enabled_by_default_behavior": "always",
            "target_definitions": [
            {
                "target_filter": "animosity_auto_cast_target_filter",
                "target_constraint":
                {
                    "constraint_type": "has_valid_targets_in_radius",
                    "radius_origin_unit":
                    {
                        "unit_type": "target"
                    },
                    "radius_value": "animosity_radius_value",
                    "target_count_value": "animosity_auto_cast_target_count_value",
                    "target_filter_id": "animosity_auto_cast_target_filter"
                }
            }]
        }
}
```

### 2.6 Naming
- Follow existing conventions in place in `original entities` for naming of filters, values etc.
- filters
  - ability name
  - `auto_cast`, if applicable
  - priority or type, if applicable
  - `target_filter`
  - e.g. `concussion_charge_auto_cast_high_priority_target_filter`, `gravity_warhead_target_filter`, `concussion_charge_auto_cast_aoe_target_filter`
- values
  - ability name
  - value name
  - `value`
  - e.g. `replicate_forces_antimatter_cost_value`
- uniforms
  - `uniforms`
  - name
  - e.g. `uniforms_autocast_threat_range`
    
### 2.7 Commits and messages
- Keep it simple, ideally in one line (use docs to write more if necessary)
- Message should describe the effect of the change (i.e. This commit will <commit message>)
- Start the message with a verb (e.g. update, add, remove, fix)
- Keep commits small

examples: 
- Update for sins release 2.2
- Update vengeance
- Add missile barrage

### 2.8 Always test your changes
- you can use [local deployment script](/pipeline/deploy_locally.bat) to quickly deploy your changes (doesn't require sins 2 restart)
- play a 1v1 or similar
- use dev.exe to test more convoluted scenarios
  - TODO add or link a guide to dev mode commands

### 2.9 Consider performance
- see [performance testing notes](/docs/performance-testing.md)
- too many complex conditions can negatively impact game performance
- keep it simple - ideally the changes may be integrated to base game itself

### 2.10 Contributing
- coordinate on discord to avoid double work
- create your fork of [autocast](https://github.com/dr-evo/sins2-autocast)
- create a branch
- do your changes
- [create a pull request](https://github.com/dr-evo/sins2-autocast/pulls) to `master`
- DM on discord if necessary (see [readme](/readme.md#contact))