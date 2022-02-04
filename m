From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weston: 9.0.0 -> 10.0.0
Date: Fri, 04 Feb 2022 22:12:40 +0000
Message-ID: <151302.c1030391472@nixpkgs.nixlore.dev>
In-Reply-To: <151302@nixpkgs.nixlore.dev>
References: <151302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151302#issuecomment-1030391472
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
2 packages updated:
westonLite (9.0.0 → 10.0.0) weston (9.0.0 → 10.0.0)

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/test/.cache/nixpkgs-review/rev-babf155c91fa4a53cdfff7ed165226d11af36a9e/build.nix
2 packages built:
weston westonLite
```

I performed some manual tests.
