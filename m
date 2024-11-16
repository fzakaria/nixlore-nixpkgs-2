From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter.withPlugins: fix for macOS
Date: Sat, 16 Nov 2024 21:14:40 +0000
Message-ID: <154786.c2480811722@nixpkgs.nixlore.dev>
In-Reply-To: <154786@nixpkgs.nixlore.dev>
References: <154786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154786#issuecomment-2480811722
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just checked, and parsers are generated as .so files on macos, so it works fine now
