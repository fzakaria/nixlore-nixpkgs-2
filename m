From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.python-awair: 0.2.1 -> 0.2.2
Date: Sat, 27 Feb 2021 18:45:26 +0000
Message-ID: <114579.c787117699@nixpkgs.nixlore.dev>
In-Reply-To: <114579@nixpkgs.nixlore.dev>
References: <114579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114579#issuecomment-787117699
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114579` at 6b849af3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- buku <https://gist.github.com/b3cd3578d83460c8197a52bb8e2db908>
- python37Packages.qiskit <https://gist.github.com/2144d711bb83c198893845094bbcc2b7>
- python38Packages.qiskit <https://gist.github.com/d913a9cabfcc40e6f039b0df382cf11d>
- python39Packages.qiskit <https://gist.github.com/8b724bc57c68c796365d197e43accefd>
- python39Packages.qiskit-ibmq-provider <https://gist.github.com/ca171cebad64f02856ebd5e43d7e75b9>

  54 packages built:

- azure-cli <https://gist.github.com/45ab765c5baed96cf7ed3174eb24f03a>
- http-prompt <https://gist.github.com/620edc3ad97305e1c3d1efcd9e498323>
- httpie <https://gist.github.com/af404b0a0c5ecaba3512251b328f433f>
- lexicon <https://gist.github.com/c7c1fd221f03fbf9bd454a6efc7dd7b7>
- nvchecker <https://gist.github.com/33f7d42021fe8717ec2be0022e73bbe6> (python38Packages.nvchecker)
- papis <https://gist.github.com/020364807cb48efd9ea59ec1a849c01d> (python38Packages.papis)
- python37Packages.duecredit <https://gist.github.com/ecf239d9d4ddd9b84e90308221b808fb>
- python37Packages.flask-limiter <https://gist.github.com/8846fece8a8ade1cf404f4105baffa64>
- python37Packages.habanero <https://gist.github.com/f32d53b9fea988a79885a577856b34b8>
- python37Packages.httpbin <https://gist.github.com/3f158fc5036f4c9c0e21e18e344c8549>
- python37Packages.johnnycanencrypt <https://gist.github.com/760532b521fb4c2600d98b17959a6f9f>
- python37Packages.knack <https://gist.github.com/494f41eeeb7b7952e08d80c47278bc0a>
- python37Packages.nvchecker <https://gist.github.com/f16467f3d7e245a377f09996dfba1ad0>
- python37Packages.papis <https://gist.github.com/7c58af81c142f652806a807c229ea27b>
- python37Packages.pubnub <https://gist.github.com/efb4ce6a26d295823669f1eaa38fdeb6>
- python37Packages.pubnubsub-handler <https://gist.github.com/558e221797d7d867bca68c47d9e6a350>
- python37Packages.pymemcache <https://gist.github.com/5128f9e1138f77b03c4d248164b448f6>
- python37Packages.pytest-httpbin <https://gist.github.com/97f31809f042e8cf409c1b650547eee8>
- python37Packages.pytest-vcr <https://gist.github.com/e095f07d1d3fd5f7ac8c6135a2a0fd4f>
- python37Packages.python-awair <https://gist.github.com/74bf987abd8db615afd0fadc337e1583>
- python37Packages.qiskit-ibmq-provider <https://gist.github.com/0b0b9e50694b56cf9a54ba632b8d09a5>
- python37Packages.tumpa <https://gist.github.com/d988bfdea573966c99ed9a3c08c113f7>
- python37Packages.vcrpy <https://gist.github.com/7f375441db0588e59baa337f0c73061d>
- python38Packages.duecredit <https://gist.github.com/4edd25ef7afe36df20311872c8fab0a0>
- python38Packages.flask-limiter <https://gist.github.com/2217ac892ca738b079e2604eb99de6f7>
- python38Packages.habanero <https://gist.github.com/06f0b91e9e6e6518353b01207124e85f>
- python38Packages.httpbin <https://gist.github.com/c2889c56bcbdde4216d8ef2ad4c24060>
- python38Packages.johnnycanencrypt <https://gist.github.com/7ccab228c5367f4c2ab8b0e85a204448>
- python38Packages.knack <https://gist.github.com/b7d017ce90f45aba2f0b4cc372dc8dbf>
- python38Packages.pubnub <https://gist.github.com/2617832454c50ae4d8e7ee1bb5dcba9e>
- python38Packages.pubnubsub-handler <https://gist.github.com/138c78854693f77b3f2c85e7d9431400>
- python38Packages.pymemcache <https://gist.github.com/5c1654233c30f4a9c74bea18291a5965>
- python38Packages.pytest-httpbin <https://gist.github.com/a0d84c42f9404457f550d3d5fb3d4298>
- python38Packages.pytest-vcr <https://gist.github.com/3bdbac1c2c0f44a18ec407ccbb9e96f4>
- python38Packages.python-awair <https://gist.github.com/0cebb40c23b682ac822d18da7507a809>
- python38Packages.qiskit-ibmq-provider <https://gist.github.com/5f793e086240907ae2f1f7691d928d23>
- python38Packages.tumpa <https://gist.github.com/476cdb4d95fbe8af1a2bf534a391acd7>
- python38Packages.vcrpy <https://gist.github.com/47949b4d4b3af7092eeafdae2e2691ae>
- python39Packages.duecredit <https://gist.github.com/091eef493617caec0401ecc34ca65c00>
- python39Packages.flask-limiter <https://gist.github.com/36cbdf489947b67f65dd2f254eef00f5>
- python39Packages.habanero <https://gist.github.com/ec5ec7b5fc7c13b0560b380d5b8fe307>
- python39Packages.httpbin <https://gist.github.com/c078f395b896eea4359f25fcc6b50961>
- python39Packages.johnnycanencrypt <https://gist.github.com/a5b0f8297c8c1f82cddfc74c76fc4ba9>
- python39Packages.knack <https://gist.github.com/59f6a245a2b6a432e42f336e1229d5ad>
- python39Packages.nvchecker <https://gist.github.com/7e7e6356f79f2fa892eb1a78aa627784>
- python39Packages.papis <https://gist.github.com/136a60e152a90a058e93cbd5c1d1fb8f>
- python39Packages.pubnub <https://gist.github.com/03ea9322493388142780dfd48a34a8ae>
- python39Packages.pubnubsub-handler <https://gist.github.com/96a46fff11e64be5bd3a4647cbff6670>
- python39Packages.pymemcache <https://gist.github.com/1de7a09e6feb4551336d63227c47b257>
- python39Packages.pytest-httpbin <https://gist.github.com/624942a618fb326c6d59b158083f1770>
- python39Packages.pytest-vcr <https://gist.github.com/092c3a5e01e7f7d62b03f5126bd597f8>
- python39Packages.python-awair <https://gist.github.com/541e2739d871a39d723e0846a3296c11>
- python39Packages.tumpa <https://gist.github.com/5bff369443d932f4aa8c0208af1e536d>
- python39Packages.vcrpy <https://gist.github.com/4b5459dbc7d23d8985eb8ad9314d3818>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/flask-limiter/default.nix:58:3:
```
   |
58 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 114579` at 6b849af3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:

- buku <https://gist.github.com/4f86d112c083a9b71fd044cb9bfb98b9>
- python37Packages.qiskit
- python37Packages.qiskit-ibmq-provider
- python38Packages.qiskit
- python38Packages.qiskit-ibmq-provider
- python39Packages.qiskit
- python39Packages.qiskit-ibmq-provider

  52 packages built:

- azure-cli <https://gist.github.com/eff36000cd6544b41a96a7d34545b6e1>
- http-prompt
- httpie
- lexicon
- nvchecker (python38Packages.nvchecker)
- papis (python38Packages.papis)
- python37Packages.duecredit
- python37Packages.flask-limiter
- python37Packages.habanero
- python37Packages.httpbin
- python37Packages.johnnycanencrypt
- python37Packages.knack
- python37Packages.nvchecker
- python37Packages.papis
- python37Packages.pubnub
- python37Packages.pubnubsub-handler
- python37Packages.pymemcache
- python37Packages.pytest-httpbin
- python37Packages.pytest-vcr
- python37Packages.python-awair
- python37Packages.tumpa
- python37Packages.vcrpy
- python38Packages.duecredit
- python38Packages.flask-limiter
- python38Packages.habanero
- python38Packages.httpbin
- python38Packages.johnnycanencrypt
- python38Packages.knack
- python38Packages.pubnub
- python38Packages.pubnubsub-handler
- python38Packages.pymemcache
- python38Packages.pytest-httpbin
- python38Packages.pytest-vcr
- python38Packages.python-awair
- python38Packages.tumpa
- python38Packages.vcrpy
- python39Packages.duecredit
- python39Packages.flask-limiter
- python39Packages.habanero
- python39Packages.httpbin
- python39Packages.johnnycanencrypt
- python39Packages.knack
- python39Packages.nvchecker
- python39Packages.papis
- python39Packages.pubnub
- python39Packages.pubnubsub-handler
- python39Packages.pymemcache
- python39Packages.pytest-httpbin
- python39Packages.pytest-vcr
- python39Packages.python-awair
- python39Packages.tumpa
- python39Packages.vcrpy

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/flask-limiter/default.nix:58:3:
```
   |
58 |   meta = with lib; {
   |   ^
```
