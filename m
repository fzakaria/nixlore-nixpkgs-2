From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Flowblade
Date: Sun, 13 Jun 2021 02:12:57 +0000
Message-ID: <126569.c860139649@nixpkgs.nixlore.dev>
In-Reply-To: <126569@nixpkgs.nixlore.dev>
References: <126569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126569#issuecomment-860139649
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are also errors that filters and transitions are not found. Is that expected or can it be fixed?

  Console output```
Loading render profiles...
Loading filters...
MLT service frei0r.alphagrad not found.
MLT service frei0r.mask0mate not found.
MLT service frei0r.alphaspot not found.
MLT service frei0r.alpha0ps not found.
MLT service frei0r.select0r not found.
MLT service frei0r.spillsupress not found.
MLT service ladspa.1406 not found.
MLT service ladspa.1433 not found.
MLT service ladspa.1408 not found.
MLT service ladspa.1431 not found.
MLT service ladspa.1901 not found.
MLT service ladspa.1438 not found.
MLT service ladspa.1195 not found.
MLT service ladspa.1402 not found.
MLT service ladspa.1185 not found.
MLT service ladspa.1213 not found.
MLT service ladspa.1904 not found.
MLT service ladspa.1903 not found.
MLT service ladspa.1215 not found.
MLT service ladspa.1216 not found.
MLT service ladspa.1410 not found.
MLT service ladspa.1892 not found.
MLT service ladspa.1194 not found.
MLT service ladspa.1197 not found.
MLT service ladspa.1423 not found.
MLT service ladspa.1910 not found.
MLT service ladspa.1417 not found.
MLT service ladspa.1210 not found.
MLT service ladspa.1198 not found.
MLT service ladspa.1905 not found.
MLT service ladspa.1201 not found.
MLT service frei0r.glow not found.
MLT service frei0r.scanline0r not found.
MLT service frei0r.cartoon not found.
MLT service frei0r.vignette not found.
MLT service frei0r.emboss not found.
MLT service frei0r.dither not found.
MLT service frei0r.colorhalftone not found.
MLT service frei0r.softglow not found.
MLT service frei0r.pixeliz0r not found.
MLT service frei0r.squareblur not found.
MLT service frei0r.IIRblur not found.
MLT service frei0r.rgbnoise not found.
MLT service frei0r.contrast0r not found.
MLT service frei0r.saturat0r not found.
MLT service frei0r.hueshift0r not found.
MLT service frei0r.levels not found.
MLT service frei0r.coloradj_RGB not found.
MLT service frei0r.coloradj_RGB not found.
MLT service frei0r.colgate not found.
MLT service frei0r.cairogradient not found.
MLT service frei0r.cluster not found.
MLT service frei0r.threelay0r not found.
MLT service frei0r.threshold0r not found.
MLT service frei0r.primaries not found.
MLT service frei0r.colordistance not found.
MLT service frei0r.posterize not found.
MLT service frei0r.colortap not found.
MLT service frei0r.sigmoidaltransfer not found.
MLT service frei0r.tint0r not found.
MLT service frei0r.colorize not found.
MLT service frei0r.distort0r not found.
MLT service frei0r.defish0r not found.
MLT service frei0r.lenscorrection not found.
MLT service frei0r.nosync0r not found.
MLT service frei0r.cairoimagegrid not found.
MLT service frei0r.edgeglow not found.
MLT service frei0r.sobel not found.
MLT service frei0r.hqdn3d not found.
MLT service frei0r.sharpness not found.
MLT service frei0r.letterb0xed not found.
MLT service frei0r.baltan not found.
MLT service frei0r.vertigo not found.
MLT service frei0r.nervous not found.
MLT service frei0r.mask0mate not found.
Loading transitions...
MLT transition frei0r.cairoaffineblend not found.
MLT transition frei0r.cairoblend not found.
MLT transition frei0r.darken not found.
MLT transition frei0r.hardlight not found.
MLT transition frei0r.addition not found.
MLT transition frei0r.burn not found.
MLT transition frei0r.difference not found.
MLT transition frei0r.divide not found.
MLT transition frei0r.color_only not found.
MLT transition frei0r.dodge not found.
MLT transition frei0r.grain_extract not found.
MLT transition frei0r.grain_merge not found.
MLT transition frei0r.hue not found.
MLT transition frei0r.lighten not found.
MLT transition frei0r.multiply not found.
MLT transition frei0r.overlay not found.
MLT transition frei0r.saturation not found.
MLT transition frei0r.screen not found.
MLT transition frei0r.softlight not found.
MLT transition frei0r.subtract not found.
MLT transition frei0r.value not found.
MLT transition frei0r.alphaxor not found.
MLT transition frei0r.alphain not found.
MLT transition frei0r.alphaout not found.
  ```
