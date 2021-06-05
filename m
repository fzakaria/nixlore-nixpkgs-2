From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix (cross) i686-netbsd
Date: Sat, 05 Jun 2021 10:16:55 +0000
Message-ID: <125234.c855217579@nixpkgs.nixlore.dev>
In-Reply-To: <125234@nixpkgs.nixlore.dev>
References: <125234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125234#issuecomment-855217579
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed a small cleanup, that also takes into account the other architectures we support that GNU assumes are a.out on NetBSD.
