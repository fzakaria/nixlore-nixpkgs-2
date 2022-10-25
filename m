From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-tools: add patch to fix build against 6.0 kernel headers
Date: Tue, 25 Oct 2022 13:16:48 +0000
Message-ID: <196146.c1290536284@nixpkgs.nixlore.dev>
In-Reply-To: <196146@nixpkgs.nixlore.dev>
References: <196146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196146#issuecomment-1290536284
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream patch wouldn't apply as-is.  Maybe it will after the update.  Anyway, your patch should be OK and at least it fixes the build **now**.  Apparently, many nixpkgs users were affected.
