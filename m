From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stone-kingdoms: init at 0.5.0
Date: Sun, 16 Jul 2023 00:37:34 +0000
Message-ID: <240975.c1636931541@nixpkgs.nixlore.dev>
In-Reply-To: <240975@nixpkgs.nixlore.dev>
References: <240975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240975#issuecomment-1636931541
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, then there is nothing to be done, after all.

The said project is fully interpreted. We won't save any building time anyway.

But maybe we can use `stdenvNoCC` to save a few bucks.
