From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiledb: don't require AVX2 instructions
Date: Mon, 31 Jul 2023 20:50:58 +0000
Message-ID: <245884.r1555758103@nixpkgs.nixlore.dev>
In-Reply-To: <245884@nixpkgs.nixlore.dev>
References: <245884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245884#pullrequestreview-1555758103
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Might want to squash + reword the commit (since it now defaults to whatever `hostPlatform` supports)

Reviewed-by: ius <ius@users.noreply.github.com>
