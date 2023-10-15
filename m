From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runInMkShell: init
Date: Sun, 15 Oct 2023 09:47:02 +0000
Message-ID: <256153.r1678757076@nixpkgs.nixlore.dev>
In-Reply-To: <256153@nixpkgs.nixlore.dev>
References: <256153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256153#pullrequestreview-1678757076
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This idea fits the direction Nix+Nixpkgs should take; see comment.

I hope you can refactor it to share code for with the dockerTools function.
If done later, it might feel like `runInMkShell` is hard to change.
