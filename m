From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.watchdog: 2.1.2 -> 2.1.3
Date: Sun, 27 Jun 2021 17:40:21 +0000
Message-ID: <128324.c869200347@nixpkgs.nixlore.dev>
In-Reply-To: <128324@nixpkgs.nixlore.dev>
References: <128324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128324#issuecomment-869200347
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128324` at 749c4916 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  49 packages marked as broken and skipped:

- cassandra_2_1
- cassandra_2_2
- impressive
- libvmi
- odpdown
- opentsdb
- pig
- polymake
- processing
- python38Packages.caffe
- python38Packages.cnvkit
- python38Packages.dask-gateway
- python38Packages.dask-jobqueue
- python38Packages.dask-ml
- python38Packages.dask-mpi
- python38Packages.dask-xgboost
- python38Packages.datashader
- python38Packages.foundationdb51
- python38Packages.foundationdb52
- python38Packages.foundationdb60
- python38Packages.foundationdb61
- python38Packages.ignite
- python38Packages.pytorchWithCuda
- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.streamz
- python38Packages.stumpy
- python38Packages.tensorflowWithCuda
- python38Packages.textacy
- python39Packages.caffe
- python39Packages.cnvkit
- python39Packages.dask-gateway
- python39Packages.dask-jobqueue
- python39Packages.dask-mpi
- python39Packages.dask-xgboost
- python39Packages.foundationdb51
- python39Packages.foundationdb52
- python39Packages.foundationdb60
- python39Packages.foundationdb61
- python39Packages.ignite
- python39Packages.pytorchWithCuda
- python39Packages.streamz
- python39Packages.tensorflowWithCuda
- qemu_xen
- qemu_xen_4_10
- qubes-core-vchan-xen
- spark
- spring
- springLobby

  114 packages failed to build:

- archivy <https://gist.github.com/ff4440809d71f86b30387e57e15ff961>
- aws-sam-cli <https://gist.github.com/935f90dc68d2f89a5c425fffcfe82ec5>
- beancount <https://gist.github.com/ff7ad73ae221d4119d56dda5654e568d> (python38Packages.beancount)
- buku <https://gist.github.com/e00e658fd520745d508a0a6367ff29a4>
- coconut <https://gist.github.com/459230422ca88a65ad9224df42313aae> (python38Packages.coconut)
- datasette <https://gist.github.com/f82c5250ddea80d2bc844e5b474ef497> (python38Packages.datasette)
- fava <https://gist.github.com/82c58ace0a7eff8197145b9ce4bf3d97>
- glusterfs <https://gist.github.com/1c6488809d37a1f398fae3c6fac703e8>
- home-assistant <https://gist.github.com/7672151f3ea640bce03188d8925db656>
- hovercraft <https://gist.github.com/ef056d7dd5ddf45b3f8bb774fbeafb44>
- isso <https://gist.github.com/02f81c51879f294b4194ca4c442c2e7f>
- maestral <https://gist.github.com/600f6a853193b12ff78ef96b2eafaf64> (python38Packages.maestral)
- maestral-gui <https://gist.github.com/b25c50a4f02d060439ff3b3e1beee48b>
- markdown-pp <https://gist.github.com/35d85529d67ba6a358cc337c32f16ac0>
- mcy <https://gist.github.com/0bc34ec67ff35b74308c633840eb2762>
- mkdocs <https://gist.github.com/acb2efc8dd7e7c6f4a8bce2c40dfc584>
- octoprint <https://gist.github.com/efc9ac7a84754b65741a971174020698>
- pympress <https://gist.github.com/f72b0446316175bd749f6afea86a61da>
- python38Packages.Nikola <https://gist.github.com/5e845655a104ab43ca6ac50e93cb4219>
- python38Packages.acme <https://gist.github.com/86cd0c3a4af3415290ceaf90b352b339>
- python38Packages.aioeafm <https://gist.github.com/c75c3bf4a8d6e5b7ebfacd74afa362ef>
- python38Packages.backoff <https://gist.github.com/7c912e53da6428a3a8ff2a28345f4598>
- python38Packages.bpython <https://gist.github.com/cacd05bbc62363bf677eca9331bcff5f>
- python38Packages.datadog <https://gist.github.com/f4bc8118d86d0026cdc17400eb353318>
- python38Packages.django_extensions <https://gist.github.com/3661c422ea4686bd07c40015d766b10f>
- python38Packages.easywatch <https://gist.github.com/504b5ab5ec3f21ec77c8fc1e75ebb681>
- python38Packages.factory_boy <https://gist.github.com/e4b4699fce5b0abd6dd88159ba8fdfd8>
- python38Packages.flask <https://gist.github.com/2783338f2a6b97e5fe4df8f3c6d70979>
- python38Packages.flask-admin <https://gist.github.com/dfb07fb0e4bebee78ef508e03dba4d84>
- python38Packages.flask-api <https://gist.github.com/ec9b935e324e662db8d415dec51e3987>
- python38Packages.flask-babel <https://gist.github.com/a9e0610572c5d5e90d686132419476ba>
- python38Packages.flask-babelex <https://gist.github.com/1d7f96bcf1ccd7f44860b0903620d494>
- python38Packages.flask-bootstrap <https://gist.github.com/28c40a87cca2fa5278457766d79f230c>
- python38Packages.flask-caching <https://gist.github.com/043413a49f38448e0180a8020102b1c9>
- python38Packages.flask-compress <https://gist.github.com/2b206b35ac67b843d893507fde46ad72>
- python38Packages.flask-cors <https://gist.github.com/a2f98ff31291c390fde2d1ffc95555ba>
- python38Packages.flask-httpauth <https://gist.github.com/93e25d41e87e4606fac2a2b8c948fc43>
- python38Packages.flask-jwt-extended <https://gist.github.com/ac99422422e84b5703782087ff2db324>
- python38Packages.flask-limiter <https://gist.github.com/8e1b68f48f8ff5763961680cd4ad9feb>
- python38Packages.flask-mongoengine <https://gist.github.com/666513627a32197dd08f3efb95ca30a3>
- python38Packages.flask-paginate <https://gist.github.com/2131b47ea09f08c787a7aa28361be219>
- python38Packages.flask-restful <https://gist.github.com/04632379e252d0818012906d438be848>
- python38Packages.flask-restx <https://gist.github.com/30de31c02a70af1d17eb0196f23ac02a>
- python38Packages.flask-reverse-proxy-fix <https://gist.github.com/b5524304d94e72a9caf08ec3eab73938>
- python38Packages.flask_login <https://gist.github.com/142d07bf5b54b5f38cf820ee0d08cfcb>
- python38Packages.flask_mail <https://gist.github.com/6da5e734dbfcdf3457953041f1378092>
- python38Packages.flask_migrate <https://gist.github.com/ef295e7996b12f781e994323599b9331>
- python38Packages.flask_script <https://gist.github.com/797c0101613dd970b4eb8e154e27943f>
- python38Packages.flask_sqlalchemy <https://gist.github.com/bf39853efb8f467ffdfddd0b5596261a>
- python38Packages.flask_testing <https://gist.github.com/f26ccaec942306733dce8f7336c1c66c>
- python38Packages.flask_wtf <https://gist.github.com/9bd7e2fd2021afe0f7730922505658a4>
- python38Packages.flaskbabel <https://gist.github.com/4c25290b71bd8aef62467368ec72b06a>
- python38Packages.google-api-core <https://gist.github.com/384ab1e041f0261a9b9365fe55a41496>
- python38Packages.google-api-python-client <https://gist.github.com/c27c48271a40d54a8df07f28c9961996>
- python38Packages.google-auth <https://gist.github.com/34cd159cc1e1d8a860613d53b83e567e>
- python38Packages.google-auth-httplib2 <https://gist.github.com/08af8954b60a390046eec5c29c656558>
- python38Packages.google-auth-oauthlib <https://gist.github.com/afd80972528d9bee46c11e651e2e3882>
- python38Packages.google-cloud-pubsub <https://gist.github.com/9758880ca678545e2b9baab44511f51b>
- python38Packages.google-cloud-testutils <https://gist.github.com/1991e69e82e8d1c37ec7f91022b7eed4>
- python38Packages.hangups <https://gist.github.com/325f436a6da6a29233e9d1ade0dc5f98>
- python38Packages.hass-nabucasa <https://gist.github.com/e1b99fa3fbd342e39d78b3a7acd2bb1f>
- python38Packages.httpbin <https://gist.github.com/14d45c07d1943a128db9864db737d5f3>
- python38Packages.httplib2 <https://gist.github.com/2fa4a9a96f965ff21d3986e2708886ce>
- python38Packages.httpretty <https://gist.github.com/87a8771ded23b870f34e54d82aedaa8b>
- python38Packages.hupper <https://gist.github.com/c3fcb3861a61143bd7339024cc1f4602>
- python38Packages.ihatemoney <https://gist.github.com/8a4c83c3e1cdd650bf15163a37257dfa>
- python38Packages.klein <https://gist.github.com/334843fb19b15ce75830dfa1c26b6baa>
- python38Packages.lektor <https://gist.github.com/c2fce6ef5ebdc45b46a972ebcdfba80f>
- python38Packages.libsass <https://gist.github.com/d7f72cb2812df633be7f18f40799a7ba>
- python38Packages.mechanicalsoup <https://gist.github.com/cbe5fa13686b35da751bb8a244259bf0>
- python38Packages.moto <https://gist.github.com/837aa091117ee730e6550a7db6b66e0f>
- python38Packages.ndjson <https://gist.github.com/84f64b3979d8028ca9fc77360deaaa58>
- python38Packages.oauth2client <https://gist.github.com/817b3695f136a2a8d7a2ad114aad7f35>
- python38Packages.openapi-core <https://gist.github.com/750b6cb99821393587033ede9b1ac7e9>
- python38Packages.poetry <https://gist.github.com/0005296c6896915d44730a1fb20cb736>
- python38Packages.pubnub <https://gist.github.com/6e98b141978e5fbdfd65c185b04130e8>
- python38Packages.pyairnow <https://gist.github.com/3b0c080d0caf173ba476d624ac78b5bb>
- python38Packages.pygal <https://gist.github.com/e945f1e5b0ede672c8c8bc8ee6a1b920>
- python38Packages.pynx584 <https://gist.github.com/93daa41238d63f5630e6045ccef30c20>
- python38Packages.pyramid <https://gist.github.com/d6a6bf847eae18d954da7c480ba416bc>
- python38Packages.pytest-flask <https://gist.github.com/9235bdd5eb86b3c7e1d7a2c8d5e14a34>
- python38Packages.pytest-httpbin <https://gist.github.com/e22e5ea95fbe34ef8401c7aa61a98627>
- python38Packages.pytest-httpserver <https://gist.github.com/39812bac2f6aac04382c2aba45260dde>
- python38Packages.pytest-localserver <https://gist.github.com/b2043af2b3c4b8a1fbd3008ae3d9a340>
- python38Packages.pytest-randomly <https://gist.github.com/1950fb10919c2b82b1aaa7bf7c13415d>
- python38Packages.pytest-vcr <https://gist.github.com/a0722fd82166cdd3c55b181e342963ef>
- python38Packages.pytest-watch <https://gist.github.com/f0716aaa2abe5a5eab1222389dc2efa9>
- python38Packages.python-awair <https://gist.github.com/28ebfa4c27a4849cfb434f9d5b837ea4>
- python38Packages.python-miio <https://gist.github.com/816fa2eb9f11dc7e9228229276476b02>
- python38Packages.pywemo <https://gist.github.com/8ecb5d63667fd1242ef682212b0ad1ec>
- python38Packages.sendgrid <https://gist.github.com/817a8796de3f6052581dd1fbfb9eea07>
- spyder <https://gist.github.com/970e6f06f5dd39b60b0a7a9992398728> (python38Packages.spyder)
- python38Packages.sqlalchemy-continuum <https://gist.github.com/8ea9afdffbee06c1750b822294aa24ca>
- staticjinja <https://gist.github.com/34d7ab8d3f0a088c8c22fe9c4fb1f691> (python38Packages.staticjinja)
- python38Packages.tensorboard-plugin-profile <https://gist.github.com/d102d1758404224a858865ad2cf9d4f2>
- python38Packages.toonapi <https://gist.github.com/d33320aef3220c2f0dfdfdb12279b709>
- trytond <https://gist.github.com/9114aa48b704d807a09f8a4ccb2df449> (python38Packages.trytond)
- python38Packages.url-normalize <https://gist.github.com/62fe322d200e6fd1bed11bf39de8e0e4>
- python38Packages.vcrpy <https://gist.github.com/2e33eac68080140e1931286b83d462cb>
- python38Packages.watchdog <https://gist.github.com/5a1b0a1f8cf7a9c235e35f93d86aa7ae>
- python38Packages.werkzeug <https://gist.github.com/8a7a2812c9d460e20bb51bd8ad865c6f>
- python38Packages.wled <https://gist.github.com/52ad5de8f2adaae42fa3b493710de55d>
- python38Packages.yalexs <https://gist.github.com/7d2d8bdef4cf866bd755efbdbdc4035c>
- python39Packages.flask-restx <https://gist.github.com/3586898180d93938f32d3a31228131aa>
- python39Packages.ihatemoney <https://gist.github.com/f25822914cec952db0c3d0f70af31c86>
- python39Packages.klein <https://gist.github.com/f54ca426c660e1bd7ebfeb83f67d1cb0>
- python39Packages.libsass <https://gist.github.com/0d739fe4f63c4467c2b67ad2598700c4>
- python39Packages.sqlalchemy-continuum <https://gist.github.com/08a744f66187bc8b20ba2b4d2247b420>
- python39Packages.staticjinja <https://gist.github.com/1c4395cc19a9b3a6c022030fcb008c0d>
- python39Packages.trytond <https://gist.github.com/ed48be4296e875a58a4753bea65ee094>
- searx <https://gist.github.com/5d186cbc772d8b1f6bdddde773e19e1e>
- streamlit <https://gist.github.com/5e7c2cdc70c1141cdb0694c524882ed2>
- topydo <https://gist.github.com/6312bacfdd3450d1865e5bfe9dd7e511>
- updog <https://gist.github.com/01205cdfcb2a747787e6d4d88e89150d>

  1050 packages skipped due to time constraints:

- DisnixWebService
- R
- abcl
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- alerta-server
- alloy (alloy5)
- alloy4
- ansible_2_9 (python38Packages.ansible)
- antlr (antlr4 ,antlr4_8)
- ...

  43 packages built successfully:

- python39Packages.Nikola
- python39Packages.acme
- python39Packages.bpython
- python39Packages.coconut
- python39Packages.datasette
- python39Packages.django_extensions
- python39Packages.easywatch
- python39Packages.factory_boy
- python39Packages.flask
- python39Packages.flask-babel
- python39Packages.flask-cors
- python39Packages.flask-jwt-extended
- python39Packages.flask-restful
- python39Packages.flask-reverse-proxy-fix
- python39Packages.flask_login
- python39Packages.flask_mail
- python39Packages.flask_migrate
- python39Packages.flask_script
- python39Packages.flask_sqlalchemy
- python39Packages.flask_testing
- python39Packages.google-auth
- python39Packages.google-auth-oauthlib
- python39Packages.httplib2
- python39Packages.httpretty
- python39Packages.hupper
- python39Packages.lektor
- python39Packages.maestral
- python39Packages.moto
- python39Packages.ndjson
- python39Packages.oauth2client
- python39Packages.openapi-core
- python39Packages.poetry
- python39Packages.pygal
- python39Packages.pyramid
- python39Packages.pytest-flask
- python39Packages.pytest-httpserver
- python39Packages.pytest-localserver
- python39Packages.pytest-randomly
- python39Packages.pytest-watch
- python39Packages.sendgrid
- python39Packages.tensorboard-plugin-profile
- python39Packages.watchdog
- python39Packages.werkzeug

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 128324` at 749c4916 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages marked as broken and skipped:

- cassandra_2_1
- cassandra_2_2
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- impressive
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- odpdown
- opentsdb
- pig
- spark

  22 packages failed to build:

- archivy <https://gist.github.com/3b79875f1668c13eeefb4f8aee78f267>
- aws-sam-cli <https://gist.github.com/a02b4885e9b9a9a00fa9c9d4dee25a0e>
- buku <https://gist.github.com/528cbdc69abaabee8adf94002ea36026>
- certbot-full <https://gist.github.com/e6110089ab47032c056f2c6158393709>
- fava <https://gist.github.com/3b98fc7268262cb2c438d2388f73d91b>
- python38Packages.certbot-dns-cloudflare <https://gist.github.com/b528f7799e65cca770232e529a05623e>
- python38Packages.flask-admin <https://gist.github.com/a6b1e7852123a43f5619903807eee360>
- python38Packages.flask-restx <https://gist.github.com/207aa31e706b6c823d993530ed4a17b9>
- python38Packages.ihatemoney <https://gist.github.com/393920ce470385222952f90f87cae7f1>
- python38Packages.klein <https://gist.github.com/1ee8beb424a731bb7ddd6c4951d3c5b7>
- python38Packages.libsass <https://gist.github.com/c078592d5d05858bc038e4ea6dfe0bbe>
- spyder <https://gist.github.com/b8eb55e7c8676386d87c935c05eb57b2> (python38Packages.spyder)
- python38Packages.sqlalchemy-continuum <https://gist.github.com/0a26955882080412e94cdee979819b83>
- staticjinja <https://gist.github.com/54fee72d7165aaaf558b435c0faf58f6> (python38Packages.staticjinja)
- trytond <https://gist.github.com/cc0931a9ff2bc133630540bcd41a31a9> (python38Packages.trytond)
- python39Packages.flask-restx <https://gist.github.com/bbf67c6b2ee95e1075fbf9b39e29ff19>
- python39Packages.ihatemoney <https://gist.github.com/2057a096231d00e80a76951effa7d165>
- python39Packages.klein <https://gist.github.com/98f7bf2de232018cb8a84f1e3bf486be>
- python39Packages.libsass <https://gist.github.com/e94e53a22f38a734d18dc28d91658c72>
- python39Packages.sqlalchemy-continuum <https://gist.github.com/8d7c314fdab5e659f1b7d89e704534db>
- python39Packages.staticjinja <https://gist.github.com/0297d80d18fc7e710b0020f638ac3398>
- python39Packages.trytond <https://gist.github.com/4310a44dfee8a461ed34b9471f5eead2>

  1164 packages skipped due to time constraints:

- DisnixWebService
- R
- abcl
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- alerta-server
- alloy (alloy5)
- alloy4
- ansible_2_9 (python38Packages.ansible)
- antlr (antlr4 ,antlr4_8)
- ...

  139 packages built successfully:

- beancount (python38Packages.beancount)
- certbot (python38Packages.certbot)
- coconut (python38Packages.coconut)
- datasette (python38Packages.datasette)
- glusterfs
- hovercraft
- isso
- maestral (python38Packages.maestral)
- maestral-gui
- markdown-pp
- mcy
- mkdocs
- pympress
- python38Packages.Nikola
- python38Packages.acme
- python38Packages.aioeafm
- python38Packages.backoff
- python38Packages.bpython
- python38Packages.certbot-dns-rfc2136
- python38Packages.certbot-dns-route53
- python38Packages.datadog
- python38Packages.debugpy
- python38Packages.django_extensions
- python38Packages.easywatch
- python38Packages.factory_boy
- python38Packages.flask
- python38Packages.flask-api
- python38Packages.flask-babel
- python38Packages.flask-babelex
- python38Packages.flask-bootstrap
- python38Packages.flask-caching
- python38Packages.flask-compress
- python38Packages.flask-cors
- python38Packages.flask-httpauth
- python38Packages.flask-jwt-extended
- python38Packages.flask-limiter
- python38Packages.flask-mongoengine
- python38Packages.flask-paginate
- python38Packages.flask-restful
- python38Packages.flask-reverse-proxy-fix
- python38Packages.flask_login
- python38Packages.flask_mail
- python38Packages.flask_migrate
- python38Packages.flask_script
- python38Packages.flask_sqlalchemy
- python38Packages.flask_testing
- python38Packages.flask_wtf
- python38Packages.flaskbabel
- python38Packages.google-api-core
- python38Packages.google-api-python-client
- python38Packages.google-auth
- python38Packages.google-auth-httplib2
- python38Packages.google-auth-oauthlib
- python38Packages.google-cloud-pubsub
- python38Packages.google-cloud-testutils
- python38Packages.hangups
- python38Packages.hass-nabucasa
- python38Packages.httpbin
- python38Packages.httplib2
- python38Packages.httpretty
- python38Packages.hupper
- python38Packages.lektor
- python38Packages.mechanicalsoup
- python38Packages.moto
- python38Packages.ndjson
- python38Packages.oauth2client
- python38Packages.openapi-core
- python38Packages.poetry
- python38Packages.pubnub
- python38Packages.pyairnow
- python38Packages.pygal
- python38Packages.pynx584
- python38Packages.pyramid
- python38Packages.pytest-flask
- python38Packages.pytest-httpbin
- python38Packages.pytest-httpserver
- python38Packages.pytest-localserver
- python38Packages.pytest-randomly
- python38Packages.pytest-vcr
- python38Packages.pytest-watch
- python38Packages.python-awair
- python38Packages.python-miio
- python38Packages.pywemo
- python38Packages.sendgrid
- python38Packages.tensorboard-plugin-profile
- python38Packages.toonapi
- python38Packages.url-normalize
- python38Packages.vcrpy
- python38Packages.watchdog
- python38Packages.werkzeug
- python38Packages.wled
- python38Packages.yalexs
- python39Packages.Nikola
- python39Packages.acme
- python39Packages.bpython
- python39Packages.coconut
- python39Packages.datasette
- python39Packages.django_extensions
- python39Packages.easywatch
- python39Packages.factory_boy
- python39Packages.flask
- python39Packages.flask-babel
- python39Packages.flask-cors
- python39Packages.flask-jwt-extended
- python39Packages.flask-restful
- python39Packages.flask-reverse-proxy-fix
- python39Packages.flask_login
- python39Packages.flask_mail
- python39Packages.flask_migrate
- python39Packages.flask_script
- python39Packages.flask_sqlalchemy
- python39Packages.flask_testing
- python39Packages.google-auth
- python39Packages.google-auth-oauthlib
- python39Packages.httplib2
- python39Packages.httpretty
- python39Packages.hupper
- python39Packages.lektor
- python39Packages.maestral
- python39Packages.moto
- python39Packages.ndjson
- python39Packages.oauth2client
- python39Packages.openapi-core
- python39Packages.poetry
- python39Packages.pygal
- python39Packages.pyramid
- python39Packages.pytest-flask
- python39Packages.pytest-httpserver
- python39Packages.pytest-localserver
- python39Packages.pytest-randomly
- python39Packages.pytest-watch
- python39Packages.sendgrid
- python39Packages.tensorboard-plugin-profile
- python39Packages.watchdog
- python39Packages.werkzeug
- searx
- streamlit
- topydo
- updog

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
