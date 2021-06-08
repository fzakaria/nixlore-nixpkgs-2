From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remote-touchpad: 1.0.1 -> 1.0.2
Date: Tue, 08 Jun 2021 03:29:30 +0000
Message-ID: <125875.c856409989@nixpkgs.nixlore.dev>
In-Reply-To: <125875@nixpkgs.nixlore.dev>
References: <125875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125875#issuecomment-856409989
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does @r-ryantm determine which attributes to run nix-update for?

The main source of information is https://repology.org/ which allows us to generate a list of outdated packages. It also can get information from PyPI and GithubReleases.
