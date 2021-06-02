From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tk-8_6: fix hash after tcl-8_6 update
Date: Wed, 02 Jun 2021 01:38:15 +0000
Message-ID: <125307.c852644174@nixpkgs.nixlore.dev>
In-Reply-To: <125307@nixpkgs.nixlore.dev>
References: <125307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125307#issuecomment-852644174
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125307` at b0c69a09 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  50 packages marked as broken and skipped:

- OVMF-CSM
- cassandra_2_1
- cassandra_2_2
- deeptools
- gtmess
- hydrus
- impressive
- ocropus
- odpdown
- opentsdb
- pig
- polymake
- processing
- python38Packages.HTSeq
- python38Packages.caffe
- python38Packages.cnvkit
- python38Packages.dask-xgboost
- python38Packages.datashader
- python38Packages.fipy
- python38Packages.foundationdb51
- python38Packages.foundationdb52
- python38Packages.foundationdb60
- python38Packages.foundationdb61
- python38Packages.foxdot
- python38Packages.ignite
- python38Packages.python-csxcad
- python38Packages.python-openems
- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.textacy
- python38Packages.thinc
- python39Packages.HTSeq
- python39Packages.caffe
- python39Packages.cnvkit
- python39Packages.dask-xgboost
- python39Packages.fipy
- python39Packages.foundationdb51
- python39Packages.foundationdb52
- python39Packages.foundationdb60
- python39Packages.foundationdb61
- python39Packages.foxdot
- python39Packages.ignite
- python39Packages.python-csxcad
- python39Packages.python-openems
- python39Packages.thinc
- scribus
- spark
- spring
- springLobby
- yosys-bluespec

  14 packages failed to build:

- asciidoc-full-with-plugins <https://gist.github.com/c5f74580e027f183e6cd1588e077668a>
- fop <https://gist.github.com/fd276b5e9394d897072a44a22c2157a5>
- helmholtz <https://gist.github.com/a864d272cc550ebfce6faefec0f43e43>
- igraph <https://gist.github.com/a449d950015390d58dc571d3cf4c9deb>
- python38Packages.descartes <https://gist.github.com/22c2c7f58cb8e2dcd2660726617e29d3>
- python38Packages.kmapper <https://gist.github.com/7520678ee639be17c7ac687f0588768d>
- python38Packages.mlxtend <https://gist.github.com/df0862ce912abf91521467c26633ba77>
- python38Packages.python-igraph <https://gist.github.com/cc1369cc4fa6e8e3a20a05078233dab4>
- python38Packages.spyder-kernels_0_5 <https://gist.github.com/9ffff76bd1ab2a3eea98cdbf808cd94c>
- python38Packages.trackpy <https://gist.github.com/fa442cbe328ed77c5332802b7ef605cb>
- python39Packages.basemap <https://gist.github.com/f39107636337a68c5c06a37130154031>
- python39Packages.descartes <https://gist.github.com/c4805461ffd4e4c1bae59a67e6209c1d>
- python39Packages.python-igraph <https://gist.github.com/1ae8b4e1486b5d21829082a2e21d390e>
- python39Packages.trackpy <https://gist.github.com/be0d648d7e9c72664c75f4bf75ef19ac>

  595 packages skipped due to time constraints:

- DisnixWebService
- OVMF
- OVMF-secureBoot
- R
- abcl
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aiodnsbrute
- alloy (alloy5)
- alloy4
- ...

  121 packages built successfully:

- anki
- cbrowser
- corrscope
- flatcam
- graph-cli
- image-analyzer
- itktcl
- jre8 (jre8_headless)
- mnemosyne
- mrpeach
- puredata
- puremapping
- pyspread
- python38Packages.Pmw
- python38Packages.Pweave
- python38Packages.androguard
- python38Packages.ase
- python38Packages.castepxbin
- python38Packages.colorcet
- python38Packages.deap
- python38Packages.dufte
- python38Packages.flametree
- python38Packages.fonttools
- python38Packages.genome-collector
- python38Packages.glymur
- python38Packages.gtts
- python38Packages.holoviews
- python38Packages.imagecorruptions
- python38Packages.ipympl
- python38Packages.librosa
- python38Packages.lightning
- python38Packages.matplotlib
- python38Packages.memory_profiler
- python38Packages.monty
- python38Packages.moviepy
- python38Packages.mplfinance
- python38Packages.nbval
- python38Packages.osmpythontools
- python38Packages.panel
- python38Packages.parfive
- python38Packages.persim
- python38Packages.phik
- python38Packages.pims
- python38Packages.pint
- python38Packages.proglog
- python38Packages.pyalgotrade
- python38Packages.pycm
- python38Packages.pymatgen
- python38Packages.pyregion
- python38Packages.pyspice
- python38Packages.pytest-astropy
- python38Packages.pytest-astropy-header
- python38Packages.pytest-mpl
- python38Packages.pytest-regressions
- python38Packages.pytomlpp
- python38Packages.regional
- python38Packages.ripser
- python38Packages.scapy
- python38Packages.scikitimage
- python38Packages.seaborn
- python38Packages.showit
- python38Packages.tadasets
- python38Packages.tkinter
- python38Packages.tqdm
- twine (python38Packages.twine)
- python38Packages.vidstab
- python39Packages.Pweave
- python39Packages.androguard
- python39Packages.ase
- python39Packages.castepxbin
- python39Packages.colorcet
- python39Packages.deap
- python39Packages.dufte
- python39Packages.flametree
- python39Packages.fonttools
- python39Packages.genome-collector
- python39Packages.glymur
- python39Packages.holoviews
- python39Packages.imagecorruptions
- python39Packages.ipympl
- python39Packages.lightning
- python39Packages.matplotlib
- python39Packages.memory_profiler
- python39Packages.monty
- python39Packages.mplfinance
- python39Packages.nbval
- python39Packages.osmpythontools
- python39Packages.panel
- python39Packages.parfive
- python39Packages.persim
- python39Packages.proglog
- python39Packages.pyalgotrade
- python39Packages.pycm
- python39Packages.pycocotools
- python39Packages.pymatgen
- python39Packages.pyregion
- python39Packages.pyspice
- python39Packages.pytest-astropy
- python39Packages.pytest-astropy-header
- python39Packages.pytest-mpl
- python39Packages.pytest-regressions
- python39Packages.pytomlpp
- python39Packages.regional
- python39Packages.scapy
- python39Packages.scikitimage
- python39Packages.seaborn
- python39Packages.showit
- python39Packages.spyder-kernels_0_5
- python39Packages.tadasets
- python39Packages.tkinter
- python39Packages.tqdm
- python39Packages.vidstab
- remind
- tartube
- tclreadline
- tix
- tk (tk-8_6)
- tkcvs
- uudeview
- vkeybd
- wordnet

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 125307` at b0c69a09 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  17 packages marked as broken and skipped:

- cassandra_2_1
- cassandra_2_2
- gtmess
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- hydrus
- impressive
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- ocropus
- odpdown
- opentsdb
- pig
- scribus
- spark

  9 packages failed to build:

- python38Packages.descartes <https://gist.github.com/9f4f74bd9587a0bd8b421adec556d7af>
- python38Packages.mlxtend <https://gist.github.com/e49e6f206c649dd9146fa14128d0a934>
- python38Packages.trackpy <https://gist.github.com/933aa47bf17a934903a24ae684465f07>
- python39Packages.basemap <https://gist.github.com/fa5cc78f268a0f7a4e7048ab855f7b3e>
- python39Packages.descartes <https://gist.github.com/efa97f84e4f71da71f99b6e3fd64be76>
- python39Packages.geopandas <https://gist.github.com/87bef766ddb8fd122a99ee2a0530aceb>
- python39Packages.osmnx <https://gist.github.com/dbd49452f751d553e6f6c3bf8e7944d2>
- python39Packages.trackpy <https://gist.github.com/eaff9c88adf8abca5904e84e0ee3c950>
- scilab <https://gist.github.com/f56f25309ed2dfbebf721e30d3f8cc43>

  730 packages skipped due to time constraints:

- DisnixWebService
- OVMF
- OVMF-CSM
- OVMF-secureBoot
- R
- abcl
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aiodnsbrute
- alloy (alloy5)
- ...

  107 packages built successfully:

- anki
- cbrowser
- corrscope
- deeptools
- fop
- fxlinuxprintutil
- gradle (gradle_7)
- graph-cli
- helmholtz
- image-analyzer
- jre8
- lc3tools
- liberation_ttf (liberation_ttf_v2)
- mrpeach
- pdftk
- puredata
- puremapping
- python38Packages.Pmw
- python38Packages.Pweave
- python38Packages.androguard
- python38Packages.ase
- python38Packages.castepxbin
- python38Packages.colorcet
- python38Packages.deap
- python38Packages.dufte
- python38Packages.flametree
- python38Packages.fonttools
- python38Packages.genome-collector
- python38Packages.gtts
- python38Packages.holoviews
- python38Packages.ipympl
- python38Packages.librosa
- python38Packages.lightning
- python38Packages.matplotlib
- python38Packages.memory_profiler
- python38Packages.monty
- python38Packages.moviepy
- python38Packages.mplfinance
- python38Packages.osmpythontools
- python38Packages.panel
- python38Packages.parfive
- python38Packages.persim
- python38Packages.phik
- python38Packages.pint
- python38Packages.proglog
- python38Packages.pycm
- python38Packages.pymatgen
- python38Packages.pyspice
- python38Packages.pytest-mpl
- python38Packages.pytest-regressions
- python38Packages.pytomlpp
- python38Packages.regional
- python38Packages.ripser
- python38Packages.scapy
- python38Packages.seaborn
- python38Packages.showit
- python38Packages.spyder-kernels_0_5
- python38Packages.tadasets
- python38Packages.thinc
- python38Packages.tkinter
- python38Packages.tqdm
- twine (python38Packages.twine)
- python38Packages.vidstab
- python39Packages.Pweave
- python39Packages.androguard
- python39Packages.ase
- python39Packages.castepxbin
- python39Packages.colorcet
- python39Packages.deap
- python39Packages.dufte
- python39Packages.flametree
- python39Packages.fonttools
- python39Packages.genome-collector
- python39Packages.holoviews
- python39Packages.ipympl
- python39Packages.lightning
- python39Packages.matplotlib
- python39Packages.memory_profiler
- python39Packages.monty
- python39Packages.mplfinance
- python39Packages.osmpythontools
- python39Packages.panel
- python39Packages.parfive
- python39Packages.persim
- python39Packages.proglog
- python39Packages.pycm
- python39Packages.pymatgen
- python39Packages.pyspice
- python39Packages.pytest-mpl
- python39Packages.pytest-regressions
- python39Packages.pytomlpp
- python39Packages.regional
- python39Packages.seaborn
- python39Packages.showit
- python39Packages.spyder-kernels_0_5
- python39Packages.tadasets
- python39Packages.tkinter
- python39Packages.tqdm
- python39Packages.vidstab
- remind
- tartube
- tix
- tk (tk-8_6)
- tkcvs
- vkeybd
- wordnet
- wyrd

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
