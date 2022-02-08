From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trio-asyncio: ignore DeprecationWarning
Date: Tue, 08 Feb 2022 16:25:27 +0000
Message-ID: <158571.c1032809482@nixpkgs.nixlore.dev>
In-Reply-To: <158571@nixpkgs.nixlore.dev>
References: <158571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158571#issuecomment-1032809482
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why did you move `postPatch`? Let's keep the diff small.
