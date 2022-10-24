From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oath-toolkit: replace update script with nix-update
Date: Mon, 24 Oct 2022 14:43:41 +0000
Message-ID: <197439.c1289148046@nixpkgs.nixlore.dev>
In-Reply-To: <197439@nixpkgs.nixlore.dev>
References: <197439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197439#issuecomment-1289148046
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally it wouldn't say `Remove update script`, because that could be interpreted as removing `passthru.updateScript`, which clearly isn't happening.
