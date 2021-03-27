From: "hjones2199" <hjones2199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosign: init at 0.1.0
Date: Sat, 27 Mar 2021 17:27:56 +0000
Message-ID: <117812.r622687983@nixpkgs.nixlore.dev>
In-Reply-To: <117812@nixpkgs.nixlore.dev>
References: <117812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117812#pullrequestreview-622687983
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You forgot to add the derivation, pkgs/tools/security/cosign does not exist in your commit or on master. nixpkgs-review fails spectacularly.
