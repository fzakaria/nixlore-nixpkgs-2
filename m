From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-firmware: 20230515 -> 20230625
Date: Mon, 24 Jul 2023 15:15:57 +0000
Message-ID: <240360.c1648113859@nixpkgs.nixlore.dev>
In-Reply-To: <240360@nixpkgs.nixlore.dev>
References: <240360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240360#issuecomment-1648113859
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably backport this or the next release:
- https://www.openwall.com/lists/oss-security/2023/07/24/1
- https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/commit/?id=b250b32ab1d044953af2dc5e790819a7703b7ee6

or maybe at least pick that patch for 23.05
