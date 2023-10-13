From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.none-ls-nvim: init at 2023-10-01
Date: Fri, 13 Oct 2023 15:51:57 +0000
Message-ID: <258774.c1761739453@nixpkgs.nixlore.dev>
In-Reply-To: <258774@nixpkgs.nixlore.dev>
References: <258774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258774#issuecomment-1761739453
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto `none-ls` _is_ the `null-ls` replacement, as in community maintained fork of the latter. Arguably we could alias `null-ls-nvim = none-ls-nvim`. It's the exact same API, only the name of the repo changed.

The other plug-ins are just that, other plug-ins.
