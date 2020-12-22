From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.apecs-physics: fix build on darwin
Date: Tue, 22 Dec 2020 14:14:01 +0000
Message-ID: <107395.c749559845@nixpkgs.nixlore.dev>
In-Reply-To: <107395@nixpkgs.nixlore.dev>
References: <107395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107395#issuecomment-749559845
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds succeed.

```
/nix/store/c1pg6nwma239hl3frmnps5xvraqs0490-apecs-physics-gloss-0.1.0.0/lib/ghc-8.10.2/x86_64-osx-ghc-8.10.2/libHSapecs-physics-gloss-0.1.0.0-3bBGdoAytgO4tSFqGMPwDX-ghc8.10.2.dylib: fixing dylib
/nix/store/c1pg6nwma239hl3frmnps5xvraqs0490-apecs-physics-gloss-0.1.0.0/lib/ghc-8.10.2/x86_64-osx-ghc-8.10.2/libHSapecs-physics-gloss-0.1.0.0-3bBGdoAytgO4tSFqGMPwDX-ghc8.10.2.dylib: fixing dylib
strip is /nix/store/i1mccwrczhhacpk0jn58wmixqiqh1vkb-cctools-binutils-darwin-949.0.1/bin/strip
patching script interpreter paths in /nix/store/d6wx7dvw47hr6ymhg5nwfvz9pasa9kc5-apecs-physics-gloss-0.1.0.0-doc
/nix/store/7v431007lprfk4m6hxh6lalikvdmm5ha-apecs-physics-0.4.4
/nix/store/98kvmwv6as2n0svrxwxi7mwslniclzql-apecs-gloss-0.2.4
/nix/store/c1pg6nwma239hl3frmnps5xvraqs0490-apecs-physics-gloss-0.1.0.0
```
