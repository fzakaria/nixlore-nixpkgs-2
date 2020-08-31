From: "shadowrylander" <shadowrylander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: 0.8.4 -> 2.0.0-rc1
Date: Mon, 31 Aug 2020 08:43:01 +0000
Message-ID: <96432.c683649750@nixpkgs.nixlore.dev>
In-Reply-To: <96432@nixpkgs.nixlore.dev>
References: <96432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96432#issuecomment-683649750
X-GitHub-Login: shadowrylander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I'm using a ZFS root on all my systems, which is why I can't upgrade in-place; I'd be rebooting with another zfsUnstable version without upgrading the pool, which would render my system inoperable. Rebuilding and switching doesn't seem to work properly on my system(s).
