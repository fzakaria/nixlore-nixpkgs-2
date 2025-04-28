From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kresd: add RFC 42 style .settings [experimental]
Date: Mon, 28 Apr 2025 16:19:42 +0000
Message-ID: <154610.c2835798184@nixpkgs.nixlore.dev>
In-Reply-To: <154610@nixpkgs.nixlore.dev>
References: <154610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154610#issuecomment-2835798184
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I guess you're not interested in [5.x](https://github.com/NixOS/nixpkgs/pull/402568) anymore?

Yes, perhaps we'd best keep the 5.x service and add 6.x separately.  Maybe with (even the service having) the preferred name `knot-resolver` or `knot-resolver6` like in some other distros.  I've been unfortunately overwhelmed by various kinds of work.
