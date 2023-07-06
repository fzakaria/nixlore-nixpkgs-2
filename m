From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Linux kernel updates 2023-07-05
Date: Thu, 06 Jul 2023 19:48:28 +0000
Message-ID: <241759.c1624225422@nixpkgs.nixlore.dev>
In-Reply-To: <241759@nixpkgs.nixlore.dev>
References: <241759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241759#issuecomment-1624225422
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe this could be an opportunity to instead change `update.sh` to accept either `hash` or `sha256` and canonicalize whatever it was to `hash`.
