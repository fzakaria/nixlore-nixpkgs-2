From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-vkcapture: 1.1.3 -> 1.1.4
Date: Thu, 21 Jul 2022 12:42:27 +0000
Message-ID: <182333.r1046462271@nixpkgs.nixlore.dev>
In-Reply-To: <182333@nixpkgs.nixlore.dev>
References: <182333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182333#pullrequestreview-1046462271
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fixed ARM build

So, you should add it to platforms.

Also, shouldn't you be using the platforms from nixpkgs instead of hardcoded strings?
