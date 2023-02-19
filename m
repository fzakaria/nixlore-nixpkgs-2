From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "cimg: 3.2.0 -> 3.2.1"
Date: Sun, 19 Feb 2023 10:29:04 +0000
Message-ID: <217118.c1435950608@nixpkgs.nixlore.dev>
In-Reply-To: <217118@nixpkgs.nixlore.dev>
References: <217118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217118#issuecomment-1435950608
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'd prefer it if everything were upgraded. These upgrades have been out for a while, but maintainers haven't been keeping up. #217086 fixes the gmic issues--as well as makes darktable + photoprism compile. I would prefer to see it merged and then open separate patches to fix the Qt and GIMP issues. cc @jtojnar
