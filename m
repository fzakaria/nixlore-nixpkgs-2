From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: Remove X11 dependency
Date: Mon, 15 Nov 2021 16:55:50 +0000
Message-ID: <143423.c969109693@nixpkgs.nixlore.dev>
In-Reply-To: <143423@nixpkgs.nixlore.dev>
References: <143423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143423#issuecomment-969109693
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not fan of adding yet another attribute but maybe this means the change should be added to the release notes with how to keep the current behavior. If setting a clipboard provider is too complex, we can change the wrapper to simplify it or improve the doc.
