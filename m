From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting locale to "eo" causes NixOS to fail to build, citing "unknown keysym 'left_double_quotation_mark'"
Date: Wed, 29 Jun 2022 22:44:27 +0000
Message-ID: <179607.c1170566464@nixpkgs.nixlore.dev>
In-Reply-To: <179607@nixpkgs.nixlore.dev>
References: <179607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179607#issuecomment-1170566464
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These lines seem questionable:

https://github.com/NixOS/nixpkgs/blob/5a14883a5f5ea6a1c7b9e875b344c422856be449/nixos/modules/config/console.nix#L11-L19
https://github.com/NixOS/nixpkgs/blob/5a14883a5f5ea6a1c7b9e875b344c422856be449/nixos/modules/config/console.nix#L141-L149
