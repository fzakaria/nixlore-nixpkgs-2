From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.async-tkinter-loop: init at 0.8.1
Date: Fri, 16 Jun 2023 06:49:45 +0000
Message-ID: <235802.c1594192397@nixpkgs.nixlore.dev>
In-Reply-To: <235802@nixpkgs.nixlore.dev>
References: <235802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235802#issuecomment-1594192397
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot a checkphase.
Would you please add `pythonImportsCheck` and `pytestCheckHook`?
