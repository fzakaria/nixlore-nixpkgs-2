From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: remove unused forceImportAll option
Date: Sat, 07 Nov 2020 00:20:32 +0000
Message-ID: <102809.c723357002@nixpkgs.nixlore.dev>
In-Reply-To: <102809@nixpkgs.nixlore.dev>
References: <102809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102809#issuecomment-723357002
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you add a `mkRemovedOptionModule` with a small message letting the users know why this was removed?
