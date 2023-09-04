From: "LudovicoPiero" <LudovicoPiero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord: 4.3.0 -> 4.4.0
Date: Mon, 04 Sep 2023 02:53:49 +0000
Message-ID: <249454.c1704539783@nixpkgs.nixlore.dev>
In-Reply-To: <249454@nixpkgs.nixlore.dev>
References: <249454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249454#issuecomment-1704539783
X-GitHub-Login: LudovicoPiero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's okay to remove the override on `webcord-vencord`. I tried to build it without the override and didn't get any segfault.
![image](https://github.com/NixOS/nixpkgs/assets/44255157/e66c7e74-c49b-4588-b4e2-e93ec6841fd9)
