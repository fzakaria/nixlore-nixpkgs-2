From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GNOME: clean up old packages
Date: Wed, 26 Oct 2022 13:45:48 +0000
Message-ID: <197884.c1292075678@nixpkgs.nixlore.dev>
In-Reply-To: <197884@nixpkgs.nixlore.dev>
References: <197884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197884#issuecomment-1292075678
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package removals LGTM, not sure if we could mention the attr path in the throw message though :thinking: (I am addressing this [here](https://github.com/NixOS/nixpkgs/pull/196511/files#diff-19d3fba14ade9534ceea0c8a39fa74a41ed3ec2941fa2d420d57f1205f3ef10c), it looks not that easy to understand if we don't `--show-trace`)

https://user-images.githubusercontent.com/20080233/198041765-ed0d9535-89c0-4c45-b4c2-85b781d25d1b.png
