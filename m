From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mautrix-signal: init at 0.1.1
Date: Wed, 14 Apr 2021 12:53:34 +0000
Message-ID: <119285.c819494513@nixpkgs.nixlore.dev>
In-Reply-To: <119285@nixpkgs.nixlore.dev>
References: <119285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119285#issuecomment-819494513
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review, I've applied the changes.

I've also added signald which is necessary to use mautrix-signal.

I have a couple of modules set up to use these packages but I think I'll leave them to another PR

Also I have no idea how gradle works, and really cargo-culted my way through it.
