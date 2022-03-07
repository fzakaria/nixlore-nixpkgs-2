From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Lemminx
Date: Mon, 07 Mar 2022 22:11:53 +0000
Message-ID: <100164.c1061190100@nixpkgs.nixlore.dev>
In-Reply-To: <100164@nixpkgs.nixlore.dev>
References: <100164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100164#issuecomment-1061190100
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the SHA now, who knows what happened.
However now it fails to build on the github action but builds fine on my machine... :man_shrugging: 
What's worse the [build log](https://logs.nix.ci/?key=nixos/nixpkgs.132335&attempt_id=f3b1ddd7-33a0-4122-bcde-5031be944305) says "1 dependencies couldn't be built" but doesn't say which one failed.
