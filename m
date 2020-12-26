From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: provide a pre-made kernel signing key
Date: Sat, 26 Dec 2020 12:20:45 +0000
Message-ID: <107524.c751350752@nixpkgs.nixlore.dev>
In-Reply-To: <107524@nixpkgs.nixlore.dev>
References: <107524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107524#issuecomment-751350752
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes it did lock a few things down but, without enforced signatures, you could get access to those anyways because you could insert an arbitrary module so I don't think we'd lose anything.

https://github.com/NixOS/nixpkgs/pull/107625
