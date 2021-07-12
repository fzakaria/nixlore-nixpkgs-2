From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: 89.0.2 -> 90.0
Date: Mon, 12 Jul 2021 15:49:56 +0000
Message-ID: <130019.c878391349@nixpkgs.nixlore.dev>
In-Reply-To: <130019@nixpkgs.nixlore.dev>
References: <130019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130019#issuecomment-878391349
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should add the tag to automatically backport this to `release-21.05`.

That has to be evaluated on a case-by-case basis. Might require a certain nss or rust-cbindgen backport as well.
