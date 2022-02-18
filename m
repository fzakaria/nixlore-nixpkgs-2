From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: adds support for swtpm
Date: Fri, 18 Feb 2022 19:04:38 +0000
Message-ID: <114057.c1045028932@nixpkgs.nixlore.dev>
In-Reply-To: <114057@nixpkgs.nixlore.dev>
References: <114057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114057#issuecomment-1045028932
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All changes proposed in this PR seem to have been implemented in #141242 and #142032. The options are now called `virtualisation.libvirtd.qemu.swtpm.enable` and `virtualisation.libvirtd.qemu.swtpm.package`.
Please reopen this PR if I missed something.
