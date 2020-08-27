From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] emacs: Make gccemacs build on darwin
Date: Thu, 27 Aug 2020 00:45:22 +0000
Message-ID: <94637.c681196749@nixpkgs.nixlore.dev>
In-Reply-To: <94637@nixpkgs.nixlore.dev>
References: <94637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94637#issuecomment-681196749
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Phew! All done now, I think: With the latest HEAD of `feature/native-comp` on the emacs git repo and this change, I can (after 12h of building the world) run an emacs under Darwin that produces natively-compiled files.

I think this is ready to go in, if you all approve (:
