From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-progs: 6.1.2 -> 6.1.3
Date: Wed, 15 Feb 2023 04:12:37 +0000
Message-ID: <212692.c1430733185@nixpkgs.nixlore.dev>
In-Reply-To: <212692@nixpkgs.nixlore.dev>
References: <212692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212692#issuecomment-1430733185
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if we have any applications that fit the breakage note (although I guess qgroups are new and unstable enough that no?)

From a quick glance at the changelog, it looks like those breaking changes were added in 6.1 and subsequently reverted in 6.1.1.

6.1.2 has been in master for over a month now so it's unlikely that there are any pressing issues.
