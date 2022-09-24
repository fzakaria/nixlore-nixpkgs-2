From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [DRAFT] python310Packages.afdko: 3.9.0 -> 3.9.1
Date: Sat, 24 Sep 2022 08:00:11 +0000
Message-ID: <182941.c1256901299@nixpkgs.nixlore.dev>
In-Reply-To: <182941@nixpkgs.nixlore.dev>
References: <182941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182941#issuecomment-1256901299
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we revert 246216e599eefe157169d2deaec801206fd735d8 meanwhile? `staging` (and `staging-next`) is still broken by `3.9.1` update: https://github.com/NixOS/nixpkgs/pull/191333#issuecomment-1251937657 /cc @mweinelt
