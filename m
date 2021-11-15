From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: Remove X11 dependency
Date: Mon, 15 Nov 2021 16:51:34 +0000
Message-ID: <143423.c969105835@nixpkgs.nixlore.dev>
In-Reply-To: <143423@nixpkgs.nixlore.dev>
References: <143423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143423#issuecomment-969105835
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

alternatively, we could export a `neovim_x11` which has the original neovim wrapped with xsel on path
