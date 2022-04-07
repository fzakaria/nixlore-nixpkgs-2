From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warpd: init at 1.0.2-beta
Date: Thu, 07 Apr 2022 19:55:29 +0000
Message-ID: <166584.c1092144280@nixpkgs.nixlore.dev>
In-Reply-To: <166584@nixpkgs.nixlore.dev>
References: <166584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166584#issuecomment-1092144280
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your work! I just tested this, compilation works fine. I'm not familiar with warpd and <Alt>+<Shift>+<x> didn't work for me, but I also have an unusual setup (no desktop manager, xmonad as window manager). From the GitHub repository, I got the impression that there is a manpage. Is that right? If so, it would be nice if we could install it as well. There is `installManPage` for that.

Otherwise, LGTM, would merge this (after the two minor fixes) if I had the permissions. :-)
