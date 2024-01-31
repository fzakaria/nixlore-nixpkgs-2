From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang: Properly wrap clangd to make it usable
Date: Wed, 31 Jan 2024 12:37:12 +0000
Message-ID: <203434.c1919024838@nixpkgs.nixlore.dev>
In-Reply-To: <203434@nixpkgs.nixlore.dev>
References: <203434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203434#issuecomment-1919024838
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the `clang` derivation no longer ships with `clangd` (which is probably a better solution as `clangd` isn't useful for just building things), making this PR obsolete altogether.
