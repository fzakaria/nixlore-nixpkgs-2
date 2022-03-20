From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] CODEOWNERS: add @NixOS/systemd for systemd files
Date: Sun, 20 Mar 2022 15:08:09 +0000
Message-ID: <164850.c1073271051@nixpkgs.nixlore.dev>
In-Reply-To: <164850@nixpkgs.nixlore.dev>
References: <164850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164850#issuecomment-1073271051
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Only adding `@NixOS/systemd` won't work since the team itself has no write access (and same to `@NixOS/darwin-maintainers`).

Thanks for the suggestion. I incorrectly followed the one existing examples. Another vote for https://github.com/NixOS/nixpkgs/pull/162044 to clean things up and make sure there are no incorrect examples to pull from anymore :+1:

I added the members of systemd as well. I kept the systemd team. I'll remove the systemd team once https://github.com/NixOS/nixpkgs/pull/162044 is merged.
