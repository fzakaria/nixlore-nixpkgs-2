From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gobject-introspection: use objdump -p instead of prelink-rtld
Date: Wed, 27 Jul 2022 21:07:55 +0000
Message-ID: <183145.r1053228394@nixpkgs.nixlore.dev>
In-Reply-To: <183145@nixpkgs.nixlore.dev>
References: <183145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183145#pullrequestreview-1053228394
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff looks good to me, and I like the solution a lot more than the prelink solution which felt quite hacky. This still sounds a bit hacky but at least uses maintained tools 🙂

Reviewed-by: Mindavi <Mindavi@users.noreply.github.com>
