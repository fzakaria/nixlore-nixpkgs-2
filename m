From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpExtensions.relay: init at 0.6.3
Date: Mon, 24 Apr 2023 11:57:44 +0000
Message-ID: <227753.c1520013717@nixpkgs.nixlore.dev>
In-Reply-To: <227753@nixpkgs.nixlore.dev>
References: <227753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227753#issuecomment-1520013717
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll need to set aside some time to thoroughly review this. Please don't anticipate my feedback today; I will likely address it on Thursday.

In the meantime, a quick question that comes to mind is: why not use the `mkExtension` wrapper? (https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/php-packages.nix#L85)
