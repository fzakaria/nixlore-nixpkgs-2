From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pr-template: Clarify `sandbox` checkbox
Date: Mon, 19 Jun 2023 20:57:25 +0000
Message-ID: <238504.c1597745919@nixpkgs.nixlore.dev>
In-Reply-To: <238504@nixpkgs.nixlore.dev>
References: <238504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238504#issuecomment-1597745919
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nope ^^ `/tmp/nix-shell-47282-0/rc: line 3: nix-info: command not found`

Sorry, for some reason I thought `nix-info` was part of the `nix` package. 

> But honestly, before wasting your time some more, I'm not sure about how much benefit this checkbox brings in the first place. I mean we can all agree that it is currently completely dysfunctional and I see how your change attempts to improve it. But I think we've done pretty much fine without so far, so maybe simply remove that line in order to keep the list smaller?

People have so far complained that the current template has too many checkboxes, too few checkboxes, and the wrong checkboxes, so I'm just trying to make as neutral changes as possible.
