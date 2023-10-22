From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] [Backport release-23.05] quartus-prime-lite: improvements & fixes
Date: Sun, 22 Oct 2023 12:15:59 +0000
Message-ID: <260906.c1774078531@nixpkgs.nixlore.dev>
In-Reply-To: <260906@nixpkgs.nixlore.dev>
References: <260906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260906#issuecomment-1774078531
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really want to backport that PR as a whole. You can still disable the relevant security options for quartus-prime in particular though; the other PR only sets the default.
