From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fractal: fix build due to git dependencies in Cargo.lock
Date: Fri, 31 Mar 2023 16:14:26 +0000
Message-ID: <224093.c1492213681@nixpkgs.nixlore.dev>
In-Reply-To: <224093@nixpkgs.nixlore.dev>
References: <224093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224093#issuecomment-1492213681
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's ok to include the `Cargo.lock` in nixpkgs (and we have no better choice yet, check https://github.com/NixOS/nixpkgs/pull/217084 for context).
