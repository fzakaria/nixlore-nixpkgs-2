From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 8.0.4 -> 8.1.0
Date: Tue, 12 Sep 2023 07:24:26 +0000
Message-ID: <251154.c1715147099@nixpkgs.nixlore.dev>
In-Reply-To: <251154@nixpkgs.nixlore.dev>
References: <251154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251154#issuecomment-1715147099
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think so — the fix is [queued](https://lore.kernel.org/qemu-devel/20230909130020.352951-10-mjt@tls.msk.ru/) for 8.0.5, [which will probably be released in 9 days](https://lore.kernel.org/qemu-devel/qemu-stable-8.0.5-20230909155813@cover.tls.msk.ru/).  If you need a fix faster than that, we could apply just that patch on 23.05.
