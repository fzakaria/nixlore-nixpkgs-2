From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pr-template: Clarify `sandbox` checkbox
Date: Mon, 19 Jun 2023 20:43:36 +0000
Message-ID: <238504.c1597736502@nixpkgs.nixlore.dev>
In-Reply-To: <238504@nixpkgs.nixlore.dev>
References: <238504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238504#issuecomment-1597736502
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope ^^
`/tmp/nix-shell-47282-0/rc: line 3: nix-info: command not found`

But honestly, before wasting your time some more, I'm not sure about how much benefit this checkbox brings in the first place. I mean we can all agree that it is currently completely dysfunctional and I see how your change attempts to improve it. But I think we've done pretty much fine without so far, so maybe simply remove that line in order to keep the list smaller?
