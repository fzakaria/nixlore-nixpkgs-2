From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix mdadm monitor service
Date: Sun, 10 Sep 2023 20:56:31 +0000
Message-ID: <123466.c1712934780@nixpkgs.nixlore.dev>
In-Reply-To: <123466@nixpkgs.nixlore.dev>
References: <123466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123466#issuecomment-1712934780
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point… maybe printing this warning (by default) on every system with a stateVersion < 23.11 isn't that great :grimacing:
