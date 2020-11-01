From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure: 1.10.1.645 -> 1.10.1.727
Date: Sun, 01 Nov 2020 12:46:16 +0000
Message-ID: <102272.c720082877@nixpkgs.nixlore.dev>
In-Reply-To: <102272@nixpkgs.nixlore.dev>
References: <102272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102272#issuecomment-720082877
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> gyp-mac-tool: /usr/bin/env: bad interpreter: Operation not permitted

Could this be a problem with Mac OS Catalina? I see reports about that by googling for that error.
In any case we need to wait someone with darwin experience to debug this further, as I only have access to x86-64 linux.
