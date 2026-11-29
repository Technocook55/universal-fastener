# Universal Fastener Generator

`UniversalFastener.scad` creates printable bolts, nuts, washers, knobs, sets,
kits, and CNC fixture hardware in OpenSCAD. BOSL2 is the only additional library.

This guide explains how the generator builds a part, what every selectable item
means, what every Customizer variable controls, and how to create common groups.

## Install OpenSCAD and BOSL2

1. Install [OpenSCAD](https://openscad.org/downloads.html). BOSL2 requires
   OpenSCAD 2021.01 or later. This generator was tested with OpenSCAD 2021.01 and
   [BOSL2 v2.0.788](https://github.com/BelfrySCAD/BOSL2/archive/1351a9f7e5f30a95228e580d167fd4f2e184ad2c.zip).
2. Extract the entire BOSL2 ZIP and rename the extracted folder `BOSL2`.
3. In OpenSCAD, open **Help → Library Info** and find **User Library Path**.
   Create that directory if needed, then move the `BOSL2` folder into it. Both
   `BOSL2/std.scad` and `BOSL2/threading.scad` should be directly inside it.
4. Reopen `UniversalFastener.scad` and preview the default bolt with **F5**. If
   OpenSCAD reports that it cannot open a BOSL2 include, check the folder name
   and make sure the ZIP did not create an extra nested folder.

See the [BOSL2 installation guide](https://github.com/BelfrySCAD/BOSL2#installation)
for other library paths and `OPENSCADPATH` setup. MakerWorld Parametric Model
Maker compatibility still needs verification.

## Quick start

1. Open `UniversalFastener.scad` in OpenSCAD.
2. Choose **Window > Customizer**.
3. Set **Part Selection** first.
4. Set the thread system, size, series, and direction.
5. Set the controls for the selected bolt, nut, washer, knob, or fixture.
6. Press **F5** for a preview.
7. Press **F6** for the final render, then export the STL.

Controls that do not apply to the selected item are safely ignored. For
example, `nut_type` does nothing while `part_type="bolt"`, but it becomes active
when a nut, set, or kit is selected.

## How an item is created

The generator resolves every model in five stages:

1. **Standard lookup:** `thread_system` and `size` select the nominal diameter
   and standard dimensions from the metric or imperial database.
2. **Thread lookup:** `thread_series` selects coarse or fine pitch. A custom
   pitch or TPI can replace it.
3. **Fit adjustment:** direction, lead-in, and printable clearance are applied.
4. **Body construction:** the selected head, nut body, washer, knob, or fixture
   body is built around the thread.
5. **Grouping and layout:** sets, kits, and repeated quantities are arranged on
   the build plate with `layout_gap` between them.

Every component in a group uses the same selected nominal thread. A 3/8-inch
bolt and wing nut therefore receive the same diameter, pitch, direction, and
fit settings automatically.

## Part Selection

| `part_type` value | What is generated |
|---|---|
| `bolt` | One bolt using the selected `head_type`. |
| `nut` | One nut using the selected `nut_type`. |
| `washer` | One washer using the selected `washer_type`. |
| `bolt_nut_set` | One selected bolt and one selected nut. |
| `bolt_nut_washer_set` | One selected bolt, nut, and washer. |
| `kit` | Separate rows of bolts, nuts, and washers using the three kit counts. |
| `knob` | One star, thumb, or wing knob with a male or female thread. |
| `t_track_bolt` | A rectangular T-track head, neck, and threaded stud. |
| `spoilboard_bolt` | A threaded bolt with a flat countersunk head. |
| `fixture_stud` | A stud threaded at both ends with an optional smooth center. |

`quantity` repeats the entire selected result. For example, `quantity=6` with
`part_type="bolt_nut_set"` lays out six complete bolt-and-nut sets. With
`part_type="kit"`, it duplicates the entire kit.

## Common recipes

The following blocks show the Customizer values to select. All length controls
remain millimetres, even when an imperial thread is selected.

### 3/8-inch hex bolt and hex nut

This creates a 1.5-inch-long, fully threaded 3/8-16 UNC bolt with a matching
hex nut. 1.5 inches is 38.1 mm.

```scad
part_type="bolt_nut_set";
thread_system="imperial";
size="3/8";
thread_series="coarse";
thread_direction="right";

bolt_length=38.1;
thread_length=0;
head_type="hex";
nut_type="hex";
quantity=1;
```

### 3/8-inch bolt and wing nut

The grouping is the same; only the selected nut body changes.

```scad
part_type="bolt_nut_set";
thread_system="imperial";
size="3/8";
thread_series="coarse";

bolt_length=38.1;
head_type="hex";
nut_type="wing";
wing_nut_style="classic";
```

Use `wing_nut_style="heavy"` for thicker gripping lobes or `"large"` for
longer wings.

### 3/8-inch bolt, wing nut, and fender washer

```scad
part_type="bolt_nut_washer_set";
thread_system="imperial";
size="3/8";
thread_series="coarse";

bolt_length=38.1;
head_type="hex";
nut_type="wing";
washer_type="fender";
```

### M8 socket bolt, flange nut, and flat washer

This creates a partially threaded 40 mm bolt. The last 25 mm nearest the tip
is threaded, leaving a 15 mm smooth shank below it.

```scad
part_type="bolt_nut_washer_set";
thread_system="metric";
size="M8";
thread_series="coarse";

bolt_length=40;
thread_length=25;
head_type="socket";
nut_type="flange";
washer_type="flat";
```

### Fine-thread 1/4-inch left-hand bolt

For a 1/4-inch imperial thread, `fine` selects 28 TPI from the database.

```scad
part_type="bolt";
thread_system="imperial";
size="1/4";
thread_series="fine";
thread_direction="left";

bolt_length=25.4;
head_type="hex";
```

### Custom 3/8-20 thread

```scad
part_type="bolt_nut_set";
thread_system="imperial";
size="3/8";
thread_series="custom";
custom_pitch=0;
custom_tpi=20;
```

When using custom TPI, leave `custom_pitch=0`. If both are non-zero,
`custom_pitch` takes precedence.

### Fully threaded rod

```scad
part_type="bolt";
thread_system="metric";
size="M10";
head_type="rod";
bolt_length=100;
```

`thread_length` is ignored for a threaded rod because the entire rod is
threaded.

### Socket set screw

```scad
part_type="bolt";
thread_system="metric";
size="M6";
head_type="setscrew";
bolt_length=16;
socket_size_override=3;
```

### Mixed kit: four bolts, eight nuts, and eight washers

All kit components share the same M8 thread selection. The chosen bolt head,
nut body, and washer body are used for every item in their row.

```scad
part_type="kit";
thread_system="metric";
size="M8";

head_type="hex";
nut_type="wing";
washer_type="fender";

kit_bolt_quantity=4;
kit_nut_quantity=8;
kit_washer_quantity=8;
quantity=1;
```

### Female M8 star knob

```scad
part_type="knob";
thread_system="metric";
size="M8";

knob_type="star";
knob_thread="female";
knob_diameter=32;
knob_height=14;
knob_lobes=6;
```

### Male 1/4-20 wing knob

```scad
part_type="knob";
thread_system="imperial";
size="1/4";
thread_series="coarse";

knob_type="wing";
knob_thread="male";
knob_diameter=35;
knob_height=14;
knob_stud_length=25.4;
```

### M8 T-track bolts

```scad
part_type="t_track_bolt";
thread_system="metric";
size="M8";

bolt_length=25;
t_track_head_width=18;
t_track_head_depth=11;
t_track_head_height=4;
quantity=6;
layout_gap=6;
```

Measure the actual T-track slot and adjust all three head dimensions before
printing a batch.

### M8 double-ended fixture stud

This creates a 60 mm stud with 15 mm of thread at each end and a 30 mm smooth
center.

```scad
part_type="fixture_stud";
thread_system="metric";
size="M8";

bolt_length=60;
fixture_thread_length=15;
```

## Thread systems and supported sizes

### Metric

`M2`, `M2.5`, `M3`, `M4`, `M5`, `M6`, `M8`, `M10`, `M12`, `M14`, `M16`,
`M18`, `M20`, `M24`, and `M30`.

The `coarse` and `fine` selections use the corresponding pitch stored in the
model database.

### Imperial

`#2`, `#4`, `#6`, `#8`, `#10`, `#12`, `1/4`, `5/16`, `3/8`, `7/16`, `1/2`,
`5/8`, `3/4`, and `1`.

`coarse` selects UNC pitch and `fine` selects UNF pitch.

### Useful inch-to-millimetre lengths

| Inches | Millimetres |
|---:|---:|
| 1/4 | 6.35 |
| 1/2 | 12.70 |
| 3/4 | 19.05 |
| 1 | 25.40 |
| 1 1/2 | 38.10 |
| 2 | 50.80 |
| 3 | 76.20 |
| 4 | 101.60 |

## Bolt head descriptions

| `head_type` | Description and typical use |
|---|---|
| `hex` | Six-sided wrench head using the standard across-flats dimension. |
| `socket` | Round cap head with an Allen recess. Use when side clearance is limited. |
| `button` | Low-profile rounded head with an Allen recess. |
| `flat` | Countersunk head intended to sit flush in a matching countersink. |
| `rod` | No head. Produces a fully threaded rod of `bolt_length`. |
| `setscrew` | Headless, fully threaded screw with a hex recess in one end. |
| `carriage` | Rounded head with a square anti-rotation neck. |
| `flange` | Hex head with an integrated load-spreading flange. |

`head_size_mode="standard"` uses database dimensions. With `"custom"`,
`custom_head_width` and `custom_head_height` replace them. The exact visual
meaning of width follows the head: across flats for hex heads and nominal outer
diameter for round or countersunk heads.

## Nut descriptions

| `nut_type` | Description and typical use |
|---|---|
| `hex` | Standard six-sided nut. |
| `jam` | Thin hex nut; generated at 60% of the selected base thickness. |
| `square` | Four-sided nut with a large bearing area. |
| `wing` | Hand-tightened nut using the selected wing style. |
| `flange` | Hex nut with an integrated load-spreading flange. |
| `coupling` | Long hex nut; generated at three times the base thickness. |

`nut_thickness_override` changes the base thickness. The jam multiplier of 0.6
or coupling multiplier of 3 is applied after the override. For example, an
override of 10 mm produces a 6 mm jam nut or a 30 mm coupling nut.

## Washer descriptions

| `washer_type` | Description and typical use |
|---|---|
| `flat` | Standard round load-spreading washer. |
| `fender` | Round washer with 1.5 times the standard outer diameter. |
| `square` | Square load-spreading washer. |
| `lock` | Printable split-ring representation with a radial gap. |

Any washer dimension can be replaced with the OD, ID, and thickness override
controls. Overrides are direct millimetre dimensions, not offsets.

## Knob descriptions

| Control | Meaning |
|---|---|
| `knob_type="star"` | Round center with evenly spaced gripping lobes. |
| `knob_type="thumb"` | Round ribbed grip for compact hand adjustment. |
| `knob_type="wing"` | Two-sided lever grip. |
| `knob_thread="female"` | Threaded hole passes through the knob. |
| `knob_thread="male"` | A threaded stud extends from the knob. |

The knob thread always uses the selected thread system, size, series,
direction, lead-in, and clearance.

## CNC fixture descriptions

| Part | Construction |
|---|---|
| `t_track_bolt` | Rectangular head, short round neck, and a threaded stud whose length is `bolt_length`. |
| `spoilboard_bolt` | Standard selected thread with a flat countersunk head. |
| `fixture_stud` | Total length is `bolt_length`; each end receives `fixture_thread_length` of thread. |

## Complete Customizer variable reference

### Part selection

| Variable | Default | Description |
|---|---:|---|
| `part_type` | `bolt` | Selects the item or grouping generated by the controller. |

### Thread standard

| Variable | Default | Description |
|---|---:|---|
| `thread_system` | `metric` | Selects the metric or imperial database. |
| `size` | `M8` | Nominal size label. It must belong to the selected system. |
| `thread_series` | `coarse` | Selects database coarse, database fine, or custom pitch. |
| `custom_pitch` | `0` | Pitch in mm, used only with `thread_series="custom"`. |
| `custom_tpi` | `0` | Threads per inch, used for a custom imperial thread when custom pitch is zero. |
| `thread_direction` | `right` | Selects right- or left-hand thread winding. |
| `left_hand` | `false` | Compatibility switch from Phase A. If true, it forces a left-hand thread regardless of `thread_direction`. Prefer the direction selector for new presets. |
| `thread_length` | `40` | Threaded distance from a bolt tip in mm. Zero means fully threaded. It is clamped to the bolt length. |

### Print fit

| Variable | Default | Description |
|---|---:|---|
| `auto_clearance` | `true` | Uses diameter-based printable clearance for internal threads and normal washer holes. |
| `clearance_override` | `0.30` | Diametral clearance in mm when automatic clearance is off. |
| `elephant_foot_relief` | `0.15` | Reduces the first outside edge in mm to compensate for a widened first layer. |
| `lead_in_turns` | `1.5` | Length of the gradual thread entry, expressed as thread turns. |

Automatic diametral clearance is 0.20 mm through 3 mm diameter, 0.25 mm
through 5 mm, 0.35 mm through 8 mm, 0.40 mm through 12 mm, and 0.45 mm above
12 mm.

### Bolt

| Variable | Default | Description |
|---|---:|---|
| `bolt_length` | `40` | Length in mm from the underside of a normal head—or below the carriage neck—to the tip. For a rod it is total length; for a T-track bolt it is threaded-stud length; for a fixture stud it is total length. |
| `head_type` | `hex` | Selects the bolt head or headless form. Also controls the bolt used in sets and kits. |
| `head_size_mode` | `standard` | Uses database head dimensions or the two custom dimensions. |
| `custom_head_width` | `16` | Custom across-flats or nominal head diameter in mm. |
| `custom_head_height` | `6` | Custom head height in mm. |
| `head_chamfer` | `0.6` | Edge bevel amount in mm for supported heads and bodies. |
| `head_radius` | `1.5` | Rounded-cap depth used by button and carriage heads. |
| `socket_size_override` | `0` | Allen recess across flats in mm. Zero selects a diameter-based automatic value. Applies to socket, button, flat, and set-screw drives. |

### Nut

| Variable | Default | Description |
|---|---:|---|
| `nut_type` | `hex` | Selects the nut used alone, in a set, or in a kit. |
| `nut_thickness_override` | `0` | Base thickness in mm. Zero uses the database value. |
| `wing_nut_style` | `classic` | Selects classic, thicker heavy, or longer large wings. It also affects wing knobs. |

### Washer

| Variable | Default | Description |
|---|---:|---|
| `washer_type` | `flat` | Selects the washer used alone, in a set, or in a kit. |
| `washer_od_override` | `0` | Direct outside diameter in mm. Zero uses the database/type value. |
| `washer_id_override` | `0` | Direct hole diameter in mm. Zero uses nominal diameter plus resolved clearance. |
| `washer_thickness_override` | `0` | Direct thickness in mm. Zero uses the database/type value. |

### Knob

| Variable | Default | Description |
|---|---:|---|
| `knob_type` | `star` | Selects star, thumb, or wing body. |
| `knob_thread` | `female` | Selects a threaded hole or external stud. |
| `knob_diameter` | `32` | Overall design diameter in mm. Wing bodies use it as their sizing basis. |
| `knob_height` | `14` | Knob body height in mm. |
| `knob_lobes` | `6` | Number of lobes on a star knob. Ignored by thumb and wing knobs. |
| `knob_stud_length` | `20` | External thread length in mm for a male knob. Ignored by female knobs. |

### CNC fixtures

| Variable | Default | Description |
|---|---:|---|
| `t_track_head_width` | `18` | Rectangular T-head width in mm. |
| `t_track_head_depth` | `11` | Rectangular T-head depth in mm. |
| `t_track_head_height` | `4` | Rectangular T-head thickness in mm. |
| `fixture_thread_length` | `15` | Thread length at each end of a fixture stud. It is clamped to half the total stud length. |

### Kit and quantity

| Variable | Default | Description |
|---|---:|---|
| `quantity` | `1` | Number of complete selected items or groupings to generate. |
| `kit_bolt_quantity` | `4` | Bolts in each kit. May be zero if another kit count is non-zero. |
| `kit_nut_quantity` | `4` | Nuts in each kit. May be zero if another kit count is non-zero. |
| `kit_washer_quantity` | `4` | Washers in each kit. May be zero if another kit count is non-zero. |
| `layout_gap` | `6` | Minimum nominal space in mm used by automatic layout. |

### Quality

| Variable | Default | Description |
|---|---:|---|
| `quality_mode` | `standard` | `draft` uses 24 facets, `standard` 48, `fine` 80, and `custom` uses `quality`. |
| `quality` | `64` | Facet count used only when `quality_mode="custom"`. |

The **Hidden** section contains implementation constants and resolved database
values. They are not intended as user controls.

## Printing and fit guidance

For an initial fit test, generate one matching hex bolt and hex nut for each of
the following sizes. For both, use `part_type="bolt_nut_set"`,
`thread_series="coarse"`, `thread_direction="right"`, `thread_length=0`,
`head_type="hex"`, `nut_type="hex"`, `auto_clearance=true`, and
`quality_mode="standard"`.

| Set | `thread_system` | `size` | `bolt_length` | Thread pitch | Automatic clearance |
|---|---|---|---:|---|---:|
| M8 × 1.25 | `metric` | `M8` | 25 mm | 1.25 mm | 0.35 mm |
| 3/8-16 UNC | `imperial` | `3/8` | 38.1 mm | 16 TPI | 0.40 mm |

Check that each nut starts by hand and runs the full threaded length. If you
adjust the clearance, record the value that worked with your printer and material.

- Start with `quality_mode="draft"` while testing dimensions, then render the
  final part with `standard` or `fine`.
- Print one matching bolt and nut before generating a large quantity.
- If a nut is too tight, disable `auto_clearance` and increase
  `clearance_override` in 0.05 mm steps.
- If a nut is too loose, reduce the override in 0.05 mm steps.
- Use `elephant_foot_relief` when the first layer makes outside edges wider.
- Socket and countersunk drives may print better after rotating the part so the
  recess faces upward, depending on the printer and support strategy.
- A T-track is not universally standardized. Always measure the actual slot and
  test one head before printing a batch.

Generated polymer hardware is intended for prototypes, fixtures, knobs, and
light-duty applications. It is not rated structural hardware.
