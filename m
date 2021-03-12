From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hnix-store-core: 0.4.2.0
Date: Fri, 12 Mar 2021 19:41:33 +0000
Message-ID: <116089.c797711374@nixpkgs.nixlore.dev>
In-Reply-To: <116089@nixpkgs.nixlore.dev>
References: <116089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116089#issuecomment-797711374
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116089` at 56231311 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  41 packages marked as broken and skipped:

- agdaPackages.iowa-stdlib
- bareos
- hyper-haskell
- hyper-haskell-server-with-packages
- idrisPackages.descncrunch
- idrisPackages.sdl
- ihaskell
- librsb
- libsForQt512.discover
- libsForQt514.discover
- ...

  1532 packages skipped due to time constraints:

- EBTKS
- agda (agdaPackages.agda)
- agdaPackages.agda-categories
- agdaPackages.agda-prelude
- agdaPackages.cubical
- agdaPackages.functional-linear-algebra
- agdaPackages.generic
- agdaPackages.standard-library
- apostrophe
- archivy
- ...

  84 packages built successfully:

- haskellPackages.HsYAML <https://gist.github.com/3df657dc756a35060b7213d9ecfb259c>
- haskellPackages.RSA <https://gist.github.com/d2c0516027a3aba14f9d139098389ec3>
- haskellPackages.amazonka-core <https://gist.github.com/40102a605ce0098ed8f06d4aa47a1b58>
- haskellPackages.asn1-encoding <https://gist.github.com/df521782511d4818d2ea7a044123302e>
- haskellPackages.asn1-parse <https://gist.github.com/3cc5281702cebe68a48ae557adc3e861>
- haskellPackages.asn1-types <https://gist.github.com/1d70f6ca39a262be1b30a834ec4bd715>
- haskellPackages.authenticate-oauth <https://gist.github.com/78281de776732099f5b9a4e00d4afd16>
- haskellPackages.basement <https://gist.github.com/9b68ee92cf223d4b90ff59b4f48cb0cb>
- haskellPackages.bcrypt <https://gist.github.com/56c2e7a2d855688ab4777b4c86c73d95>
- haskellPackages.binary-conduit <https://gist.github.com/37746cbdfc6eeb9651559c769ef418ba>
- haskellPackages.blaze-html <https://gist.github.com/9af733405b5313ed88ff5f1ccea9df72>
- haskellPackages.blaze-markup <https://gist.github.com/12e941548346a7a607f667a2526dc9f3>
- haskellPackages.cipher-aes <https://gist.github.com/52b75979dec838b29a3f2067fc75b9d5>
- haskellPackages.citeproc <https://gist.github.com/48788ea5dc332e15258ddb147a8c4af5>
- haskellPackages.clientsession <https://gist.github.com/e9370197c378ea272fae9afe135e8a31>
- haskellPackages.conduit <https://gist.github.com/3bb6a838811fee6863bb763b920e3ce4>
- haskellPackages.conduit-extra <https://gist.github.com/14ca7bef59d68a2e0e2be9e84b823b9a>
- haskellPackages.connection <https://gist.github.com/690f23cda58e320fd7fd654fd025fc45>
- haskellPackages.cprng-aes <https://gist.github.com/9d75572e3f80af019017b9cc191ee454>
- haskellPackages.crypto-cipher-tests <https://gist.github.com/aec5acdf33e3c1f9936e6c2509a53d97>
- haskellPackages.crypto-cipher-types <https://gist.github.com/ab65f898972aa61d2fb38a91f66ff004>
- haskellPackages.crypto-pubkey-types <https://gist.github.com/6ef6503fbc1aedcabcd2c1f5c226b9df>
- haskellPackages.crypto-random <https://gist.github.com/b6f257d794075d718434d81907d7bd89>
- haskellPackages.cryptohash <https://gist.github.com/f99d3663d63e7b4ba94d85ae6cee95bf>
- haskellPackages.cryptonite <https://gist.github.com/dbc54966ba56e5cbc92b905c39ed862c>
- haskellPackages.cryptonite-conduit <https://gist.github.com/f1db9c4ce7524b6523f281af6e449121>
- haskellPackages.deferred-folds <https://gist.github.com/3b4d0e8f2820ce303fb1611e6e8a970d>
- haskellPackages.doctemplates <https://gist.github.com/6efc5897dd9916207913849bd8dbde69>
- haskellPackages.feed <https://gist.github.com/1773d04f14e478882aa89bedb8f1290f>
- haskellPackages.foundation <https://gist.github.com/4c07c888d26dfb1ded47eec09c945a21>
- haskellPackages.haddock-library <https://gist.github.com/f69ced75960983ae8823729a7441711f>
- haskellPackages.hspec-wai <https://gist.github.com/46ec9caa3250c7a50db1fb2c1b24e7c9>
- haskellPackages.html-conduit <https://gist.github.com/fead4b1bfce2dc718dd9ef1fe973a13c>
- haskellPackages.http-client <https://gist.github.com/430742dacfc3e7c7a29415feb18bfb7d>
- haskellPackages.http-client-restricted <https://gist.github.com/e45ddfc8a6c31bb573da64106b7d0591>
- haskellPackages.http-client-tls <https://gist.github.com/5602cf9b21413b64d6731b6b06f81d0a>
- haskellPackages.http-conduit <https://gist.github.com/a8f5f65913ddc6ff469dd5cfe333a98f>
- haskellPackages.iproute <https://gist.github.com/1a66aa38e816ecb52dee7a6020a5ce4b>
- haskellPackages.libyaml <https://gist.github.com/b3ccac3c160e15e03af4cc57dbc06770>
- haskellPackages.lzma <https://gist.github.com/49f8a844d80aba6e8f2c528c65712dcf>
- haskellPackages.memory <https://gist.github.com/618d5a4b2efc9d62d0b435934c96096f>
- haskellPackages.modern-uri <https://gist.github.com/05a060b56f056b8f2a6f2cbe8a8bcea7>
- haskellPackages.monad-logger <https://gist.github.com/15e20fb8a0155c7e9ec7c5c8030fb6f6>
- haskellPackages.network-conduit-tls <https://gist.github.com/438fd732a9a6ace0afe8dc3e19f1b064>
- haskellPackages.network-simple <https://gist.github.com/498c40ad883c88a25b1b2b1d840d203c>
- haskellPackages.pem <https://gist.github.com/bca2b8f757e79f38c60af49fa11eb608>
- haskellPackages.persistent <https://gist.github.com/0d183c2dffe414b9fd4f421c0955da7b>
- haskellPackages.persistent-sqlite <https://gist.github.com/24843c248aa4d8c68789d3841132a0c1>
- haskellPackages.persistent-template <https://gist.github.com/8bcd17b3748f5534704b21b5c4670463>
- haskellPackages.req <https://gist.github.com/1bb099e2ffd8aab998eced71b532b786>
- haskellPackages.scotty <https://gist.github.com/690da25d0359d9e3c471f9e0c0b52ca1>
- haskellPackages.securemem <https://gist.github.com/3839d96ba237f8866a49f88186a9c368>
- haskellPackages.servant-blaze <https://gist.github.com/3289d38ca2893f01c3265fd2a584cfb2>
- haskellPackages.servant-server <https://gist.github.com/e2dbf10b858bf523255c0dee91839591>
- haskellPackages.servant-swagger-ui-core <https://gist.github.com/01ef96c1d6ccb27e26874d623c2ef151>
- haskellPackages.shakespeare <https://gist.github.com/768ee0e0d932df453ec8b9ee335b7516>
- haskellPackages.simple-sendfile <https://gist.github.com/4602322798e420001f1cc3af8a77a708>
- haskellPackages.skylighting <https://gist.github.com/2014dab94f0243cc3b0172bb8307bf6e>
- haskellPackages.skylighting-core <https://gist.github.com/2279adc2f34dda588b7c2069eaca34db>
- haskellPackages.socks <https://gist.github.com/13ae97047063f0a4f9785c4b64917293>
- haskellPackages.tcp-streams <https://gist.github.com/2a8176c3e2e5610250589d29b52df7c3>
- haskellPackages.text-builder <https://gist.github.com/028df275df1c8f756b9a3a92816b3ff4>
- haskellPackages.tls <https://gist.github.com/03037d61e2ffcf62f4aafc2532f1eb42>
- haskellPackages.tls-session-manager <https://gist.github.com/3e8a070e886cda1cc722628fbbcc0cbf>
- haskellPackages.tree-diff <https://gist.github.com/d86f6da63908ef0aa77018b0c4be67af>
- haskellPackages.trifecta <https://gist.github.com/69443f5c3990dc0aa777aefefad3693c>
- haskellPackages.wai-app-static <https://gist.github.com/46b6f066a8e0999958ef79cd9e4930f7>
- haskellPackages.wai-extra <https://gist.github.com/e5523625eb8d8d393b6456b661681dca>
- haskellPackages.warp <https://gist.github.com/740242c5910f39a15f5934eebb7bfeb8>
- haskellPackages.warp-tls <https://gist.github.com/80c4d9db70d5430433dd1b1f7b9c1006>
- haskellPackages.wreq <https://gist.github.com/0a22c1fa9cd58933849384e17a81261a>
- haskellPackages.wuss <https://gist.github.com/f36fba45ecc819ee4a22dd089b297ebf>
- haskellPackages.x509 <https://gist.github.com/744fbf453c6d237dc2abf82f940e7496>
- haskellPackages.x509-store <https://gist.github.com/fac7be7c1b66c22dc3b86df112c97f6b>
- haskellPackages.x509-system <https://gist.github.com/b390e74afa7ac7194eb3915dad173de8>
- haskellPackages.x509-validation <https://gist.github.com/3a456fb316b54dbe07a7e3fdf55ed071>
- haskellPackages.xml-conduit <https://gist.github.com/c64f865418188a71edc95bec8f23516b>
- haskellPackages.xml-conduit-writer <https://gist.github.com/481574baba0cea3959025a245ea18458>
- haskellPackages.yaml <https://gist.github.com/d87720505fa021ba3d4453ffe92ac30f>
- haskellPackages.yesod <https://gist.github.com/4599f7828a246a37da139e71beb37cf8>
- haskellPackages.yesod-core <https://gist.github.com/eb99ad5b4ff67615631d0647c0f4af8e>
- haskellPackages.yesod-form <https://gist.github.com/f029c3862d606258540ca979abb0b423>
- haskellPackages.yesod-persistent <https://gist.github.com/20411105fb1d5b280ea9b0e97a2cb440>
- haskellPackages.yesod-test <https://gist.github.com/eb1de0975228009f55e650a6f9d1cc08>
