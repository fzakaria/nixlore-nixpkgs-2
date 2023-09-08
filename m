From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.nuitka: 1.1.5 -> 1.8
Date: Fri, 08 Sep 2023 01:07:07 +0000
Message-ID: <253880.c1710941795@nixpkgs.nixlore.dev>
In-Reply-To: <253880@nixpkgs.nixlore.dev>
References: <253880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253880#issuecomment-1710941795
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is my draft.
https://github.com/NixOS/nixpkgs/pull/242426

Could you also update the format, nativeBuildInputs, propagatedBuildInputs?
I would like to enable pythonImportsCheck and checkPhase.
I could not get the test passed on darwin.
