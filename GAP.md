# GAP, lean-jammed-packings

One line per unproved hypothesis. Each line names a paper and a theorem, or the word open.

- G1: The strictly jammed categories for sphere and disk packings: local, collective, and strict jamming. Source: Torquato, Truskett, and Debenedetti, Physical Review Letters 84 (2000), for the jamming categories. Status: the categories frame the recorded class in this file. No jamming category is defined or verified in Lean here.
- G2: The lowest-density strictly jammed packing of equal spheres (and disks), bench task jammed-packing-lowdensity: the density value and a packing that attains it. Source: open. Status: stated in Lean as a recorded schema form, JammedPackingStatement, with `PackingClass` as a parameter. The statement is not proved. No packing or sphere configuration is defined in this file.
- G3: The geometry link: from the recorded fraction values of this file to configurations of equal spheres or disks in a container, with contact networks and jamming tests. Source: open in Lean. The recorded class is proved in this file. The configuration layer is not built here.

## Non-claims

- This library proves recorded algebra in the problem-level class: packing fraction positivity, doubling, additivity, and vanishing, disk fraction positivity, doubling, and additivity, jamming margin positivity and vanishing, and the comparison of two recorded density values.
- It states the lowest-density strictly jammed packing class as a recorded schema form. It does not prove it.
- It does not solve the bench task jammed-packing-lowdensity.
- It does not build a packing, a sphere configuration, a contact network, or a jamming test.
