From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailwindcss-bin: init at 3.2.4
Date: Tue, 07 Feb 2023 22:59:37 +0000
Message-ID: <214869.c1421585940@nixpkgs.nixlore.dev>
In-Reply-To: <214869@nixpkgs.nixlore.dev>
References: <214869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214869#issuecomment-1421585940
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but I'm sure it will need breaking maintenance at some point.

What doesn't? And aren't source builds generally preferred anymore? It would also simplify the derivation with regard to platform-dependent hashes.
