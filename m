From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nickel: fix darwin build
Date: Mon, 17 Jul 2023 14:48:09 +0000
Message-ID: <242966.c1638303115@nixpkgs.nixlore.dev>
In-Reply-To: <242966@nixpkgs.nixlore.dev>
References: <242966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242966#issuecomment-1638303115
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not the usual `libiconv`/`Security` issue, it's something related to py0.
Upstream PR regarding this issue: https://github.com/tweag/nickel/pull/1454.
