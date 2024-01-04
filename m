From: "roconnor-blockstream" <roconnor-blockstream@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update libjxl dependencies, fix static compilation
Date: Thu, 04 Jan 2024 23:31:11 +0000
Message-ID: <179102.c1877903828@nixpkgs.nixlore.dev>
In-Reply-To: <179102@nixpkgs.nixlore.dev>
References: <179102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179102#issuecomment-1877903828
X-GitHub-Login: roconnor-blockstream
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dali99 Is there some way to patch `pprof` shebangs so that it refers to a fixed perl derivation?  I'd like to run `pprof` in a pure environment.
