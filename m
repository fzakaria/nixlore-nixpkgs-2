From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `nix.gc.automatic`: default to true
Date: Thu, 26 Aug 2021 20:38:39 +0000
Message-ID: <120759.c906726826@nixpkgs.nixlore.dev>
In-Reply-To: <120759@nixpkgs.nixlore.dev>
References: <120759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120759#issuecomment-906726826
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should this be gated behind a `config.system.stateVersion`?
