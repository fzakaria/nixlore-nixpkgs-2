From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpv: enable swift support
Date: Tue, 07 Feb 2023 08:14:50 +0000
Message-ID: <214944.r1286591419@nixpkgs.nixlore.dev>
In-Reply-To: <214944@nixpkgs.nixlore.dev>
References: <214944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214944#pullrequestreview-1286591419
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 214944` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- mpv

Diff LGTM and it works just fine on aarch64-darwin.

Closure size optimisation can come later, that's not a hard blocker IMO.

Once the x86 issue is fixed, this is good to go.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
