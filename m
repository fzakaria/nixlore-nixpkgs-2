From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-coredump: fix group id
Date: Thu, 09 Feb 2023 05:29:58 +0000
Message-ID: <215345.c1423656487@nixpkgs.nixlore.dev>
In-Reply-To: <215345@nixpkgs.nixlore.dev>
References: <215345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215345#issuecomment-1423656487
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So these uid/gid allocations are NixOS specific (and arbitrary)? Failed to find any related doc upstream.
