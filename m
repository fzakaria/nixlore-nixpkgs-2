From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package terraform-provider-libvirt-0.6.2 is not supported on x86_64-darwin
Date: Thu, 10 Dec 2020 21:31:13 +0000
Message-ID: <98398.c742812461@nixpkgs.nixlore.dev>
In-Reply-To: <98398@nixpkgs.nixlore.dev>
References: <98398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98398#issuecomment-742812461
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Terragrund is fixed by https://github.com/NixOS/nixpkgs/pull/106572 . libvirt will stay broken as it's not supported on macOS.
