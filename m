From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vimPlugins: fix coc-markdownlint and coc-vimlsp
Date: Fri, 27 Nov 2020 20:19:07 +0000
Message-ID: <105174.c734974177@nixpkgs.nixlore.dev>
In-Reply-To: <105174@nixpkgs.nixlore.dev>
References: <105174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105174#issuecomment-734974177
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's worth noting that there are other `coc.nvim` plugins that might also suffer from the same issue, that I didn't "fix" with this PR since I don't personally use them. They are:

* `coc-clap`
* `coc-denite`
* `coc-explorer`
* `coc-fzf`
* `coc-neco`
* `coc-spell-checker`
