From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: fix build on x86_64-darwin
Date: Wed, 21 Jun 2023 15:48:09 +0000
Message-ID: <238914.c1601089685@nixpkgs.nixlore.dev>
In-Reply-To: <238914@nixpkgs.nixlore.dev>
References: <238914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238914#issuecomment-1601089685
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 238914` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- dbmonster
- ostinato

  2 packages failed to build:

- python311Packages.dissect
- python311Packages.dissect.dist

  19 packages built:

- credslayer
- credslayer.dist
- hfinger
- hfinger.dist
- python310Packages.dissect
- python310Packages.dissect-cobaltstrike
- python310Packages.dissect-cobaltstrike.dist
- python310Packages.dissect.dist
- python310Packages.pyshark
- python310Packages.pyshark.dist
- python311Packages.dissect-cobaltstrike
- python311Packages.dissect-cobaltstrike.dist
- python311Packages.pyshark
- python311Packages.pyshark.dist
- termshark
- tshark (wireshark-cli)
- tshark.dev (wireshark-cli.dev)
- wireshark (wireshark-qt)
- wireshark.dev (wireshark-qt.dev)
