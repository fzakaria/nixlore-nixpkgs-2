From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamescope: rename libseat to seatd
Date: Thu, 11 Aug 2022 14:09:33 +0000
Message-ID: <186100.c1212040922@nixpkgs.nixlore.dev>
In-Reply-To: <186100@nixpkgs.nixlore.dev>
References: <186100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186100#issuecomment-1212040922
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you plan to add more to this PR, or why is it in draft mode?

It's in draft mode because I couldn't figure out why the alias wasn't removed in master/staging/staging-next. And it this errors this way in nixpkgs-review. Basically the problem only appears in nixpkgs-review. Which is odd. While it initially it seemed straight forward, it seems it wasn't. Ideas?

The explanation of alias removal is a good one but I just couldn't track it's removal, despite observing such behavior.
