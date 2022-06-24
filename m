From: "NANASHI0X74" <NANASHI0X74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Flutter: 2.10.1->3.0.4
Date: Fri, 24 Jun 2022 15:40:07 +0000
Message-ID: <173200.c1165695778@nixpkgs.nixlore.dev>
In-Reply-To: <173200@nixpkgs.nixlore.dev>
References: <173200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173200#issuecomment-1165695778
X-GitHub-Login: NANASHI0X74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, I've understood the issue- I installed the android sdk via a shell.nix and its nixpkgs input was outdated. Now flutter run works for me :D
