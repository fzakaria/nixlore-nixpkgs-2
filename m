From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] anbox: fixes and upgrades
Date: Sun, 06 Jun 2021 17:47:55 +0000
Message-ID: <125600.c855435780@nixpkgs.nixlore.dev>
In-Reply-To: <125600@nixpkgs.nixlore.dev>
References: <125600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125600#issuecomment-855435780
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's neded. What does this service actually do?

AFAIUI it's not needed, as upstream anbox doesn't seem to rely on it for any behaviour anymore? The `.desktop` files from upstream just start intents as needed. I never ended up using it in my testing.
