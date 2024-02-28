From: "AldebaraanMKII" <AldebaraanMKII@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some xfce panel plugins don't work unless defined in systemPackages
Date: Wed, 28 Feb 2024 21:37:11 +0000
Message-ID: <89302.c1969961908@nixpkgs.nixlore.dev>
In-Reply-To: <89302@nixpkgs.nixlore.dev>
References: <89302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89302#issuecomment-1969961908
X-GitHub-Login: AldebaraanMKII
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the same issue. Placing them inside environment.systemPackages made them appear after rebuild. I`m not using home-manager.
