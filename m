From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: lem
Date: Wed, 23 Aug 2023 19:24:07 +0000
Message-ID: <250777.c1690516493@nixpkgs.nixlore.dev>
In-Reply-To: <250777@nixpkgs.nixlore.dev>
References: <250777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250777#issuecomment-1690516493
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, in the case of Emacs we leverage the Emacs' own package system, `package.el`, with some post, mid and preprocessing.

It allows a huge deal of automation, to the point basically all ELPA and MELPA packages are built by our automation scripts.
