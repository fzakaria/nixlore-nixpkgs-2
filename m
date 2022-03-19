From: "peterwilli" <peterwilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos/luksroot: Add `askForPin` option
Date: Sat, 19 Mar 2022 12:18:38 +0000
Message-ID: <149241.c1073000118@nixpkgs.nixlore.dev>
In-Reply-To: <149241@nixpkgs.nixlore.dev>
References: <149241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149241#issuecomment-1073000118
X-GitHub-Login: peterwilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or `reusePassphrases` could just mean save the salt and/or pin for use with future disks, then an extra option would not have to be introduced. Thoughts?

What do you mean by "and/or"? How users can decide if they want to store the salt or the pin, or both?
