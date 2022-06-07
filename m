From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dxvk: refactor derivation and Darwin support
Date: Tue, 07 Jun 2022 14:08:56 +0000
Message-ID: <175851.c1148728006@nixpkgs.nixlore.dev>
In-Reply-To: <175851@nixpkgs.nixlore.dev>
References: <175851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175851#issuecomment-1148728006
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I removed FreeBSD from the list of platforms and also the compatibility shim. I’d really like to backport this for Linux users, but I can remove label if possibly breaking darwin is an issue.
