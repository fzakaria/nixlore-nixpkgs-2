From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: get_iplayer: broken on aarch64-darwin
Date: Thu, 17 Aug 2023 18:18:03 +0000
Message-ID: <249578.c1682753291@nixpkgs.nixlore.dev>
In-Reply-To: <249578@nixpkgs.nixlore.dev>
References: <249578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249578#issuecomment-1682753291
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi many thanks for the detailed bug report. 
I've released a fix for this issue on nix-darwin which has just been merged into master. It'll be a few days before it gets pushed to nix packages. I'll ping you then to check if the fix works on your end. Many thanks.
