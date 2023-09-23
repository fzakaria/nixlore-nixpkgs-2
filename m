From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "sundials: 6.6.0 -> 6.6.1"
Date: Sat, 23 Sep 2023 05:26:15 +0000
Message-ID: <256813.c1732219166@nixpkgs.nixlore.dev>
In-Reply-To: <256813@nixpkgs.nixlore.dev>
References: <256813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256813#issuecomment-1732219166
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 256813` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- octavePackages.fem-fenics
- octavePackages.image-acquisition
- octavePackages.level-set
- octavePackages.parallel
- octavePackages.sparsersb
- octavePackages.tisean
- octavePackages.vibes
- octavePackages.vrml

  4 packages failed to build:

- python310Packages.scikits-odes
- python310Packages.scikits-odes.dist
- python311Packages.scikits-odes
- python311Packages.scikits-odes.dist

  78 packages built:

- gama
- jupyter-all
- jupyter-all.dist
- librsb
- minc_widgets
- octave
- octaveFull
- octavePackages.arduino
- octavePackages.audio
- octavePackages.bim
- octavePackages.bsltl
- octavePackages.cgi
- octavePackages.communications
- octavePackages.control
- octavePackages.data-smoothing
- octavePackages.database
- octavePackages.dataframe
- octavePackages.dicom
- octavePackages.divand
- octavePackages.doctest
- octavePackages.econometrics
- octavePackages.financial
- octavePackages.fits
- octavePackages.fpl
- octavePackages.fuzzy-logic-toolkit
- octavePackages.ga
- octavePackages.general
- octavePackages.generate_html
- octavePackages.geometry
- octavePackages.gsl
- octavePackages.image
- octavePackages.instrument-control
- octavePackages.interval
- octavePackages.io
- octavePackages.linear-algebra
- octavePackages.lssa
- octavePackages.ltfat
- octavePackages.mapping
- octavePackages.matgeom
- octavePackages.miscellaneous
- octavePackages.msh
- octavePackages.mvn
- octavePackages.nan
- octavePackages.ncarray
- octavePackages.netcdf
- octavePackages.nurbs
- octavePackages.ocl
- octavePackages.octclip
- octavePackages.octproj
- octavePackages.optics
- octavePackages.optim
- octavePackages.optiminterp
- octavePackages.quaternion
- octavePackages.queueing
- octavePackages.signal
- octavePackages.sockets
- octavePackages.splines
- octavePackages.statistics
- octavePackages.stk
- octavePackages.strings
- octavePackages.struct
- octavePackages.symbolic
- octavePackages.tsa
- octavePackages.video
- octavePackages.windows
- octavePackages.zeromq
- openems
- python310Packages.python-csxcad
- python310Packages.python-csxcad.dist
- python310Packages.python-openems
- python310Packages.python-openems.dist
- python311Packages.python-csxcad
- python311Packages.python-csxcad.dist
- python311Packages.python-openems
- python311Packages.python-openems.dist
- sundials
- sundials.examples
- vpv
