From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: pending-{set,clear}
Date: Sun, 23 Aug 2020 22:34:33 +0000
Message-ID: <96056.c678833396@nixpkgs.nixlore.dev>
In-Reply-To: <96056@nixpkgs.nixlore.dev>
References: <96056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96056#issuecomment-678833396
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Guess we need a token, it would need to have `repo:status` and `public_repo` scopes. The tokens username/avi is shown as having set the status so we'll want one from a bot and not a real user.

cc @domenkozar @zimbatm

@GrahamcOfBorg would probably be the easiest to use but not sure that anyone else has the keys to it? @cole-h Do you know?
