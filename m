From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: 0.7.1 -> 0.8.0
Date: Fri, 04 Jun 2021 21:32:55 +0000
Message-ID: <125722.c855009990@nixpkgs.nixlore.dev>
In-Reply-To: <125722@nixpkgs.nixlore.dev>
References: <125722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125722#issuecomment-855009990
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, @andrewrk !
I have noticed you did a `checkPhase` to Zig, but the new release does not have the same file at the same place.
Then I removed the checkPhase entirely.

Any recommendations on this?
