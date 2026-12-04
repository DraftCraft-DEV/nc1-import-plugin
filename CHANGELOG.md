# Changelog

## 0.1.0

### New
- First release of the NC1 (DSTV) Importer for SolidCraft 0.54.0 and later.
- Opens a DSTV NC file as a new design: an editable sketch of the plate (outline, cut-outs, holes, slots) and an extrude by its thickness.
- Reads arcs on outline and cut-out corners, round cut-outs written as two half circles, and slotted holes.
- Reads the header one field to a line, so profile names with spaces and empty fields keep every field in place.
- Finds the plate's thickness whichever header fields the program that wrote the file put it in.
- Keeps the header and the markings as design properties, so the NC1 Exporter can write them back.
- A Square small bevels option, off by default, takes edges whose bevel angles are all 5° or less as square and reports them apart from real weld preparation.
- Reports what the plate does not show the way the file did (weld preparation, punch marks, flange holes and more), with a code for each.
