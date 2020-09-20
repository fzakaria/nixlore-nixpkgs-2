From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helio-workstation: 2.2 -> 3.1
Date: Sun, 20 Sep 2020 17:40:14 +0000
Message-ID: <94950.c695814598@nixpkgs.nixlore.dev>
In-Reply-To: <94950@nixpkgs.nixlore.dev>
References: <94950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94950#issuecomment-695814598
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds and runs, but everywhere I'd expect text, there is empty space.
Therefore I haven't been able to find the preferences menu, and have not been able to configure it to use jack.

Does it work for you, @suhr?

I did:
```
nixpkgs-review pr 94950
./results/helio-workstation/bin/Helio
```
