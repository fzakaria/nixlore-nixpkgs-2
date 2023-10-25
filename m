From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `bootstrapFiles` should be updated periodically to avoid arcane bugs in stale binaries
Date: Wed, 25 Oct 2023 07:20:44 +0000
Message-ID: <253713.c1778662948@nixpkgs.nixlore.dev>
In-Reply-To: <253713@nixpkgs.nixlore.dev>
References: <253713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253713#issuecomment-1778662948
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree we shouldn't block progress of anything on regressions for very "exotic" platforms (e.g. alpha, s390*).  Some basic guidance was agreed on on https://github.com/nixos/rfcs/blob/master/rfcs/0046-platform-support-tiers.md
