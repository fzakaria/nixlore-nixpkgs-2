From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/amd.sev: add `hardware.cpu.amd.sevGuest` option
Date: Mon, 25 Sep 2023 11:10:49 +0000
Message-ID: <248372.c1733453264@nixpkgs.nixlore.dev>
In-Reply-To: <248372@nixpkgs.nixlore.dev>
References: <248372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248372#issuecomment-1733453264
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I reviewed the changes (seem to be useful and don’t seem to break existing configurations) and tested a NixOS configuration inside a SEV-SNP VM. With the new option enabled, the `sev-guest` device has the right owner and permissions.

Thank you for the details!
