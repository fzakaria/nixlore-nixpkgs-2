From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: genericUpdater fails if nix-command isn't enabled
Date: Thu, 30 Jun 2022 19:05:21 +0000
Message-ID: <179602.c1171574271@nixpkgs.nixlore.dev>
In-Reply-To: <179602@nixpkgs.nixlore.dev>
References: <179602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179602#issuecomment-1171574271
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the script was written, `nix edit` worked without any further options. `--extra-experimental-features nix-command` was introduced later.
