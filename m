From: "sloane-shark" <sloane-shark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `fetchPijul`
Date: Sat, 23 Apr 2022 23:14:05 +0000
Message-ID: <121526.c1107663704@nixpkgs.nixlore.dev>
In-Reply-To: <121526@nixpkgs.nixlore.dev>
References: <121526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121526#issuecomment-1107663704
X-GitHub-Login: sloane-shark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a good high level outline on what needs to happen for the fetching process? I might be open to taking a stab at this, but just reading through the fetchgit source unassisted was a tad intimidating, I thought.

Does there also need to be some work done in nix itself to support something like using Pijul for tracking what is included in a flake?
