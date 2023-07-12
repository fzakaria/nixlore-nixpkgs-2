From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thunderbird: 102.13.0 -> 115.0
Date: Wed, 12 Jul 2023 23:38:59 +0000
Message-ID: <242970.c1633337538@nixpkgs.nixlore.dev>
In-Reply-To: <242970@nixpkgs.nixlore.dev>
References: <242970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242970#issuecomment-1633337538
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think adding it to `extraPatches` on thunderbird-115 is the least invasive way, if we intend to keep our system version in use.
