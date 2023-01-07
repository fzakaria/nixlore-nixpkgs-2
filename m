From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nagelfar: init at 1.3.3
Date: Sat, 07 Jan 2023 23:54:21 +0000
Message-ID: <199106.r1239715725@nixpkgs.nixlore.dev>
In-Reply-To: <199106@nixpkgs.nixlore.dev>
References: <199106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199106#pullrequestreview-1239715725
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

* Please also add the new package to `pkgs/top-level/all-packages.nix` such that it can be built… Traditionally in the same commit that also adds the implementing file.
* Please reorder your commits, such that the maintainer exists before you use it
