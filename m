From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.heisenbridge: Move to python-packages.nix
Date: Sat, 29 May 2021 20:08:18 +0000
Message-ID: <124889.c850891746@nixpkgs.nixlore.dev>
In-Reply-To: <124889@nixpkgs.nixlore.dev>
References: <124889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124889#issuecomment-850891746
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ result/bin/heisenbridge
usage: python3.8 -m heisenbridge [-h] [-v] -c CONFIG [-l LISTEN_ADDRESS] [-p LISTEN_PORT] [-u UID] [-g GID] [-i] [--generate] [--reset] [-o OWNER] [homeserver]
python3.8 -m heisenbridge: error: the following arguments are required: -c/--config
```

https://github.com/hifi/heisenbridge/pull/78
