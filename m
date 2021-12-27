From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gvfs: fix libmtp udev package path
Date: Mon, 27 Dec 2021 19:53:34 +0000
Message-ID: <152289.c1001719342@nixpkgs.nixlore.dev>
In-Reply-To: <152289@nixpkgs.nixlore.dev>
References: <152289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152289#issuecomment-1001719342
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased my MTP test on master where this fix is merged. And voila, the test now passes. This seems to have fixed the issue. https://github.com/NixOS/nixpkgs/pull/146084
