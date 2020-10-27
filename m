From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpd: 0.21.25 -> 0.22
Date: Tue, 27 Oct 2020 00:40:42 +0000
Message-ID: <98869.c716903745@nixpkgs.nixlore.dev>
In-Reply-To: <98869@nixpkgs.nixlore.dev>
References: <98869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98869#issuecomment-716903745
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke cross compilation of liburing, see #101810 for a fix.
