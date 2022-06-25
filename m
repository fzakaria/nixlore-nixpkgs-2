From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phrase-cli: 2.4.4 -> 2.4.10
Date: Sat, 25 Jun 2022 03:47:22 +0000
Message-ID: <176355.c1166184202@nixpkgs.nixlore.dev>
In-Reply-To: <176355@nixpkgs.nixlore.dev>
References: <176355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176355#issuecomment-1166184202
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not tested, can you try setting ldflags based on https://github.com/phrase/phrase-cli/blob/2.4.10/build/go_build.sh#L18
