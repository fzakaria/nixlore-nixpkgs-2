From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] modemmanager: 1.18.6 -> 1.18.10
Date: Thu, 12 May 2022 22:04:26 +0000
Message-ID: <172742.c1125462251@nixpkgs.nixlore.dev>
In-Reply-To: <172742@nixpkgs.nixlore.dev>
References: <172742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172742#issuecomment-1125462251
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I somehow blanked on that when reading the changelog. As I understand, if we don't expose it it's just a feature no one can use - not replacing any existing functionality.

I suppose what we need to do here is give users a way to provide scripts via the module.
