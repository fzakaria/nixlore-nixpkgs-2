From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Brave Browser Extensions
Date: Tue, 08 Dec 2020 06:17:20 +0000
Message-ID: <96687.c740405136@nixpkgs.nixlore.dev>
In-Reply-To: <96687@nixpkgs.nixlore.dev>
References: <96687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96687#issuecomment-740405136
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't a full solution to the problem, and it's home-manager based instead of NixOS based, but at least for extensions that are in the chrome web store, it should be possible by a minor addition to https://github.com/nix-community/home-manager/blob/master/modules/programs/chromium.nix
