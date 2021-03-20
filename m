From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python3Packages.django_2: 2.2.18 -> 2.2.19
Date: Sat, 20 Mar 2021 17:28:05 +0000
Message-ID: <117037.c803430401@nixpkgs.nixlore.dev>
In-Reply-To: <117037@nixpkgs.nixlore.dev>
References: <117037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117037#issuecomment-803430401
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117037` at c63208e5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  559 packages marked as broken and skipped:

- adobe-reader
- agdaPackages.iowa-stdlib
- aldor
- aliceml
- amule
- amuleDaemon
- amuleGui
- aqemu
- atom-beta
- autotrace
- ...

  24 packages failed to build:

- python38Packages.arrow <https://gist.github.com/222c05303ebb106fdbfa2bdfa78665db>
- python38Packages.django-q <https://gist.github.com/afdfbc66f85a2f2c3b22efb27304fff0>
- python38Packages.drf-yasg <https://gist.github.com/4a8c35db6c549d372ae59a66d8fae2a6>
- python38Packages.google-api-core <https://gist.github.com/a9db9f8f1466f3b3b83d127657e64975>
- python38Packages.google-auth <https://gist.github.com/69a01e600c8e8aff1b85150569756a48>
- python38Packages.google-cloud-core <https://gist.github.com/6920d97db701f7f99089e19c754aa005>
- python38Packages.google-cloud-error-reporting <https://gist.github.com/7d140c650816c9669db145e33a98d13f>
- python38Packages.google-cloud-logging <https://gist.github.com/9b4a9c5a0751f7e6e84e2653b5c935ec>
- python38Packages.google-cloud-testutils <https://gist.github.com/c28a30894234450314918702cad20901>
- python38Packages.graphite-web <https://gist.github.com/2d7235d390d37b80731ab932b78eab0c>
- python38Packages.jeepney <https://gist.github.com/a2bf26a4c8c74fbc0cfa3cbc0a2fe163>
- python38Packages.keyring <https://gist.github.com/6ce3e63899d79cd9eb368ab40f1a3117>
- python38Packages.poetry <https://gist.github.com/592f5d621eeb2a284bbab667f6a47f1b>
- python38Packages.rich <https://gist.github.com/eef5c6055775f3fbb0ca92ac1e9b6b24>
- python38Packages.secretstorage <https://gist.github.com/acd2584bb8064fbf05e3c9ab4082638a>
- python39Packages.arrow <https://gist.github.com/2cd189a5862db4eea56c6c5d08f72a19>
- python39Packages.django-q <https://gist.github.com/c1bdbaf377bab99b896550452106866b>
- python39Packages.jeepney <https://gist.github.com/043501c436f0039e9b03680695f1e44d>
- python39Packages.keyring <https://gist.github.com/1099edb6dd7e9bb559a0d5cb83aec184>
- python39Packages.poetry <https://gist.github.com/e66b442029c08aa550f88733bbc8c22b>
- python39Packages.rich <https://gist.github.com/013bbf875d2241e9347848922aa98288>
- python39Packages.secretstorage <https://gist.github.com/f5c88cbb2612b476314a8f0ed37dd978>
- python39Packages.trio <https://gist.github.com/543eb3e02bb5046d4c15e70eb09cd888>
- python38Packages.trio <https://gist.github.com/4345eb2f71fb744060e3765e233f0a08>

  7300 packages skipped due to time constraints:

- AusweisApp2
- Fabric
- MIDIVisualizer
- OSCAR
- R
- SDL_Pango
- SDL_mixer
- Sylk
- _1password-gui
- abcl
- ...

  160 packages built successfully:

- asciidoctor <https://gist.github.com/a90eb48561d217792d8bc11fe2246468>
- cargo <https://gist.github.com/194f1cdf451053c4f2a9f823b0c4c556>
- djvulibre <https://gist.github.com/f71024faa0333326baa673140fb4ee26>
- gi-docgen <https://gist.github.com/c15d25cab3c52a89973c8b9d45b483e8>
- git <https://gist.github.com/05631c583a78796028e63054d90b781d>
- librsvg <https://gist.github.com/142ba1c8d26a6c6cc612d2d4e01aea8c> (gnome3.librsvg)
- graphviz
- mkdocs <https://gist.github.com/eb49ec33c24da155c3cc4173977f849e>
- pango <https://gist.github.com/b8dcd158318141ebdc74caa27d08a0b0>
- python38Packages.GitPython <https://gist.github.com/2d691f4caa2dc2201ef23301ca8f761a>
- python38Packages.autobahn <https://gist.github.com/685edc1b4e462eeba8ff42d81bc35d08>
- python38Packages.buildbot-worker <https://gist.github.com/5996cadcac5304dc9394e351e4ea8968>
- python38Packages.cfn-lint <https://gist.github.com/00c13c21cd224ea306a5cbf789d70dc0>
- python38Packages.coreapi <https://gist.github.com/8cb8e48e03d2ccd02b8704974e1dedce>
- python38Packages.cryptography <https://gist.github.com/3342e3a361411d3cdc6fe52f70f173f0>
- python38Packages.dateparser <https://gist.github.com/b5a84c0f61ee33883d95e667a552364f>
- python38Packages.django <https://gist.github.com/5cc26bcfc4befbc7c58346bb718931d4> (python38Packages.django_2)
- python38Packages.django-allauth <https://gist.github.com/8ed23ddeee4b3c8244577ac0f2e36feb>
- python38Packages.django-auth-ldap <https://gist.github.com/b193256a43f8a52d867de9e137a8bed6>
- python38Packages.django-configurations <https://gist.github.com/bbe7ac71b070cd7662d78b5b49da1bc2>
- python38Packages.django-cors-headers <https://gist.github.com/57dd530fdc325891a635113edf29c179>
- python38Packages.django-csp <https://gist.github.com/2eab82410c69405e5e7aa170e57eda35>
- python38Packages.django-discover-runner <https://gist.github.com/5217a90359d6efe450cb51cf65b9adab>
- python38Packages.django-dynamic-preferences <https://gist.github.com/c3a1e74643f5642f2e390a55ed6653b5>
- python38Packages.django-haystack <https://gist.github.com/f2706b192d461b330833b5f24bcb79b0>
- python38Packages.django-ipware <https://gist.github.com/be1c2f9c1d644276fef8b6dbf636fcf2>
- python38Packages.django-jinja <https://gist.github.com/a72b91249ee4d1bae0087162e66dc79d>
- python38Packages.django-logentry-admin <https://gist.github.com/2699e581c78c6b611035b796bd86897f>
- python38Packages.django-mailman3 <https://gist.github.com/1eccce89ec30b993b84813747b4015c9>
- python38Packages.django-multiselectfield <https://gist.github.com/de25c68950277e740c12043fda3d8a79>
- python38Packages.django-oauth-toolkit <https://gist.github.com/bfef657256fc868549c6c0d7f656fd85>
- python38Packages.django-picklefield <https://gist.github.com/ea1464b2a12ef9ce04cab4c92fe26354>
- python38Packages.django-postgresql-netfields <https://gist.github.com/4b685e930de382b256f965fec6c31570>
- python38Packages.django-rest-auth <https://gist.github.com/97fa5c40a81816f44a8999cdec0dfa2e>
- python38Packages.django-sesame <https://gist.github.com/c0194fc33a587372ed2c35b3d749a465>
- python38Packages.django-sr <https://gist.github.com/ec7d285d35b545934c01382bf9e1a639>
- python38Packages.django-widget-tweaks <https://gist.github.com/eb4cb37b1a7131993ca0ce3aeaeb93da>
- python38Packages.django_appconf <https://gist.github.com/2e1d9b40343a5bd69f46fb9ef9a1c56c>
- python38Packages.django_classytags <https://gist.github.com/73e7cab4ccf78ea3dbb2c71369ac2820>
- python38Packages.django_colorful <https://gist.github.com/adc868be15aad35b6110fd7a9e6e88ce>
- python38Packages.django_compat <https://gist.github.com/507db1c201e33ca66cc94441692848ff>
- python38Packages.django_compressor <https://gist.github.com/6a83ab1ea2d0bf4863b372c72696ec59>
- python38Packages.django_environ <https://gist.github.com/3768a4e1e3249204d88984b217a35759>
- python38Packages.django_hijack <https://gist.github.com/a523700c349cc7ce9c3c70a6324d7b71>
- python38Packages.django_hijack_admin <https://gist.github.com/7761f132da114573a6cde9e960e38414>
- python38Packages.django_nose <https://gist.github.com/fae0dc0cef363f3d55ef3e05fe930513>
- python38Packages.django_reversion <https://gist.github.com/fdb6242acf52d01cd08e03e596ada594>
- python38Packages.django_tagging <https://gist.github.com/883a444d87dcd28b2e987ccfc2c7ffb7>
- python38Packages.django_treebeard <https://gist.github.com/146e92f74b5caca2b078944fb3f3161b>
- python38Packages.djangoql <https://gist.github.com/759ddc80fcf64c4f2c19946b88829537>
- python38Packages.djangorestframework <https://gist.github.com/6a7b9bcc105ebb9fdcdb0a326cad2741>
- python38Packages.djangorestframework-jwt <https://gist.github.com/9831f4147404953555fd5867430cf55f>
- python38Packages.docker <https://gist.github.com/4f4565e64c802f4554693ae4d466de0d>
- python38Packages.factory_boy <https://gist.github.com/e47172664e4aa6eb0de3269020f39449>
- python38Packages.httplib2 <https://gist.github.com/124048b3acc9a8d50e2b18a6162ca56f>
- python38Packages.httpretty <https://gist.github.com/dca196cc15ac0ddc89384ea7c529bc82>
- python38Packages.libthumbor <https://gist.github.com/76ac49fe3be10137298928fb9fabf3ff>
- python38Packages.livereload <https://gist.github.com/f643cfd1deba9841d2b0f7026dda5856>
- python38Packages.mailmanclient <https://gist.github.com/67d2c1c4c7bf3b8234e5e7785d1fb5df>
- python38Packages.oauth2client <https://gist.github.com/e3e9720c1b5da0290b9d664e6eea4a94>
- python38Packages.oauthlib <https://gist.github.com/fcaf27662c71f5ec98b4304763df5cc2>
- python38Packages.paramiko <https://gist.github.com/ca107430aed5d2cce7d36bbeafe6d94c>
- python38Packages.pydot <https://gist.github.com/1aae29c7cf67fb668a686274abcc5f2f>
- python38Packages.pyjwt <https://gist.github.com/4ad87b0f1a6a944dc477928fa96fae6d>
- python38Packages.pyopenssl <https://gist.github.com/4da5a315ae3407977fdcdb8c6aea731b>
- python38Packages.pypugjs <https://gist.github.com/9dd8392d70a5fef961574786e96e42ea>
- python38Packages.pytest-django <https://gist.github.com/cf569ce500b06c64a796eea156cd9c46>
- python38Packages.pytest-fixture-config <https://gist.github.com/30015503ed36104e396830767f872bf0>
- python38Packages.pytest-randomly <https://gist.github.com/7c6737d57cd150b52723a0de9f951e73>
- python38Packages.pytest-shutil <https://gist.github.com/5005a948ef830996bc63b42ddf65d61e>
- python38Packages.pytest-virtualenv <https://gist.github.com/105857fcc7af60a714062d80d15eb773>
- python38Packages.python-jose <https://gist.github.com/9fea2887334cc64d202b3891ae27f151>
- python38Packages.requests-toolbelt <https://gist.github.com/8aabe8cd3b5ca1fa4b74f9f86515f8a1> (python38Packages.requests_toolbelt)
- python38Packages.requests_oauthlib <https://gist.github.com/469536302bce2b7abab0df77780ffd56>
- python38Packages.service-identity <https://gist.github.com/4767f7af062692c971c4c374cef389e5>
- python38Packages.setuptools-git <https://gist.github.com/145f2a8c9cc691caf9b71ba1f18cec6a>
- python38Packages.setuptoolsTrial <https://gist.github.com/de38c1dc14aba21520027d1c5cff55f5>
- python38Packages.sshpubkeys <https://gist.github.com/581a809d58ca3b17cb08c4cc072e9ba4>
- python38Packages.suseapi <https://gist.github.com/a75f2864bcdcfcb29f68c96aeba91440>
- python38Packages.tld <https://gist.github.com/c754b13a76a86baa2827bc5a40c935ee>
- python38Packages.treq <https://gist.github.com/c43203c9c63069eb4e8019a6bb99b947>
- python38Packages.trustme <https://gist.github.com/68418f84d08c9dd0518d567a75ca100c>
- python38Packages.txrequests <https://gist.github.com/e33b1c3cb77bfcfcee1140934dc8545f>
- python38Packages.typogrify <https://gist.github.com/1a884b34ab409946c7c8fbc0ed3dc393>
- python39Packages.GitPython <https://gist.github.com/7d6edfea4b44d0755dfbad534e5a53a1>
- python39Packages.autobahn <https://gist.github.com/0e713efe58785bf3f51bc2abc6b4724d>
- python39Packages.buildbot-worker <https://gist.github.com/dfe99ae2266467fd9e7f1298a4a10372>
- python39Packages.cfn-lint <https://gist.github.com/a609bd6361b2dcf963c53092662061d5>
- python39Packages.channels <https://gist.github.com/a695f725e5da7e68297c19344bf53d1f>
- python39Packages.channels-redis <https://gist.github.com/b16e3ad97dc82e6536436feae7b9344b>
- python39Packages.cryptography <https://gist.github.com/c8886ea57b6438d1dd87ffcea055ab0d>
- python39Packages.daphne <https://gist.github.com/174abd7fc32ad76665dec269aa42353c>
- python39Packages.dateparser <https://gist.github.com/793dcf83696b1c05baac25783d4f77be>
- python39Packages.django <https://gist.github.com/c7f48cfaaa8c227bff724395b119231b> (python39Packages.django_2)
- python39Packages.django-allauth <https://gist.github.com/9b1c2ee128db9fd5e6436cf9c1536d79>
- python39Packages.django-configurations <https://gist.github.com/77bcd39a653acc31087943938184546e>
- python39Packages.django-cors-headers <https://gist.github.com/f3ab9cc1ad7afa73d10d73785e2c09c1>
- python39Packages.django-discover-runner <https://gist.github.com/8856cb31b396686efbbf4602db1f6b9b>
- python39Packages.django-dynamic-preferences <https://gist.github.com/b223b72b10339308d87f798acce1a6af>
- python39Packages.django-filter <https://gist.github.com/dec1a5528a02b60fa78b0c51d2ee365c>
- python39Packages.django-haystack <https://gist.github.com/c9447ced4e06a41958dffe7a1f411159>
- python39Packages.django-logentry-admin <https://gist.github.com/e2fb6744f3e33c1db7cdc255b7d4dc5e>
- python39Packages.django-mailman3 <https://gist.github.com/958266e1cbcd0af12fc350530b756bfc>
- python39Packages.django-multiselectfield <https://gist.github.com/17807ce72443460d4d3c87e72efd7ef0>
- python39Packages.django-oauth-toolkit <https://gist.github.com/678305dced8cbc233a66343e7c3e2585>
- python39Packages.django-pglocks <https://gist.github.com/8aec13be39b3eab7a77755a67a5657e8>
- python39Packages.django-picklefield <https://gist.github.com/b4421d5dd8315e9e1627d6fdace262cf>
- python39Packages.django-postgresql-netfields <https://gist.github.com/510ae595cad466934e5832f88aa30196>
- python39Packages.django-ranged-response <https://gist.github.com/b2a2f493c45fc6e7bf077e6ffcd188ab>
- python39Packages.django-sampledatahelper <https://gist.github.com/892600ce97acc5ab59f97853a0ed252e>
- python39Packages.django-sesame <https://gist.github.com/7a13d049ab31f10770a2fdf63edf91aa>
- python39Packages.django-simple-captcha <https://gist.github.com/041eb2719bfa8791f700901a729eae92>
- python39Packages.django-sites <https://gist.github.com/6d6af2aecca8de20b6bcb744ab4243f5>
- python39Packages.django_appconf <https://gist.github.com/e601a79685617556eaa88a7933e36bf7>
- python39Packages.django_classytags <https://gist.github.com/123dc1d87bca91e2d1f5376f3ff89ca1>
- python39Packages.django_compat <https://gist.github.com/5647cfd478ea5c31976be54facd8ee1c>
- python39Packages.django_compressor <https://gist.github.com/c4171d25109c653213484e59a7482d42>
- python39Packages.django_environ <https://gist.github.com/43d11fb9b87ee8467e3bba2ec9e5cd1b>
- python39Packages.django_hijack <https://gist.github.com/de1624d6dd851310d67dce78c2a1b044>
- python39Packages.django_hijack_admin <https://gist.github.com/3b29b1581ba82acb1fa87295e74449aa>
- python39Packages.django_nose <https://gist.github.com/59b558641c2e5c7408e2d8e7a7143bcd>
- python39Packages.django_redis <https://gist.github.com/0a2b06593d362e81a0522cbec0a8b96f>
- python39Packages.django_treebeard <https://gist.github.com/b7832255be5cdacbde80b1a156291fa2>
- python39Packages.djangoql <https://gist.github.com/e06a8dd08db67f2426495a7be83ba3f4>
- python39Packages.djangorestframework <https://gist.github.com/c047cad7755462ff6ef51548bb2caf93>
- python39Packages.djangorestframework-jwt <https://gist.github.com/755f014e109ee0f3f5d5aade203fa60e>
- python39Packages.docker <https://gist.github.com/5709f0c5f105a22963465f6aad7a4b17>
- python39Packages.drf-nested-routers <https://gist.github.com/fad53b68c69847741e88cf233113f1d5>
- python39Packages.factory_boy <https://gist.github.com/7314288d2a62ca359343ff11957de7c4>
- python39Packages.httplib2 <https://gist.github.com/9423008cb0264a52a7dfb63ba16dfed2>
- python39Packages.httpretty <https://gist.github.com/5a22e7c2df241d6b3d560fb5d43310ec>
- python39Packages.jsonfield <https://gist.github.com/3402bdda4bc11c794ca41baca473de91>
- python39Packages.libthumbor <https://gist.github.com/c6fd828fabb31f0034f3656e80b205c7>
- python39Packages.mailmanclient <https://gist.github.com/d9fdfb9a9911158b7880e77b5dcff7ec>
- python39Packages.oauthlib <https://gist.github.com/13ea6d77efcc904e78daf1d992cf1ba7>
- python39Packages.paramiko <https://gist.github.com/682738c0cc797404201101e461ebd9aa>
- python39Packages.postorius <https://gist.github.com/0277922993f74fadedfc73d4214e16ec>
- python39Packages.pydot <https://gist.github.com/53a4c2fbd4c52e92fd29dd9d0567a2fa>
- python39Packages.pyjwt <https://gist.github.com/8a6aca2e71d8f4524725b94136c6e1b0>
- python39Packages.pyopenssl <https://gist.github.com/12f6f063643f3d6f403a9f4ca4d48976>
- python39Packages.pypugjs <https://gist.github.com/dd12447056c85ea7c8eba1ab08dc7ab2>
- python39Packages.pytest-django <https://gist.github.com/28746b5ad1bae81ffcaffb4834f9fb22>
- python39Packages.pytest-fixture-config <https://gist.github.com/aa2e2b114a59163824ce410d4491c887>
- python39Packages.pytest-randomly <https://gist.github.com/4ca21c7ec321b05cebf3c5572d8fd71c>
- python39Packages.pytest-shutil <https://gist.github.com/8ff183da42614e425c2aeffdf35940b1>
- python39Packages.pytest-virtualenv <https://gist.github.com/3fecc71b5639a0ce80e7a086da7dede5>
- python39Packages.python-jose <https://gist.github.com/affe31cfc4c95d8429b507dd943a2b52>
- python39Packages.requests-toolbelt <https://gist.github.com/55cd3a9a7c76bda1abc1bdc1faf84f92> (python39Packages.requests_toolbelt)
- python39Packages.requests_oauthlib <https://gist.github.com/a72f1f3a12fd2e1542a429c78332ba57>
- python39Packages.service-identity <https://gist.github.com/e7086c4b96e591028aae815ca1569797>
- python39Packages.setuptools-git <https://gist.github.com/139345ab95bd1b76aef9076bdc209c87>
- python39Packages.setuptoolsTrial <https://gist.github.com/2711842cff69f2d156bec4e6ce4e949e>
- python39Packages.sshpubkeys <https://gist.github.com/70ea917b4799fa1553b23d6ccfc3aa19>
- python39Packages.tld <https://gist.github.com/2b039e2107e053cd06e450589326cb36>
- python39Packages.treq <https://gist.github.com/b9e0ed9d41fe22e911e6ac3b51885cb4>
- python39Packages.trustme <https://gist.github.com/1c85807651c860dd7ec3b762af92c9dc>
- python39Packages.txrequests <https://gist.github.com/c6a641a08a0f9a16c2f1e73ba08e17cc>
- python39Packages.typogrify <https://gist.github.com/4c3edd80d602a95fb33e8668340aeee4>
- python39Packages.waitress-django <https://gist.github.com/5dc61235e0d032aca1d99d9c47e126c5>
- tesseract (tesseract3)
