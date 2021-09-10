From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Chowtapemodel: unstable-2020-12-12 -> 2.10.0
Date: Fri, 10 Sep 2021 19:19:54 +0000
Message-ID: <136762.r751724982@nixpkgs.nixlore.dev>
In-Reply-To: <136762@nixpkgs.nixlore.dev>
References: <136762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136762#pullrequestreview-751724982
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

segfaults at startup for me (x86_64 linux nixos 21.05). Also did you check that open-file dialogs work because this probably needs wrapGappsHook.
