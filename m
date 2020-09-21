From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust-analyzer: 2020-08-24 -> 2020-09-14 and some clean-up
Date: Mon, 21 Sep 2020 17:20:22 +0000
Message-ID: <97444.r492826057@nixpkgs.nixlore.dev>
In-Reply-To: <97444@nixpkgs.nixlore.dev>
References: <97444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97444#pullrequestreview-492826057
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/97444
2 packages failed to build:
dat vimPlugins.coc-imselect

17 packages built:
bitwarden-cli castnow epgstation joplin lumo mirakurun netlify-cli redoc-cli rust-analyzer rust-analyzer-unwrapped thelounge vimPlugins.coc-eslint vimPlugins.coc-git vimPlugins.coc-metals vimPlugins.coc-prettier vimPlugins.coc-stylelint vimPlugins.coc-vetu
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
