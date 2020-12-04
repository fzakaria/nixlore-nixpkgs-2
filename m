From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: remove aarch64 as blocker, fixes #104550
Date: Fri, 04 Dec 2020 10:53:02 +0000
Message-ID: <104679.c738716054@nixpkgs.nixlore.dev>
In-Reply-To: <104679@nixpkgs.nixlore.dev>
References: <104679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104679#issuecomment-738716054
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are we doing a lot more staging builds these days? If memory serves well I didn't see as many during previous relases/years. Maybe just being a bit more conservative there would help? It does not solve the issue but also our capacity doesn't just continue to grow with demand.

@grahamc did you and @lheckemann figure out (and fix?) what was wrong with a few builders?
