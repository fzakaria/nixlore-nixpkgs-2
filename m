From: "bradrn" <bradrn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Libraries_built_with_GHCJS_aren=E2=80=99t_registered_in_nix?= =?utf-8?q?-shell?=
Date: Tue, 05 Oct 2021 08:45:15 +0000
Message-ID: <140583.c934198340@nixpkgs.nixlore.dev>
In-Reply-To: <140583@nixpkgs.nixlore.dev>
References: <140583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140583#issuecomment-934198340
X-GitHub-Login: bradrn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ ghc-pkg list
/nix/store/3w79n0p8qwkqycdyac90jp51b4jsw68i-ghc-8.10.7/lib/ghc-8.10.7/package.conf.d
    Cabal-3.2.1.0
    array-0.5.4.0
    base-4.14.3.0
    binary-0.8.8.0
    bytestring-0.10.12.0
    containers-0.6.5.1
    deepseq-1.4.4.0
    directory-1.3.6.0
    exceptions-0.10.4
    filepath-1.4.2.1
    ghc-8.10.7
    ghc-boot-8.10.7
    ghc-boot-th-8.10.7
    ghc-compact-0.1.0.0
    ghc-heap-8.10.7
    ghc-prim-0.6.1
    ghci-8.10.7
    haskeline-0.8.2
    hpc-0.6.1.0
    integer-gmp-1.0.3.0
    libiserv-8.10.7
    mtl-2.2.2
    parsec-3.1.14.0
    pretty-1.1.3.6
    process-1.6.13.2
    rts-1.0.1
    stm-2.5.0.1
    template-haskell-2.16.0.0
    terminfo-0.4.1.4
    text-1.2.4.1
    time-1.9.3
    transformers-0.5.6.2
    unix-2.7.2.2
    xhtml-3000.2.2.1
```
