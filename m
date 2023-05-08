From: "gautaz" <gautaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim module: Filetype seems detected by filetype.lua but is not applied
Date: Mon, 08 May 2023 19:20:20 +0000
Message-ID: <230649.c1538915667@nixpkgs.nixlore.dev>
In-Reply-To: <230649@nixpkgs.nixlore.dev>
References: <230649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230649#issuecomment-1538915667
X-GitHub-Login: gautaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @doronbehar, thanks for the insight :slightly_smiling_face:.

I didn't realize that there was already a nix flake in the `contrib` directory of neovim repository.
I have started poking around with the `nix develop` environment, seems working well :+1:.
