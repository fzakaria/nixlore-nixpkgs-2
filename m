From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.protobuf: init at 0.4.0
Date: Mon, 01 Aug 2022 21:31:12 +0000
Message-ID: <184637.c1201744217@nixpkgs.nixlore.dev>
In-Reply-To: <184637@nixpkgs.nixlore.dev>
References: <184637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184637#issuecomment-1201744217
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While adding the package a lot of changes where generated for other lua module updates.
Does the update script accept parameters to only generate expressions for new packages?
If not, should such updates be included in a separate PR? Otherwise I'd add another commit with those changes to this one.
