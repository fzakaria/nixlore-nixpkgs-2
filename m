From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waf: 2.0.22 -> 2.0.23
Date: Sat, 18 Dec 2021 02:01:05 +0000
Message-ID: <151083.c997123674@nixpkgs.nixlore.dev>
In-Reply-To: <151083@nixpkgs.nixlore.dev>
References: <151083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151083#issuecomment-997123674
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@panicgh You're welcome!

One can always submit their own PR to backport, see https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#backporting-changes, however, in this case, it would have to be based on the `staging-21.11` branch.

Why do you want this backported? Is it because of the first bugfix?
