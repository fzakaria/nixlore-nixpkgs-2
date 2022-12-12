From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/avahi: revert closing firewall port by default
Date: Mon, 12 Dec 2022 13:15:03 +0000
Message-ID: <205399.c1346475900@nixpkgs.nixlore.dev>
In-Reply-To: <205399@nixpkgs.nixlore.dev>
References: <205399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205399#issuecomment-1346475900
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but in terms of how should a user be made aware that a particular configuration change causes a change

I like this statement. There is a ton of "magic" at work behind the scenes in NixOS modules that requires digging through source code so better documenting this to end users is a great idea. :+1:
