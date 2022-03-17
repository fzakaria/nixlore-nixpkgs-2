From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: autoPatchelfHook / fixDarwinDylibNames only on Linux / Darwin
Date: Thu, 17 Mar 2022 20:17:59 +0000
Message-ID: <163924.c1071361820@nixpkgs.nixlore.dev>
In-Reply-To: <163924@nixpkgs.nixlore.dev>
References: <163924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163924#issuecomment-1071361820
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah ok, weird that nobody noticed it then.
Setting meta.platforms would still improve the error message, but I leave it up to you.
