From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: 1.16.5 -> 2.6.0
Date: Wed, 19 Jan 2022 09:01:57 +0000
Message-ID: <155561.c1016222209@nixpkgs.nixlore.dev>
In-Reply-To: <155561@nixpkgs.nixlore.dev>
References: <155561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155561#issuecomment-1016222209
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review is trying to merge this on master instead of the release branch and failing. `nixosTests.sssd-ldap` and `nixosTests.sssd` build successfully though, so this should be fine.
