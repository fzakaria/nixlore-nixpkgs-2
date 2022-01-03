From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-21.11] apacheHttpd: 2.4.51 -> 2.4.52
Date: Mon, 03 Jan 2022 02:47:08 +0000
Message-ID: <153270.c1003841407@nixpkgs.nixlore.dev>
In-Reply-To: <153270@nixpkgs.nixlore.dev>
References: <153270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153270#issuecomment-1003841407
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry-picked back to `release-21.11` for testing...)

`nixpkgs-review` successful on macos 10.15 & nixos x86_64.

`nixosTests`: `php` `acme` `proxy` `wordpress` `mod_perl` `matomo` succeed, x86_64
