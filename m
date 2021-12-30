From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-gmmlib: 21.3.3 -> 22.0.1, intel-media-driver: 21.4.3 -> 22.1.0
Date: Thu, 30 Dec 2021 14:46:11 +0000
Message-ID: <150138.c1003059980@nixpkgs.nixlore.dev>
In-Reply-To: <150138@nixpkgs.nixlore.dev>
References: <150138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150138#issuecomment-1003059980
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
3 packages updated:
intel-compute-runtime intel-gmmlib (21.3.3 → 22.0.1) intel-media-driver (21.4.3 → 22.1.0)

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/michael/.cache/nixpkgs-review/rev-0fae01ba176c58c5f85a5693c04aa99951540a2b/build.nix
3 packages built:
intel-compute-runtime intel-gmmlib intel-media-driver
```
