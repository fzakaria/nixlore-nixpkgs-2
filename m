From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vscode-extensions.vadimcn.vscode-lldb: 1.5.3 -> 1.6.1 and refactor
Date: Wed, 06 Jan 2021 19:25:47 +0000
Message-ID: <101179.c755557067@nixpkgs.nixlore.dev>
In-Reply-To: <101179@nixpkgs.nixlore.dev>
References: <101179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101179#issuecomment-755557067
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Revert changes about `utillinux` and `util-linux` according to  https://github.com/NixOS/nixpkgs/pull/108596/#pullrequestreview-562887453
Unfortunately these two PR conflicts with each other. :cry:  I'm not sure whether to merge these changes, they are not quite relevant.
