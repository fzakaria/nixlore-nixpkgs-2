From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.astropy-extension-helpers: fix version number
Date: Tue, 08 Feb 2022 19:14:28 +0000
Message-ID: <158650.r876534424@nixpkgs.nixlore.dev>
In-Reply-To: <158650@nixpkgs.nixlore.dev>
References: <158650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158650#pullrequestreview-876534424
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/158650

2 packages failed to build:
python310Packages.spectral-cube python39Packages.spectral-cube

30 packages built:
python310Packages.aplpy python310Packages.asdf python310Packages.astropy python310Packages.astropy-extension-helpers python310Packages.astropy-healpix python310Packages.astroquery python310Packages.casa-formats-io python310Packages.drms python310Packages.pyavm python310Packages.pyregion python310Packages.pytest-astropy python310Packages.pytest-astropy-header python310Packages.radio_beam python310Packages.reproject python310Packages.sunpy python39Packages.aplpy python39Packages.asdf python39Packages.astropy python39Packages.astropy-extension-helpers python39Packages.astropy-healpix python39Packages.astroquery python39Packages.casa-formats-io python39Packages.drms python39Packages.pyavm python39Packages.pyregion python39Packages.pytest-astropy python39Packages.pytest-astropy-header python39Packages.radio_beam python39Packages.reproject python39Packages.sunpy
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
