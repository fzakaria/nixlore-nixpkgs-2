From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] envoy: 1.17.3 -> 1.17.4
Date: Fri, 28 Jan 2022 19:19:19 +0000
Message-ID: <157169.c1024531924@nixpkgs.nixlore.dev>
In-Reply-To: <157169@nixpkgs.nixlore.dev>
References: <157169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157169#issuecomment-1024531924
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
hash mismatch in fixed-output derivation '/nix/store/2d86wxs85mfzbsi2kd8mb00k3qh43wmr-envoy-1.17.4-deps.tar.gz':
  wanted: sha256:0j5ggxl1ajnxk52n8p7h2c2zhzahrwgmfqjrbpl14r89z9npizv4
  got:    sha256:0id65wcba8r61lr3ni9pc5v1k7mnq4b426683x4fg7ycswxi6163
```

ofborg looks to be having a similar problem
