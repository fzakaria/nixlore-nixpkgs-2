From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutar: pull missing `libintl` dependency on Darwin
Date: Sun, 23 Jul 2023 08:27:38 +0000
Message-ID: <244996.c1646779824@nixpkgs.nixlore.dev>
In-Reply-To: <244996@nixpkgs.nixlore.dev>
References: <244996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244996#issuecomment-1646779824
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a caveat: on `staging` `darwin` is a bit broken for https://github.com/NixOS/nixpkgs/pull/244400#issuecomment-1646774584 . I tested on `staging-23.0.5`. Builds fine.
