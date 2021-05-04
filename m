From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] mercurial: 5.6 -> 5.8, oxidize
Date: Tue, 04 May 2021 11:57:59 +0000
Message-ID: <121611.c831885836@nixpkgs.nixlore.dev>
In-Reply-To: <121611@nixpkgs.nixlore.dev>
References: <121611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121611#issuecomment-831885836
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Can't reproduce the haskell failures, more context?~~

```
lukas@wolfgang ~/s/n/nixpkgs ((35e57e81…))> nix-build -A haskellPackages.retrie -A haskellPackages.haskell-language-server
/nix/store/j840s67acpwdncdacijp4n1ls9xcyqmx-retrie-1.0.0.0
/nix/store/4240zg7m33c6zw74lm09mlk241f7kmz0-haskell-language-server-1.0.0.0
```
