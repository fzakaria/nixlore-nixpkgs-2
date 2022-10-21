From: "Icy-Thought" <Icy-Thought@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galaxy-buds-client: add desktop file
Date: Fri, 21 Oct 2022 00:14:04 +0000
Message-ID: <196986.c1286298919@nixpkgs.nixlore.dev>
In-Reply-To: <196986@nixpkgs.nixlore.dev>
References: <196986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196986#issuecomment-1286298919
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> lets move that to meta.mainProgram to also fix `nix run`.

Was not aware of that option until now! 
Moved it to `meta.mainProgram` as you had suggested.
