From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: allow passing flags to the test suite(s)
Date: Wed, 09 Jun 2021 14:41:17 +0000
Message-ID: <126364.c857754675@nixpkgs.nixlore.dev>
In-Reply-To: <126364@nixpkgs.nixlore.dev>
References: <126364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126364#issuecomment-857754675
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix-build -A haskellPackages.libarchive -A haskellPackages.alpaca-netcode
/nix/store/14wim3ssk7bg757wy1x9w68y0j6hwf3p-libarchive-3.0.2.2
/nix/store/815491m7rc8f58kwnzd9lw6msrx55vqj-alpaca-netcode-0.1.0.0
```
