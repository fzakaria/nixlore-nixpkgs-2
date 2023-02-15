From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ovftool: 4.4.1-16812187 -> 4.5.0-20459872
Date: Wed, 15 Feb 2023 02:34:32 +0000
Message-ID: <214663.c1430667738@nixpkgs.nixlore.dev>
In-Reply-To: <214663@nixpkgs.nixlore.dev>
References: <214663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214663#issuecomment-1430667738
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oof, looks like it's trying to editorconfig check the OVA... 🤦

pkgs/tools/virtualization/ovftool/installCheckPhase.ova:
	Wrong line endings or new final newline
	Not all lines have the correct end of line character
	13[8](https://github.com/NixOS/nixpkgs/actions/runs/4179996970/jobs/7240541283#step:7:9): Trailing whitespace
