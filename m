From: "HannesGitH" <HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFP: Video DownloadHelper Companion App (vdhcoapp)
Date: Tue, 30 Jan 2024 12:07:29 +0000
Message-ID: <112046.c1916701555@nixpkgs.nixlore.dev>
In-Reply-To: <112046@nixpkgs.nixlore.dev>
References: <112046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112046#issuecomment-1916701555
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, i'm kind of a nixos rookie so sorry for asking, but:

i tried installing the coapp first via `nix-alien` but firefox did not recognize it (loads forever), so installed it via @WolfangAukang's NUR, but now the browser wants me to update the coapp (which is pinned to 1.6.3 here it seems)

so: how can i update this? 

( i tried cloning it but running `update.sh` fails as node2nix runs into `TypeError: Cannot read properties of undefined (reading 'dependencies')`)
