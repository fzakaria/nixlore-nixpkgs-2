From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: create boot entries for specialisations
Date: Sun, 31 Oct 2021 11:41:51 +0000
Message-ID: <108338.c955684051@nixpkgs.nixlore.dev>
In-Reply-To: <108338@nixpkgs.nixlore.dev>
References: <108338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108338#issuecomment-955684051
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this probably needs a larger refactoring to swap what I named "SystemIdentifier" to a proper dataclass or something. But I think that's probably deserving of a separate change.
