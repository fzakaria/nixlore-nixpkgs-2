From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rm-improved: init at 0.13.0
Date: Mon, 19 Jul 2021 14:17:34 +0000
Message-ID: <130641.r709598501@nixpkgs.nixlore.dev>
In-Reply-To: <130641@nixpkgs.nixlore.dev>
References: <130641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130641#pullrequestreview-709598501
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The derivation itself LGTM. Per [guidelines](https://nixos.org/manual/nixpkgs/stable/#:~:text=if%20you%20have%20commits%20pkg-name%3A%20oh%2C%20forgot%20to%20insert%20whitespace%3A%20squash%20commits%20in%20this%20case.%20use%20git%20rebase%20-i.), you should rebase this into 2 commits:
- maintainers: add nils-degroot
- rm-improved: init at 0.13.0
