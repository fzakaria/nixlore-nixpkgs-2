From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: 27.2 -> 28.1
Date: Tue, 12 Apr 2022 17:41:45 +0000
Message-ID: <168076.c1097010588@nixpkgs.nixlore.dev>
In-Reply-To: <168076@nixpkgs.nixlore.dev>
References: <168076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168076#issuecomment-1097010588
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we add the emacsPgtk branch， which support Wayland natively, (like
> emacs-overlay)

This is probably goes out of scope of this PR given that pGTK was not released
as part of 28.1. You can check out the release notes[1], there is no mention of
pGTK support there. It is promised to be included in the 29.1 version IIRC.

[1] https://github.com/emacs-mirror/emacs/blob/emacs-28/etc/NEWS
