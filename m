From: "nuxeh" <nuxeh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] url-bot-rs: init at 0.3.1; nixos/url-bot-rs: init
Date: Wed, 15 Dec 2021 00:32:52 +0000
Message-ID: <105315.c994172999@nixpkgs.nixlore.dev>
In-Reply-To: <105315@nixpkgs.nixlore.dev>
References: <105315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105315#issuecomment-994172999
X-GitHub-Login: nuxeh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So now there's https://github.com/nuxeh/url-bot-rs/releases/tag/v0.4.0-rc.1. Still think a bit more testing is needed which I can't do till tomorrow, but it's a start at least.

Wondering if a HashMap TOML serialisation might map better to a Nix expression, rather than a vector, maybe I'll play around with that some more, also.
