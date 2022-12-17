From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Support external bootloader backends (RFC-0125)
Date: Sat, 17 Dec 2022 01:16:20 +0000
Message-ID: <172237.c1355901084@nixpkgs.nixlore.dev>
In-Reply-To: <172237@nixpkgs.nixlore.dev>
References: <172237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172237#issuecomment-1355901084
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As this is a PR guarded by an experimental flag and multiple tests and one which is in good shape, I think I can self-merge it in the next days once the GRUB fix is landed. Plus, it is easy to revert and enable developers to test SecureBoot (and more!) properly.
