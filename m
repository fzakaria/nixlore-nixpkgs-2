From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/users-groups: move home dir creation to systemd tmpfiles
Date: Thu, 30 Mar 2023 21:51:40 +0000
Message-ID: <223932.c1491011815@nixpkgs.nixlore.dev>
In-Reply-To: <223932@nixpkgs.nixlore.dev>
References: <223932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223932#issuecomment-1491011815
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... but it seems like tmpfiles.d should do the trick. Pushed the change @ElvishJerricco
