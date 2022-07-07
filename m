From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acpica-tools: repair installPhase for darwin
Date: Thu, 07 Jul 2022 17:13:43 +0000
Message-ID: <180534.c1177952594@nixpkgs.nixlore.dev>
In-Reply-To: <180534@nixpkgs.nixlore.dev>
References: <180534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180534#issuecomment-1177952594
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 180534` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- OVMFFull
- qemu_xen
- qemu_xen-light
- qemu_xen_4_10
- qemu_xen_4_10-light

  1 package failed to build:

- OVMF

  1 package built:

- acpica-tools
