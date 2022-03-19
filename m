From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abuild: 3.7.0 -> 3.9.0
Date: Sat, 19 Mar 2022 10:23:38 +0000
Message-ID: <163248.r914990250@nixpkgs.nixlore.dev>
In-Reply-To: <163248@nixpkgs.nixlore.dev>
References: <163248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163248#pullrequestreview-914990250
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds fine. The `wrapProgram` code seems to be a nice solution and compared to earlier versions of this package it's a great improvement :)
Since I was only using `abuild` I only checked this binary and it is working fine.

Reviewed-by: onny <onny@users.noreply.github.com>
