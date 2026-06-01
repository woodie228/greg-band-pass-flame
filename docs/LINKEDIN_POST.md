# LinkedIn Post Draft

I published a new Autodesk Flame Matchbox shader: Greg Band Pass.

It is a practical band-pass detail tool built around two blur scales: a fine radius and a coarse radius. The shader subtracts the broader blur from the smaller blur to isolate mid-frequency image detail, then gives you controls to enhance it back over the source or preview the detail pass directly.

I built it for finishing situations where you want a more controlled way to find and shape texture: skin detail, fabric, surface texture, edge grit, or anything living in that middle frequency range that is easy to overdo with a normal sharpen.

Controls include:

- Fine Radius and Coarse Radius
- Enhance / Signed Detail / Absolute Detail output modes
- Positive and negative detail gain
- Detail bias
- Soft clipping
- Monochrome preview
- Optional alpha filtering

The repo includes the GLSL, XML, and compiled Matchbox package:

https://github.com/woodie228/greg-band-pass-flame

As always, the goal is simple: small Flame tools that solve practical finishing problems without making the workflow heavier.

#AutodeskFlame #VFX #PostProduction #ColorGrading #Compositing #Matchbox #Finishing

