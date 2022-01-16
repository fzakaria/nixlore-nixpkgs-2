From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aarch64 build blocking release-channel for x86 users
Date: Sun, 16 Jan 2022 13:42:20 +0000
Message-ID: <150532.c1013878707@nixpkgs.nixlore.dev>
In-Reply-To: <150532@nixpkgs.nixlore.dev>
References: <150532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150532#issuecomment-1013878707
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, most of firefox aarch64-linux build attempts fail.  That is a long-term problem.  For now it's being mitigated by manually restarting, as we supposedly do want to support the package, but over long term it's rather bad.
