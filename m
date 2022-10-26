From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dex-oidc: 2.35.1 -> 2.35.3
Date: Wed, 26 Oct 2022 22:47:45 +0000
Message-ID: <195310.c1292746382@nixpkgs.nixlore.dev>
In-Reply-To: <195310@nixpkgs.nixlore.dev>
References: <195310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195310#issuecomment-1292746382
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably because of a recent go bump which needs extra syscalls.
