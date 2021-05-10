From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GRUB: Unable to decrypt luks2 partitions
Date: Mon, 10 May 2021 17:58:26 +0000
Message-ID: <122449.c837054307@nixpkgs.nixlore.dev>
In-Reply-To: <122449@nixpkgs.nixlore.dev>
References: <122449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122449#issuecomment-837054307
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In theory, grub 2.06-rc1 should be able to decrypt luks2 partitions

Is this because GRUB ~2.06 adds support for LUKS2 or is it because GRUB 2.04 supported LUKS2 already?

Or, let me rephrase: why "should" it be able to?

Not doubting, I want to know whether we need to look into a possible regression or a non-working new feature :).
