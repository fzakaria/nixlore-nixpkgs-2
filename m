From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-coredump: fix group id
Date: Wed, 22 Feb 2023 13:08:12 +0000
Message-ID: <215345.c1439989112@nixpkgs.nixlore.dev>
In-Reply-To: <215345@nixpkgs.nixlore.dev>
References: <215345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215345#issuecomment-1439989112
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely not, unless the user decides to do some manual migration. Or shall we guard this behind a stateVersion?
