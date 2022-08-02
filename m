From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luaunit: init at 3.4-1
Date: Tue, 02 Aug 2022 20:54:50 +0000
Message-ID: <184892.c1203204978@nixpkgs.nixlore.dev>
In-Reply-To: <184892@nixpkgs.nixlore.dev>
References: <184892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184892#issuecomment-1203204978
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

propagated build inputs in the generated expression containing lua twice.
I guess I have to add something to the overrides file to mitigate that....
