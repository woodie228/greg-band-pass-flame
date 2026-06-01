# LinkedIn Post Draft

I published a new Autodesk Flame Matchbox shader: Greg Band Pass.

I use this kind of filter all the time when I need to find texture that is technically in the image, but hard to see: blown-out areas, pavement, dirt, walls, ground texture, low-contrast edges, or anything I can use as a better tracking target.

Sometimes the trackable information is there, but it is buried in a frequency range your eye does not naturally grab. Greg Band Pass lets you isolate that middle detail band and make hidden texture easier to see before tracking, roto, cleanup, or paint work.

I used to pay for tools that did this kind of thing. This one is free to use.

Under the hood, it is a practical band-pass detail tool built around two blur scales: a fine radius and a coarse radius. The shader subtracts the broader blur from the smaller blur to isolate mid-frequency image detail, then gives you controls to enhance it back over the source or preview the detail pass directly.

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
