From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] beam-packages: move wxSupport arg up to package set, add beam_nox
Date: Sun, 31 Jan 2021 11:42:13 +0000
Message-ID: <107394.c770368964@nixpkgs.nixlore.dev>
In-Reply-To: <107394@nixpkgs.nixlore.dev>
References: <107394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107394#issuecomment-770368964
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bootstrapping arguments are the second set of arguments in erlang's generic-builder.nix, confusing everyone. However, I think it's done now.
