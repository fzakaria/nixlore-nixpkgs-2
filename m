From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{jax,jaxlib}: update to 0.4.14
Date: Tue, 08 Aug 2023 08:03:25 +0000
Message-ID: <246712.c1669117027@nixpkgs.nixlore.dev>
In-Reply-To: <246712@nixpkgs.nixlore.dev>
References: <246712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246712#issuecomment-1669117027
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checked array_record packaging, so we are downloading a x86_64-linux wheel which definitely won't work on aarch64-linux.
