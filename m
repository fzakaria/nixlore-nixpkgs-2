From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.luasnip: rename to LuaSnip
Date: Sun, 19 Mar 2023 07:59:07 +0000
Message-ID: <221781.c1475142810@nixpkgs.nixlore.dev>
In-Reply-To: <221781@nixpkgs.nixlore.dev>
References: <221781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221781#issuecomment-1475142810
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My proposal was [rejected](https://github.com/folke/lazy.nvim/issues/675) so it still makes sense to make the plugin use the correct path by difault. I thought it's better to rename all the package name to lower case and use the origin name as the pname. This should be done in the update script.
