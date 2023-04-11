From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby-packages: add jekyll-archives, jekyll-spaceship
Date: Tue, 11 Apr 2023 12:16:59 +0000
Message-ID: <225719.c1503224390@nixpkgs.nixlore.dev>
In-Reply-To: <225719@nixpkgs.nixlore.dev>
References: <225719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225719#issuecomment-1503224390
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Please follow these steps https://nixos.org/manual/nixpkgs/stable/#adding-a-gem-to-the-default-gemset
`/pkgs/top-level/ruby-packages.nix` is auto-generated and it will be overwritten the next time we update the gems.
