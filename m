From: "povik" <povik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys: remove pointless patching
Date: Wed, 10 Nov 2021 13:50:55 +0000
Message-ID: <145357.c965189951@nixpkgs.nixlore.dev>
In-Reply-To: <145357@nixpkgs.nixlore.dev>
References: <145357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145357#issuecomment-965189951
X-GitHub-Login: povik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 145357` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- glasgow (python39Packages.glasgow)
- python38Packages.glasgow

  9 packages built:

- mcy
- python38Packages.nmigen
- python38Packages.nmigen-boards
- python38Packages.nmigen-soc
- python39Packages.nmigen
- python39Packages.nmigen-boards
- python39Packages.nmigen-soc
- symbiyosys
- yosys
