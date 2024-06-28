From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ipopt does not set pkgConfigModules
Date: Fri, 28 Jun 2024 22:10:45 +0000
Message-ID: <254307.c2197719623@nixpkgs.nixlore.dev>
In-Reply-To: <254307@nixpkgs.nixlore.dev>
References: <254307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254307#issuecomment-2197719623
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently building casadi with ipopt without doing the above (just the usual `pkg-config` in `nativeBuildInputs` and `ipopt` in `buildInputs`. Did someone fix this / can this be closed?
