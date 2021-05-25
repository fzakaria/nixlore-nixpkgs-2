From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Revert nixExperimental / nixFlakes changes and deprecate nixFlakes attribute
Date: Tue, 25 May 2021 10:11:05 +0000
Message-ID: <123898.c847740156@nixpkgs.nixlore.dev>
In-Reply-To: <123898@nixpkgs.nixlore.dev>
References: <123898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123898#issuecomment-847740156
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would love if there was a nixpkgs config option `nixExperimentalOptions` or similar, so that people must still opt-in to using features considered unstable, but don't have to do so with a runtime, and sometimes (on non-NixOS) even stateful Nix config file.
