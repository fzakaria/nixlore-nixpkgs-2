From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages: update many web3 packages
Date: Mon, 03 Jul 2023 13:46:29 +0000
Message-ID: <240007.c1618307955@nixpkgs.nixlore.dev>
In-Reply-To: <240007@nixpkgs.nixlore.dev>
References: <240007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240007#issuecomment-1618307955
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since eth-abi is the culprit, is it allowed to have eth-abi and eth-abi3 coexisting in the python-modules? This way I could keep eth-abi3 packaging and use it in the affected packages.
