From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] river: 0.1.0 -> 0.1.2
Date: Fri, 21 Jan 2022 19:02:22 +0000
Message-ID: <156086.c1018780267@nixpkgs.nixlore.dev>
In-Reply-To: <156086@nixpkgs.nixlore.dev>
References: <156086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156086#issuecomment-1018780267
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the overrides for specific `zig` and `wlroots` versions because it works with latest. Should I be pinning that to the latest versions to ensure compatibility or is this okay for now and we can fix if something breaks?
