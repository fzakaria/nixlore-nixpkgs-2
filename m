From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cryptopp: 8.2.0 -> 8.4.0
Date: Sat, 23 Jan 2021 12:24:29 +0000
Message-ID: <110555.c765946550@nixpkgs.nixlore.dev>
In-Reply-To: <110555@nixpkgs.nixlore.dev>
References: <110555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110555#issuecomment-765946550
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like the issue is caused by a change in `Boost` which is unrelated to this change as far as I can see. Should we mark the `scylladb` package as broken?

Broke on master since a longer time, too. Feel free to mark it broken.
