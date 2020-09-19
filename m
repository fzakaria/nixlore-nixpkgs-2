From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pinentry-curses doesn't provide `pinentry-curses` in PATH, when installed with nix-env
Date: Sat, 19 Sep 2020 18:57:14 +0000
Message-ID: <95777.c695344512@nixpkgs.nixlore.dev>
In-Reply-To: <95777@nixpkgs.nixlore.dev>
References: <95777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95777#issuecomment-695344512
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The core issue IMO is: https://github.com/NixOS/nixpkgs/issues/65325 + https://github.com/NixOS/nix/issues/3538 .
