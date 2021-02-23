From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] perlPackages.Mojolicious: 8.71 -> 9.10
Date: Tue, 23 Feb 2021 03:53:27 +0000
Message-ID: <114065.c783858070@nixpkgs.nixlore.dev>
In-Reply-To: <114065@nixpkgs.nixlore.dev>
References: <114065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114065#issuecomment-783858070
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114065` at 6166466a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- perl530Packages.OpenAPIClient
- perl532Packages.OpenAPIClient

  48 packages built:

- abcde <https://gist.github.com/d8b2489bc9cff9c6bde9fc53d3dcdc13>
- convos <https://gist.github.com/6a6212586565f8801b4b91c0877a4aae>
- perl530Packages.JSONValidator <https://gist.github.com/bc50cce0e286281396dbe2b8cafc73af>
- perl530Packages.LinkEmbedder <https://gist.github.com/dd72888da4d24bd05132c5e174a36ace>
- perl530Packages.Minion <https://gist.github.com/a4519f3d7c3f6a426de636df3b6a5c7b>
- perl530Packages.MinionBackendSQLite <https://gist.github.com/0621bb8e784375806d56e6cac6535c59>
- perl530Packages.MinionBackendmysql <https://gist.github.com/7827b7d5bca126ea25c58b19a0ae865e>
- perl530Packages.MojoIOLoopDelay <https://gist.github.com/9d513570fb31d066e183995ed9c32fc4>
- perl530Packages.MojoIOLoopForkCall <https://gist.github.com/45bb41eb6505932eda95f0f971a000f1>
- perl530Packages.MojoJWT <https://gist.github.com/e175be8489824d4bdbc111f40441fc38>
- perl530Packages.MojoPg <https://gist.github.com/f3b9514fb19f68bebf88b5a5eadfe9bf>
- perl530Packages.MojoRedis <https://gist.github.com/530ec6d6d32bf0582a76ddce1d146702>
- perl530Packages.MojoSAML <https://gist.github.com/25c0b19ddc8f54eeb432b83ad86668d2>
- perl530Packages.MojoSQLite <https://gist.github.com/f20368d248d445157ab7f47eb6be75e6>
- perl530Packages.MojoUserAgentCached <https://gist.github.com/a6e9423c5c83f2d5ff402afde3e32069>
- perl530Packages.Mojolicious <https://gist.github.com/e93daa617e1c3645526f7ce44061a6b2>
- perl530Packages.MojoliciousPluginAssetPack <https://gist.github.com/0d542d80cfd2f2819516ad440a7c5724>
- perl530Packages.MojoliciousPluginGravatar <https://gist.github.com/a66ce54fadcdde4b16737d6782449513>
- perl530Packages.MojoliciousPluginMail <https://gist.github.com/ce4f6a56da063d3fe8b12816f8d97a1e>
- perl530Packages.MojoliciousPluginOpenAPI <https://gist.github.com/ca944eef737455ad8209f4179b9dca2b>
- perl530Packages.MojoliciousPluginStatus <https://gist.github.com/18aff6693e72a681b88321bd7862bf55>
- perl530Packages.MojoliciousPluginTextExceptions <https://gist.github.com/0a3d284e4c5578a918dfe79f2028a487>
- perl530Packages.MojoliciousPluginWebpack <https://gist.github.com/c712a0890a461f8ea398c392770f6973>
- perl530Packages.Mojomysql <https://gist.github.com/4fc764ee42f6a61e79415cc30d78a105>
- perl530Packages.MusicBrainz <https://gist.github.com/abd9cecf4af1e3cc02f7ad4a462c08ea>
- perl532Packages.JSONValidator <https://gist.github.com/61ccee27d1e023c50a3d8ca30be124dc>
- perl532Packages.LinkEmbedder <https://gist.github.com/1d9ccf36932dd96d203599e947eeb44c>
- perl532Packages.Minion <https://gist.github.com/a8cc769e44c85b5debb4ac12511c207c>
- perl532Packages.MinionBackendSQLite <https://gist.github.com/9dea77b750edea82412955c069ac26dc>
- perl532Packages.MinionBackendmysql <https://gist.github.com/7cfe892f6e77ad0a06bf6a78b9def764>
- perl532Packages.MojoIOLoopDelay <https://gist.github.com/29195c22af5fb55185bf4eb160827a9f>
- perl532Packages.MojoIOLoopForkCall <https://gist.github.com/4e2e5838563d969688ee5363a22a326b>
- perl532Packages.MojoJWT <https://gist.github.com/0486abff932944bdc4cae478d4d27c45>
- perl532Packages.MojoPg <https://gist.github.com/f753a95944fdadfb862540cd382f0720>
- perl532Packages.MojoRedis <https://gist.github.com/404638e34af07a643ce556b1b41e0e13>
- perl532Packages.MojoSAML <https://gist.github.com/41f3de561a63840dccdcc85fe9d4fd96>
- perl532Packages.MojoSQLite <https://gist.github.com/190ca52fea21fb4ae847dfd8281dccbe>
- perl532Packages.MojoUserAgentCached <https://gist.github.com/f1d58e1e2324586a9e6de57c7d2e775d>
- perl532Packages.Mojolicious <https://gist.github.com/698eac2372d2ba876e128a03c74a0757>
- perl532Packages.MojoliciousPluginAssetPack <https://gist.github.com/63cf6a8c39ef9faa25d1b01cc829d4a7>
- perl532Packages.MojoliciousPluginGravatar <https://gist.github.com/e307a44c749a5e147e81ab2a112f143b>
- perl532Packages.MojoliciousPluginMail <https://gist.github.com/19c11b76da5d80c94bae8d2991ed1982>
- perl532Packages.MojoliciousPluginOpenAPI <https://gist.github.com/2ebb31ad1f1205bd36c4137a0e97201d>
- perl532Packages.MojoliciousPluginStatus <https://gist.github.com/0483569e256dffd27bb6ac5f7bb96f1b>
- perl532Packages.MojoliciousPluginTextExceptions <https://gist.github.com/fb8c2a26c6d9f7d007eefc5ad1061e49>
- perl532Packages.MojoliciousPluginWebpack <https://gist.github.com/39e6a9fe1dab1bdb5b3bc00815d30e4b>
- perl532Packages.Mojomysql <https://gist.github.com/e94cde0722f22e918c11d074eb78757a>
- perl532Packages.MusicBrainz <https://gist.github.com/866ef5d39e0719d2dfa8785c6f9f3aee>

--------

Result of `nixpkgs-review pr 114065` at 6166466a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- perl530Packages.OpenAPIClient
- perl532Packages.OpenAPIClient

  48 packages built:

- abcde <https://gist.github.com/266cb5a1d1a6cf11c9b17929a64379e5>
- convos <https://gist.github.com/8c8cdac9b7a28a0aab2f741df0967a2b>
- perl530Packages.JSONValidator <https://gist.github.com/13c6896700a69b4268c3bfbcb8cc865b>
- perl530Packages.LinkEmbedder <https://gist.github.com/79ce9aeb31b09e4cc0253d2c9e9ca3f7>
- perl530Packages.Minion <https://gist.github.com/22d224f4598849b9135991876b254e4a>
- perl530Packages.MinionBackendSQLite <https://gist.github.com/09b61e69559fefce33f99cf044e583fb>
- perl530Packages.MinionBackendmysql <https://gist.github.com/1ed54c8913b4c5203335fadedb3b8306>
- perl530Packages.MojoIOLoopDelay <https://gist.github.com/e4a09ec5bc290ef36279ba30c4e4d645>
- perl530Packages.MojoIOLoopForkCall <https://gist.github.com/42adbde014403cba85a473eeb3a6695b>
- perl530Packages.MojoJWT <https://gist.github.com/7a8605b944aaa70b2b20c017353d730c>
- perl530Packages.MojoPg <https://gist.github.com/c1d16d1f2fb2c52dae3e8071e47cc843>
- perl530Packages.MojoRedis <https://gist.github.com/6e0c5165ae202beb8948846ad8900af5>
- perl530Packages.MojoSAML <https://gist.github.com/8e1a4bc3fdbc691bcb946fed16cb3661>
- perl530Packages.MojoSQLite <https://gist.github.com/173495decfadb8243ace6b4b5543ad0e>
- perl530Packages.MojoUserAgentCached <https://gist.github.com/08fadd37091c047fc8470903f032e3de>
- perl530Packages.Mojolicious <https://gist.github.com/bcd3fbe2bf6787c6cf6c0bd5306acd98>
- perl530Packages.MojoliciousPluginAssetPack <https://gist.github.com/c491d3deb43abac87e5c9daa28fc9622>
- perl530Packages.MojoliciousPluginGravatar <https://gist.github.com/3f4f3eab104fc50e7070a00270b5d72c>
- perl530Packages.MojoliciousPluginMail <https://gist.github.com/0158cab4f32d5ac9cec286c4ff69e705>
- perl530Packages.MojoliciousPluginOpenAPI <https://gist.github.com/b87c39616ded30f1582b215ac912ed81>
- perl530Packages.MojoliciousPluginStatus <https://gist.github.com/5c247a3f8de8e056f87f71f6d211374b>
- perl530Packages.MojoliciousPluginTextExceptions <https://gist.github.com/2e6ff629f0d8273d6dfbadec15090f99>
- perl530Packages.MojoliciousPluginWebpack <https://gist.github.com/bd2ff9afc246b60f5cae82741ac07da6>
- perl530Packages.Mojomysql <https://gist.github.com/e5aa70f3a53a12b3c5f2e9a0e67fd2e1>
- perl530Packages.MusicBrainz <https://gist.github.com/eda2ac5c1fb1d55e892666d5c9dad209>
- perl532Packages.JSONValidator <https://gist.github.com/41c3d3fdfceb2495375b2b6d6b8a8580>
- perl532Packages.LinkEmbedder <https://gist.github.com/d8b4602a68b2897fdb6bc5a34443a585>
- perl532Packages.Minion <https://gist.github.com/f7d1dbb06b49748a7893a381c4e2ae85>
- perl532Packages.MinionBackendSQLite <https://gist.github.com/665869a32b435fd11bb0da918ea86802>
- perl532Packages.MinionBackendmysql <https://gist.github.com/1d1373210ca0e9905bb3063a01b7b7eb>
- perl532Packages.MojoIOLoopDelay <https://gist.github.com/4bcb7f4afbcb15eeb6ec9a7ed175a808>
- perl532Packages.MojoIOLoopForkCall <https://gist.github.com/99608167853fcfa54a2a72b18705797e>
- perl532Packages.MojoJWT <https://gist.github.com/85b1e8abe77c424bad7741ef09ee0d10>
- perl532Packages.MojoPg <https://gist.github.com/c4649890a4ebdd606fe71191ed362f2c>
- perl532Packages.MojoRedis <https://gist.github.com/3bdcabbc2b4a7ca752a347de663bec55>
- perl532Packages.MojoSAML <https://gist.github.com/7f8f3446cee3ae740d90c189c491875d>
- perl532Packages.MojoSQLite <https://gist.github.com/ffe2f205653b10f73189dac91a28a9be>
- perl532Packages.MojoUserAgentCached <https://gist.github.com/efad9360bba5f22e7b1a917e66933669>
- perl532Packages.Mojolicious <https://gist.github.com/d648aacec9c8ea277f8a380f0f897e4f>
- perl532Packages.MojoliciousPluginAssetPack <https://gist.github.com/fd0afa127d3a15083e40a9bc9069b28c>
- perl532Packages.MojoliciousPluginGravatar <https://gist.github.com/8aafd5f0a246eb2ccd38f023729c7d33>
- perl532Packages.MojoliciousPluginMail <https://gist.github.com/38a7dc6955d25f8843150977fe5eb419>
- perl532Packages.MojoliciousPluginOpenAPI <https://gist.github.com/1f8626ab800a1ea3620ec2ce306a2de9>
- perl532Packages.MojoliciousPluginStatus <https://gist.github.com/8fff37dd0ba15b75a509e340d4af1067>
- perl532Packages.MojoliciousPluginTextExceptions <https://gist.github.com/db6e3fdd78398be81d78bd5f5f40121e>
- perl532Packages.MojoliciousPluginWebpack <https://gist.github.com/7a26cf07012a7bf1c251c7b5b372f152>
- perl532Packages.Mojomysql <https://gist.github.com/9204b5bfe0b7711119766f29770a22a3>
- perl532Packages.MusicBrainz <https://gist.github.com/c17a8a5d9753d9ad226ef5fa814febf8>
