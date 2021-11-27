From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [21.11] nixStable: 2.4 -> 2.3.16
Date: Sat, 27 Nov 2021 18:21:58 +0000
Message-ID: <147511.c980780591@nixpkgs.nixlore.dev>
In-Reply-To: <147511@nixpkgs.nixlore.dev>
References: <147511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147511#issuecomment-980780591
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would the version of Nix available for download from nixos.org be reverted as well? The 2.4 installer has a number of fixes and improvements for Darwin. I’m pretty sure the 2.3 installer doesn’t even work on macOS 12 due to changes Apple made that broke the installer’s read-only root detection logic.
