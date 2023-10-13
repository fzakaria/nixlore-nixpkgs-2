From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.meson-python: run hook in postConfigure
Date: Fri, 13 Oct 2023 12:32:30 +0000
Message-ID: <260637.c1761441553@nixpkgs.nixlore.dev>
In-Reply-To: <260637@nixpkgs.nixlore.dev>
References: <260637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260637#issuecomment-1761441553
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anything really is OK _rebuild-wise_ right now.  So the only possible problem is likelihood of creating some regressions, as the current `master..staging-next` is already really complicated.
