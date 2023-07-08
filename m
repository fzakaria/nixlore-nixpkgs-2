From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Create a .NET maintainers team
Date: Sat, 08 Jul 2023 12:46:32 +0000
Message-ID: <239360.c1627236403@nixpkgs.nixlore.dev>
In-Reply-To: <239360@nixpkgs.nixlore.dev>
References: <239360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239360#issuecomment-1627236403
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO it'd be worth adding members to the team now so that the docs are accurate as soon as the PR is merged & CODEOWNERS can also be set to the team rather than in a second PR

Ok, I added the members so that it aligns with `team-list.nix`. If somebody doesn't want to be in that group, let me know and I'll change it. I think anybody can also leave the group when they want.

I'll leave CODEOWNERS as-is, since from what I understand how the file works, the entire group would need write access, which wont align with how nixpkgs maintainer access is given.
