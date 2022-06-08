From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python build No matching distribution found for isoduration; extra == "format"
Date: Wed, 08 Jun 2022 21:31:49 +0000
Message-ID: <176931.c1150435129@nixpkgs.nixlore.dev>
In-Reply-To: <176931@nixpkgs.nixlore.dev>
References: <176931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176931#issuecomment-1150435129
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bravado-core` was fixed on `master` in #174952 but it looks like the backport to 22.05 [failed](https://github.com/NixOS/nixpkgs/pull/174952#issuecomment-1148467402).
