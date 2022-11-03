From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asymptote: fix build on aarch64-darwin
Date: Thu, 03 Nov 2022 10:20:22 +0000
Message-ID: <199258.r1166619449@nixpkgs.nixlore.dev>
In-Reply-To: <199258@nixpkgs.nixlore.dev>
References: <199258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199258#pullrequestreview-1166619449
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dependencies are broken on master.

Result of `nixpkgs-review pr 199258` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- asymptote

I've let it draw something but Preview wasn't able to convert the postscript to a PDF.
