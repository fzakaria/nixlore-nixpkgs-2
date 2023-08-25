From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Fix some more issues on staging-next related to Python bootstrap changes
Date: Fri, 25 Aug 2023 18:49:38 +0000
Message-ID: <251240.c1693794010@nixpkgs.nixlore.dev>
In-Reply-To: <251240@nixpkgs.nixlore.dev>
References: <251240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251240#issuecomment-1693794010
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 251240` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- chatgpt-retrieval-plugin
- chatgpt-retrieval-plugin.dist
- python310Packages.sunpy
- python310Packages.sunpy.dist
- python311Packages.sunpy
- python311Packages.sunpy.dist

  10 packages failed to build:

- python310Packages.aplpy
- python310Packages.aplpy.dist
- python310Packages.spectral-cube
- python310Packages.spectral-cube.dist
- python310Packages.stim
- python310Packages.stim.dist
- python311Packages.aplpy
- python311Packages.aplpy.dist
- python311Packages.spectral-cube
- python311Packages.spectral-cube.dist

  77 packages built:

- apostrophe
- home-assistant-component-tests.airvisual
- home-assistant-component-tests.airvisual_pro
- python310Packages.ax
- python310Packages.ax.dist
- python310Packages.botorch
- python310Packages.botorch.dist
- python310Packages.drms
- python310Packages.drms.dist
- python310Packages.fe25519
- python310Packages.fe25519.dist
- python310Packages.fountains
- python310Packages.fountains.dist
- python310Packages.ge25519
- python310Packages.ge25519.dist
- python310Packages.gpytorch
- python310Packages.gpytorch.dist
- python310Packages.mip
- python310Packages.mip.dist
- python310Packages.osmnx
- python310Packages.osmnx.dist
- python310Packages.pint-pandas
- python310Packages.pint-pandas.dist
- python310Packages.proxy-py
- python310Packages.proxy-py.dist
- python310Packages.pyairvisual
- python310Packages.pyairvisual.dist
- python310Packages.pymilvus
- python310Packages.pymilvus.dist
- python310Packages.pypandoc
- python310Packages.pypandoc.dist
- python310Packages.pytrends
- python310Packages.pytrends.dist
- python310Packages.rasterio
- python310Packages.rasterio.dist
- python310Packages.reproject
- python310Packages.reproject.dist
- python310Packages.unstructured
- python310Packages.unstructured.dist
- python311Packages.ax
- python311Packages.ax.dist
- python311Packages.botorch
- python311Packages.botorch.dist
- python311Packages.drms
- python311Packages.drms.dist
- python311Packages.fe25519
- python311Packages.fe25519.dist
- python311Packages.fountains
- python311Packages.fountains.dist
- python311Packages.ge25519
- python311Packages.ge25519.dist
- python311Packages.gpytorch
- python311Packages.gpytorch.dist
- python311Packages.mip
- python311Packages.mip.dist
- python311Packages.osmnx
- python311Packages.osmnx.dist
- python311Packages.pint-pandas
- python311Packages.pint-pandas.dist
- python311Packages.proxy-py
- python311Packages.proxy-py.dist
- python311Packages.pyairvisual
- python311Packages.pyairvisual.dist
- python311Packages.pymilvus
- python311Packages.pymilvus.dist
- python311Packages.pypandoc
- python311Packages.pypandoc.dist
- python311Packages.pytrends
- python311Packages.pytrends.dist
- python311Packages.rasterio
- python311Packages.rasterio.dist
- python311Packages.reproject
- python311Packages.reproject.dist
- python311Packages.unstructured
- python311Packages.unstructured.dist
- wayback-machine-archiver
- wayback-machine-archiver.dist
