From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vym: 2.7.1 -> 2.8.42
Date: Mon, 24 Oct 2022 01:56:46 +0000
Message-ID: <191820.c1288302440@nixpkgs.nixlore.dev>
In-Reply-To: <191820@nixpkgs.nixlore.dev>
References: <191820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191820#issuecomment-1288302440
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have found the bug: vym seeks hardcoded paths.

This should be reported to upstream.

@onny, wanna do the honors?
