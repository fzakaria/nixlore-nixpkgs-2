From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flintlock: 0.4.0 -> 0.5.0
Date: Sat, 21 Jan 2023 13:35:37 +0000
Message-ID: <210591.r1264625687@nixpkgs.nixlore.dev>
In-Reply-To: <210591@nixpkgs.nixlore.dev>
References: <210591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210591#pullrequestreview-1264625687
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ldflags is probably not correct after the org move, can you also [update ldflags](https://github.com/weaveworks-liquidmetal/flintlock/blame/main/Makefile#L5)?
