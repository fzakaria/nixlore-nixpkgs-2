From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flatcam: 8.5 -> unstable-2022-02-02
Date: Thu, 24 Aug 2023 06:29:03 +0000
Message-ID: <248004.c1691079321@nixpkgs.nixlore.dev>
In-Reply-To: <248004@nixpkgs.nixlore.dev>
References: <248004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248004#issuecomment-1691079321
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that these lines can be commented out to avoid the version check.
https://bitbucket.org/jpcgt/flatcam/src/ebf5cb9e3094362c4b0774a54cf119559c02211d/Makefile#lines-20:23
