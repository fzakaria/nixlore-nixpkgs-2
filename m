From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/linux: add powerpc64le bootstrap-files
Date: Sat, 16 Apr 2022 21:26:50 +0000
Message-ID: <168199.c1100757167@nixpkgs.nixlore.dev>
In-Reply-To: <168199@nixpkgs.nixlore.dev>
References: <168199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168199#issuecomment-1100757167
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just for future reference, I have the power to add bootstrap tarballs, but I do not have the power to remove, move, or modify them once they are there.

Yeah, for a while I wondered why a manual process was needed in order to get stuff on `tarballs.nixos.org`, then I realized that once things are put there, they pretty much need to stay there forever to avoid breaking things.

Thank you so much for your help here, and for your careful guardianship of this duty!

I'm verifying that everything works right now.  Edit: verified, see next comment.
