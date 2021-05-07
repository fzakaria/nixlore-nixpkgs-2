From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openconnect: fix paths to systemd tools in vpnc-script
Date: Fri, 07 May 2021 19:07:49 +0000
Message-ID: <121917.c834705393@nixpkgs.nixlore.dev>
In-Reply-To: <121917@nixpkgs.nixlore.dev>
References: <121917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121917#issuecomment-834705393
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your approach looks good, but if you feel adventurous this looks like a perfect use case for resholve, see pkgs/development/misc/resholve/README.md
