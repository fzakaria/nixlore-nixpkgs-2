From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.certifi: 2020.12.5 -> 2021.05.30
Date: Fri, 04 Jun 2021 09:25:03 +0000
Message-ID: <125632.c854527203@nixpkgs.nixlore.dev>
In-Reply-To: <125632@nixpkgs.nixlore.dev>
References: <125632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125632#issuecomment-854527203
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125632` at b53d3d26 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  84 packages marked as broken and skipped:

- cassandra_2_1
- cassandra_2_2
- deeptools
- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.osmosdr
- gnuradio3_7Packages.rds
- grass
- impressive
- libvmi
- linuxPackages_hardkernel_4_14.dpdk
- linuxPackages_hardkernel_latest.dpdk
- linuxPackages_testing_bcachefs.dpdk
- natron
- ocropus
- odpdown
- opentsdb
- pig
- polymake
- processing
- python38Packages.HTSeq
- python38Packages.caffe
- python38Packages.cnvkit
- python38Packages.dask-gateway
- python38Packages.dask-jobqueue
- python38Packages.dask-ml
- python38Packages.dask-mpi
- python38Packages.dask-xgboost
- python38Packages.datashader
- python38Packages.fipy
- python38Packages.foundationdb51
- python38Packages.foundationdb52
- python38Packages.foundationdb60
- python38Packages.foundationdb61
- python38Packages.ignite
- python38Packages.pygmt
- python38Packages.pymystem3
- python38Packages.python-csxcad
- python38Packages.python-openems
- python38Packages.pytorchWithCuda
- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.streamz
- python38Packages.stumpy
- python38Packages.tensorflowWithCuda
- python38Packages.textacy
- python38Packages.thinc
- python39Packages.HTSeq
- python39Packages.caffe
- python39Packages.cnvkit
- python39Packages.dask-gateway
- python39Packages.dask-jobqueue
- python39Packages.dask-mpi
- python39Packages.dask-xgboost
- python39Packages.fipy
- python39Packages.foundationdb51
- python39Packages.foundationdb52
- python39Packages.foundationdb60
- python39Packages.foundationdb61
- python39Packages.ignite
- python39Packages.pygmt
- python39Packages.pymystem3
- python39Packages.python-csxcad
- python39Packages.python-openems
- python39Packages.pytorchWithCuda
- python39Packages.streamz
- python39Packages.tensorflowWithCuda
- python39Packages.thinc
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light
- qlandkartegt
- qubes-core-vchan-xen
- rainbowstream
- spark
- spring
- springLobby
- truvari
- yosys-bluespec

  9729 packages skipped due to time constraints:

- DisnixWebService
- EBTKS
- R
- abcl
- acd-cli
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aerc
- afew
- agda-pkg
- ...

  13 packages built successfully:

- python38Packages.certifi
- python38Packages.factory_boy
- python38Packages.flask
- python38Packages.flask_sqlalchemy
- python38Packages.requests
- python38Packages.responses
- sphinx (python38Packages.sphinx)
- python38Packages.werkzeug
- python39Packages.certifi
- python39Packages.flask
- python39Packages.requests
- python39Packages.sphinx
- python39Packages.werkzeug

--------

Result of `nixpkgs-review pr 125632` at b53d3d26 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  28 packages marked as broken and skipped:

- cassandra_2_1
- cassandra_2_2
- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- gnuradio3_7Packages.nacl
- gnuradio3_7Packages.osmosdr
- gnuradio3_7Packages.rds
- googleearth-pro
- grass
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- impressive
- linuxPackages_hardkernel_4_14.dpdk
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.dpdk
- linuxPackages_hardkernel_latest.virtualbox
- natron
- ocropus
- odpdown
- opentsdb
- pig
- rainbowstream
- spark

  9982 packages skipped due to time constraints:

- DisnixWebService
- EBTKS
- R
- abcl
- acd-cli
- acousticbrainz-client
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aerc
- afew
- ...

  17 packages built successfully:

- carddav-util
- nimbo
- python38Packages.betamax
- python38Packages.certifi
- python38Packages.factory_boy
- python38Packages.flask
- python38Packages.flask_sqlalchemy
- python38Packages.requests
- python38Packages.responses
- sphinx (python38Packages.sphinx)
- python38Packages.werkzeug
- python39Packages.certifi
- python39Packages.flask
- python39Packages.requests
- python39Packages.sphinx
- python39Packages.werkzeug
- update-python-libraries
