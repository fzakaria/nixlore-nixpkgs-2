From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.smbprotocol: 1.5.1 -> 1.6.1
Date: Sat, 31 Jul 2021 16:42:14 +0000
Message-ID: <131880.c890373523@nixpkgs.nixlore.dev>
In-Reply-To: <131880@nixpkgs.nixlore.dev>
References: <131880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131880#issuecomment-890373523
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `python38Packages.imgaug` has an infinite looping test as a result of this PR (when I ran `nixpkgs-review` it didn't terminate).
