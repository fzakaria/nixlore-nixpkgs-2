From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchzip: get write permission on unpacked directory
Date: Fri, 04 Dec 2020 03:55:33 +0000
Message-ID: <105845.c738549340@nixpkgs.nixlore.dev>
In-Reply-To: <105845@nixpkgs.nixlore.dev>
References: <105845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105845#issuecomment-738549340
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Amazing! Thanks for finding the regression.

Does _nixpkgs_ or Nix itself have any single-user testing setup?
I wonder if there's something we can do to stop this from regressing again.
