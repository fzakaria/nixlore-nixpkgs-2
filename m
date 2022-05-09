From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Pallets project updates
Date: Mon, 09 May 2022 14:44:17 +0000
Message-ID: <171846.c1121197776@nixpkgs.nixlore.dev>
In-Reply-To: <171846@nixpkgs.nixlore.dev>
References: <171846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171846#issuecomment-1121197776
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be possible, but can also easily break packages that have a pin, so you need to make sure to follow the possible breakages through staging.

#170937
