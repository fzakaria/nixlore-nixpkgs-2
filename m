From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: disable native compilation when cross-compiling
Date: Tue, 25 Jul 2023 19:19:06 +0000
Message-ID: <245402.c1650399748@nixpkgs.nixlore.dev>
In-Reply-To: <245402@nixpkgs.nixlore.dev>
References: <245402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245402#issuecomment-1650399748
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that emacsWithPackages doesn't work, it's not written to work with cross-compilation in mind at all. I looked at fixing it but it's beyond my knowledge unfortunately
