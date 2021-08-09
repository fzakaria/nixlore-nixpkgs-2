From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enchant: Add nuspell support
Date: Mon, 09 Aug 2021 09:37:08 +0000
Message-ID: <133205.c895084666@nixpkgs.nixlore.dev>
In-Reply-To: <133205@nixpkgs.nixlore.dev>
References: <133205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133205#issuecomment-895084666
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Do we want to keep hunspell now when nuspell is supposed to support its files?
- Did you check that this does not cause linking issues for stuff linking to enchant like aspell/hspell did?
