From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wine{Unstable,Staging}: 6.7 -> 6.9
Date: Fri, 28 May 2021 12:12:52 +0000
Message-ID: <124691.c850375025@nixpkgs.nixlore.dev>
In-Reply-To: <124691@nixpkgs.nixlore.dev>
References: <124691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124691#issuecomment-850375025
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This broke compatibility with yabridge, so I've bumped the version and added a modified upstream patch to fix the build.

@SFrijters Oh right thank you. My PR to upgrade yabridge hasn't been merged yet: https://github.com/NixOS/nixpkgs/pull/121715. If it makes things easier I can close it so we can take these changes instead.
