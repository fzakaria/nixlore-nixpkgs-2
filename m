From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPlugins: cleanups
Date: Mon, 19 Dec 2022 10:59:09 +0000
Message-ID: <206810.c1357460827@nixpkgs.nixlore.dev>
In-Reply-To: <206810@nixpkgs.nixlore.dev>
References: <206810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206810#issuecomment-1357460827
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 206810` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  15 packages marked as broken and skipped:

- lua51Packages.digestif
- lua51Packages.luxio
- lua52Packages.digestif
- lua52Packages.gitsigns-nvim
- lua52Packages.luxio
- lua53Packages.gitsigns-nvim
- lua53Packages.luxio
- luaPackages.digestif
- luaPackages.gitsigns-nvim
- luaPackages.luxio
- luajitPackages.digestif
- luajitPackages.luxio
- nvimpager
- sile
- weechatScripts.weechat-matrix-bridge

  1 package failed to build:

- lua53Packages.digestif

  76 packages built:

- lua51Packages.busted
- lua51Packages.cassowary
- lua51Packages.cjson (lua51Packages.lua-cjson)
- lua51Packages.cldr
- lua51Packages.fluent
- lua51Packages.gitsigns-nvim
- lua51Packages.ldoc
- lua51Packages.lua-protobuf
- lua51Packages.lua-resty-jwt
- lua51Packages.lua-resty-openidc
- lua51Packages.lua-resty-openssl
- lua51Packages.lualogging
- lua51Packages.luautf8
- lua51Packages.lush-nvim
- lua51Packages.lyaml
- lua51Packages.moonscript
- lua51Packages.nvim-cmp
- lua51Packages.penlight
- lua51Packages.vusted
- luaPackages.busted (lua52Packages.busted)
- luaPackages.cassowary (lua52Packages.cassowary)
- luaPackages.cjson (lua52Packages.cjson ,luaPackages.lua-cjson)
- luaPackages.cldr (lua52Packages.cldr)
- luaPackages.fluent (lua52Packages.fluent)
- luaPackages.ldoc (lua52Packages.ldoc)
- luaPackages.lua-protobuf (lua52Packages.lua-protobuf)
- luaPackages.lua-resty-jwt (lua52Packages.lua-resty-jwt)
- luaPackages.lua-resty-openidc (lua52Packages.lua-resty-openidc)
- luaPackages.lua-resty-openssl (lua52Packages.lua-resty-openssl)
- luaPackages.lualogging (lua52Packages.lualogging)
- luaPackages.luautf8 (lua52Packages.luautf8)
- luaPackages.lush-nvim (lua52Packages.lush-nvim)
- luaPackages.lyaml (lua52Packages.lyaml)
- luaPackages.moonscript (lua52Packages.moonscript)
- luaPackages.nvim-cmp (lua52Packages.nvim-cmp)
- luaPackages.penlight (lua52Packages.penlight)
- luaPackages.vusted (lua52Packages.vusted)
- lua53Packages.busted
- lua53Packages.cassowary
- lua53Packages.cjson (lua53Packages.lua-cjson)
- lua53Packages.cldr
- lua53Packages.fluent
- lua53Packages.ldoc
- lua53Packages.lua-protobuf
- lua53Packages.lua-resty-jwt
- lua53Packages.lua-resty-openidc
- lua53Packages.lua-resty-openssl
- lua53Packages.lualogging
- lua53Packages.luautf8
- lua53Packages.lush-nvim
- lua53Packages.lyaml
- lua53Packages.moonscript
- lua53Packages.nvim-cmp
- lua53Packages.penlight
- lua53Packages.vusted
- luajitPackages.busted
- luajitPackages.cassowary
- luajitPackages.cjson (luajitPackages.lua-cjson)
- luajitPackages.cldr
- luajitPackages.fluent
- luajitPackages.gitsigns-nvim
- luajitPackages.ldoc
- luajitPackages.lua-protobuf
- luajitPackages.lua-resty-jwt
- luajitPackages.lua-resty-openidc
- luajitPackages.lua-resty-openssl
- luajitPackages.lualogging
- luajitPackages.luautf8
- luajitPackages.lush-nvim
- luajitPackages.lyaml
- luajitPackages.moonscript
- luajitPackages.nvim-cmp
- luajitPackages.penlight
- luajitPackages.vusted
- openrussian-cli
- rehex
