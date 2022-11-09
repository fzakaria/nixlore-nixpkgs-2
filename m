From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_4_9: remove
Date: Wed, 09 Nov 2022 12:42:23 +0000
Message-ID: <200218.c1308694337@nixpkgs.nixlore.dev>
In-Reply-To: <200218@nixpkgs.nixlore.dev>
References: <200218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200218#issuecomment-1308694337
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124 I only see one conditional anyways (unless I'm completely missing something right now):
https://github.com/NixOS/nixpkgs/blob/636051e353461f073ac55d5d42c1ed062a345046/pkgs/os-specific/linux/kernel/common-config.nix#L394
