From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] check-meta.nix, lib/types.nix: type check changes, more documentation
Date: Mon, 19 Sep 2022 10:51:55 +0000
Message-ID: <191171.c1250862844@nixpkgs.nixlore.dev>
In-Reply-To: <191171@nixpkgs.nixlore.dev>
References: <191171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191171#issuecomment-1250862844
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A deep check is not off the table and I'd love to see it eventually. But people had a lot of requirements for that –which is fine– and given that my main goal is to implement RFC 127 at the moment, I will not be the person implementing this. Therefore, I settled on properly documenting the the status quo which is the shallow check.

I added myself as CODEOWNER for that file and I will definitely review and help out whoever wants to tackle this in the future.
