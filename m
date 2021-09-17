From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add isMachO helper function
Date: Fri, 17 Sep 2021 19:10:40 +0000
Message-ID: <133808.c922020502@nixpkgs.nixlore.dev>
In-Reply-To: <133808@nixpkgs.nixlore.dev>
References: <133808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133808#issuecomment-922020502
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (I don't know how much it's urgent.)

It was supposed to provide the helper function that would serve as the base for a simpler fix to #102044, instead of #131378.

But I wasn't expecting total breakage of the Nix ecosystem with normal Bash code.
