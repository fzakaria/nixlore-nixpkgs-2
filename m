From: "chuahou" <chuahou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.onebuddy: init at 2021-04-01
Date: Fri, 19 Nov 2021 13:17:15 +0000
Message-ID: <146450.c974064068@nixpkgs.nixlore.dev>
In-Reply-To: <146450@nixpkgs.nixlore.dev>
References: <146450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146450#issuecomment-974064068
X-GitHub-Login: chuahou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, that makes sense. I wonder why ofborg-eval had no trouble building it for `x86_64-linux`, though? In the meantime, perhaps @jfchevrette could manually undo the sha256 change for vim-colorschemes so as to avoid blocking the rest of the changes?
