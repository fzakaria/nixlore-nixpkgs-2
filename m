From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steamtinkerlaunch: doesn't do anything
Date: Tue, 03 Sep 2024 01:25:24 +0000
Message-ID: <210018.c2325442528@nixpkgs.nixlore.dev>
In-Reply-To: <210018@nixpkgs.nixlore.dev>
References: <210018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210018#issuecomment-2325442528
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And that was indeed the issue. [I have redone my steam state setup](https://github.com/Atemu/nixos-config/commit/a54578f2e336a6f3b0954f47bd01232da339b3cd) and it's working as expected now.
