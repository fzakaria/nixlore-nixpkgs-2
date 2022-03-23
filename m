From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: autoPatchelfHook / fixDarwinDylibNames only on Linux / Darwin
Date: Wed, 23 Mar 2022 16:19:36 +0000
Message-ID: <163924.r919064068@nixpkgs.nixlore.dev>
In-Reply-To: <163924@nixpkgs.nixlore.dev>
References: <163924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163924#pullrequestreview-919064068
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

found out about this when trying to build bloop, I'd rather see autoPatchelfHook handle this internally but I'm also happy with this :+1:

Reviewed-by: kubukoz <kubukoz@users.noreply.github.com>
