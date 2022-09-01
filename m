From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: Fix wrapOBS double-including the built-in plugins
Date: Thu, 01 Sep 2022 21:37:33 +0000
Message-ID: <186548.c1234808837@nixpkgs.nixlore.dev>
In-Reply-To: <186548@nixpkgs.nixlore.dev>
References: <186548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186548#issuecomment-1234808837
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opened https://github.com/NixOS/nixpkgs/pull/189351

I'm open to the discussion whether or not we should include plugins' other files but for now we should restore the status quo and not break people's setups in largely unrelated bugfixes.
