From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calamares-nixos-extensions: Revert LUKS exposure fix; upgrade to improved fix
Date: Fri, 06 Oct 2023 22:41:21 +0000
Message-ID: <259470.r1662882323@nixpkgs.nixlore.dev>
In-Reply-To: <259470@nixpkgs.nixlore.dev>
References: <259470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259470#pullrequestreview-1662882323
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, we discussed this, and it makes sense that GRUB Cryptodisk is actually securing the BIOS users, but not the UEFI users.

Reviewed-by: RaitoBezarius <RaitoBezarius@users.noreply.github.com>
