From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nimPackages.pixie: 1.1.3 -> 3.1.2
Date: Mon, 03 Jan 2022 15:56:01 +0000
Message-ID: <153233.c1004186143@nixpkgs.nixlore.dev>
In-Reply-To: <153233@nixpkgs.nixlore.dev>
References: <153233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153233#issuecomment-1004186143
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured it out, I need to use the `pkgsHostTarget` array to get dependencies.
