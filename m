From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.markdown-it-py: 0.6.2 -> 1.0.0; python3Packages.jupytext: 1.11.0 -> 1.11.2
Date: Sun, 09 May 2021 14:21:56 +0000
Message-ID: <121648.c835817112@nixpkgs.nixlore.dev>
In-Reply-To: <121648@nixpkgs.nixlore.dev>
References: <121648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121648#issuecomment-835817112
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this work even on NixOS/Linux?  I see

```
= 513 failed, 1931 passed, 97 skipped, 1 xfailed, 40 warnings in 622.77s (0:10:22) =
builder for '/nix/store/d9rhsml2749aflxwh5d4kmiqkv3lj39s-python3.8-jupytext-1.11.2.drv' failed with exit code 1
```

https://hydra.nixos.org/build/142818672
