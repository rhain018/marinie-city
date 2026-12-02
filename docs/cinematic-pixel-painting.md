# Cinematic pixel painting · 电影感像素绘景

> Detailed pixel scenery and atmospheric light make environments feel like painted film frames.
> 细密像素绘景加上氛围光照，让环境像动画电影的镜头。

Section: 2D: pixel · Page with screenshots: https://homkathon.gokoding.com/styles/cinematic-pixel-painting

What it takes: Mostly art. The look lives in made material; code only supports it. You need: Original detailed pixel environments and matching sprite sheets.

## Reference games

- [Eastward](https://store.steampowered.com/app/977880/)
- [Little Witch in the Woods](https://store.steampowered.com/app/1594940/)
- [A Short Hike](https://store.steampowered.com/app/1055540/)

## Reference screenshots

- https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/977880/ss_b3512f7576dbdd1e35dd3fb27a04f29174efb00d.600x338.jpg (Eastward)
- https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1594940/623dea3c94ca66719a29abd1919e7547a5cbec3d/ss_623dea3c94ca66719a29abd1919e7547a5cbec3d.600x338.jpg (Little Witch in the Woods)
- https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/977880/ss_2c7516dbcfba035a359a2eb7257356809a3f5eaa.600x338.jpg (Eastward)
- https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1055540/ss_a22817e259c4220cad0c25db315f417b6d3641b8.600x338.jpg (A Short Hike)

## How to spot it

- Environment pixels are dense and carefully shaded
- Layered atmospheric light conveys depth
- Shots have strong widescreen composition

## Techniques

- hand-pixelled environments
- palette-based light
- parallax camera

## Similar styles

- [Pixel anime / cyberpunk · 像素动漫 / 赛博朋克](https://homkathon.gokoding.com/styles/pixel-anime.md)
- [Cozy storybook pixel art · 温暖绘本像素](https://homkathon.gokoding.com/styles/cozy-pixel-storybook.md)
- [HD-2D · HD-2D](https://homkathon.gokoding.com/styles/hd-2d.md)

## Agent notes

1. Create background and foreground tiles at a fixed pixel scale and author distinct local colour palettes.
2. Use Nearest-filtered Godot sprites, low-resolution light overlays and slow camera parallax to preserve pixel clarity.

When done, screenshot the scene and put it next to the reference screenshots. Compare values first, then palette, then detail, and fix the biggest gap first. In a post-processing pass, convert colour to the display colour space exactly once; a missing conversion makes everything dark.
