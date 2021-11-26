From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: Init at 8.1.1
Date: Fri, 26 Nov 2021 08:19:29 +0000
Message-ID: <147411.c979776206@nixpkgs.nixlore.dev>
In-Reply-To: <147411@nixpkgs.nixlore.dev>
References: <147411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147411#issuecomment-979776206
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if this is related: https://bugs.php.net/bug.php?id=70750 but maybe we should try to run that `./genfiles` ?

Edit: Never mind, it's done already in `generic.nix`.
