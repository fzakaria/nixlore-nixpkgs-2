From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] nixos/systemd: don't require network-online.target for multi-user.target
Date: Sun, 14 Jan 2024 02:23:38 +0000
Message-ID: <258680.c1890826117@nixpkgs.nixlore.dev>
In-Reply-To: <258680@nixpkgs.nixlore.dev>
References: <258680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258680#issuecomment-1890826117
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it planned to make `multi-user.target` depend on `network.target` instead?

I don't think any other distributions do this.
