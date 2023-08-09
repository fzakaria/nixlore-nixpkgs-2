From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hdf5plugin: 4.1.2 -> 4.1.3, fix maintainer
Date: Wed, 09 Aug 2023 23:57:40 +0000
Message-ID: <247732.c1672333759@nixpkgs.nixlore.dev>
In-Reply-To: <247732@nixpkgs.nixlore.dev>
References: <247732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247732#issuecomment-1672333759
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try this next time.
```nix
  pytestFlagsArray = [
    "test/test.py"
  ];
```
Thanks!
