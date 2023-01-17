From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: fix compile failure with latest curl (7.87.0)
Date: Tue, 17 Jan 2023 15:13:04 +0000
Message-ID: <211243.c1385578987@nixpkgs.nixlore.dev>
In-Reply-To: <211243@nixpkgs.nixlore.dev>
References: <211243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211243#issuecomment-1385578987
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes `nix build .#elfutils`, but building my NixOS configuration still fails due to another error. Looking at that.
