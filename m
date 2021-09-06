From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dcp9020cdw{lpr,-cupswrapper}: init at 1.1.2
Date: Mon, 06 Sep 2021 13:45:45 +0000
Message-ID: <136897.c913662899@nixpkgs.nixlore.dev>
In-Reply-To: <136897@nixpkgs.nixlore.dev>
References: <136897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136897#issuecomment-913662899
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could it be packaged like how was done here? 
https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/cups/drivers/mfc9140cdnlpr/default.nix
https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/cups/drivers/mfc9140cdncupswrapper/default.nix

if so please change the commit messages to follow what was done here https://github.com/NixOS/nixpkgs/pull/125890/commits

to combine commits into one please read https://git-rebase.io/#fixup
to rename commits please use git rebase with reword instead of fixup

Ask if you need help, i will help
