From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.tensorflow-metadata: 1.8.0 -> 1.9.0
Date: Wed, 22 Jun 2022 15:44:13 +0000
Message-ID: <178561.r1015445725@nixpkgs.nixlore.dev>
In-Reply-To: <178561@nixpkgs.nixlore.dev>
References: <178561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178561#pullrequestreview-1015445725
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/178561

2 packages failed to build:
python39Packages.elegy python39Packages.treex

7 packages built:
python310Packages.tensorflow-metadata python39Packages.dalle-mini python39Packages.flax python39Packages.optax python39Packages.tensorflow-datasets python39Packages.tensorflow-metadata python39Packages.vqgan-jax
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
