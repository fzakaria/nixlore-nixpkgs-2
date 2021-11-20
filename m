From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 21.11 Feature Freeze
Date: Sat, 20 Nov 2021 15:36:15 +0000
Message-ID: <140168.c974667379@nixpkgs.nixlore.dev>
In-Reply-To: <140168@nixpkgs.nixlore.dev>
References: <140168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140168#issuecomment-974667379
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reminder (to self) to backport these if they don't make it into the release before branch-off:

- [ ] <https://github.com/NixOS/nixpkgs/pull/146493>(`ghcWithPackages` on `aarch64-darwin`)
- [ ] <https://github.com/NixOS/nixpkgs/pull/146938> (more correct GHC 9.0.1 packaging)
