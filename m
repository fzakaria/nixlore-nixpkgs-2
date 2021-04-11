From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libupnp: 1.14.4 -> 1.14.5
Date: Sun, 11 Apr 2021 11:47:23 +0000
Message-ID: <119044.c817294202@nixpkgs.nixlore.dev>
In-Reply-To: <119044@nixpkgs.nixlore.dev>
References: <119044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119044#issuecomment-817294202
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119044` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- amule
- amuleDaemon
- amuleGui
- pympress
- python38Packages.python-vlc
- python39Packages.python-vlc

  1 package built:

- libupnp

Hmm, all dependants are marked broken? There's also no maintainer listed.
