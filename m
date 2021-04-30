From: "alarixnia" <alarixnia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd: 8.0 -> 9.1
Date: Fri, 30 Apr 2021 12:26:42 +0000
Message-ID: <120549.c830058841@nixpkgs.nixlore.dev>
In-Reply-To: <120549@nixpkgs.nixlore.dev>
References: <120549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120549#issuecomment-830058841
X-GitHub-Login: alarixnia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not the kernel, that's an EFI bootloader binary. It might be possible to disable -- I don't know of anyone booting NetBSD from _32-bit_ EFI on x86.
