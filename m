From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarfs: init at 0.6.1
Date: Tue, 19 Jul 2022 02:25:35 +0000
Message-ID: <181723.r1042733571@nixpkgs.nixlore.dev>
In-Reply-To: <181723@nixpkgs.nixlore.dev>
References: <181723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181723#pullrequestreview-1042733571
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi! Thank you for your first submission to Nixpkgs.

I finally got around to preparing [my derivation](https://github.com/tpwrules/nixpkgs/blob/1fbed16754ff6a1633cfab69e80ffcdcff7274cd/pkgs/tools/filesystems/dwarfs/default.nix) for submission but saw that you made this one first and thus deserve the credit.

That said, there are some things I'd like you to change about yours before it is ready for submission. I highly encourage you to take the logic from mine about enabling building and running the tests. As for the other differences, that's your choice.
