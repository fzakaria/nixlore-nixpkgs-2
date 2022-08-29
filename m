From: "niknetniko" <niknetniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kwalletcli: fix kwalletcli_getpin command
Date: Mon, 29 Aug 2022 17:21:26 +0000
Message-ID: <188818.c1230610512@nixpkgs.nixlore.dev>
In-Reply-To: <188818@nixpkgs.nixlore.dev>
References: <188818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188818#issuecomment-1230610512
X-GitHub-Login: niknetniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not using this (`kwallet-query` from `kwalletd` works for me). How would one verify that this works?

If you install `kwalletcli` you should be able to run the `kwalletcli_getpin` command, but I assume you need Plasma (or at least kwallet) for this, so I'm not totally sure (I am running plasma, so it wasn't issue for me).
