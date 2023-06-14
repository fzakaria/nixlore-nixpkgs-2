From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] build-support/gradle: init
Date: Wed, 14 Jun 2023 11:46:59 +0000
Message-ID: <235058.c1591037555@nixpkgs.nixlore.dev>
In-Reply-To: <235058@nixpkgs.nixlore.dev>
References: <235058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235058#issuecomment-1591037555
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From what I see it's demonstrably false (see this for example)

See https://github.com/NixOS/nixpkgs/pull/217084#issuecomment-1456894554.
Yes there are exceptions when it's not possible in another way, but using a Cargo.lock in nixpkgs is an exception rather than the rule as discussed in the link I provided.

> Can you link me to the discussion?

* One example is the link I provided above
* Another example is https://github.com/NixOS/nix/issues/2270 (and the PRs linked in there)
