From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadowsocks-v2ray-plugin: 1.3.1 -> 1.3.2
Date: Fri, 30 Sep 2022 06:53:35 +0000
Message-ID: <193466.c1263179552@nixpkgs.nixlore.dev>
In-Reply-To: <193466@nixpkgs.nixlore.dev>
References: <193466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193466#issuecomment-1263179552
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this has to be built with Go 1.16, but that's no longer in nixpkgs. This has to be solved upstream (see https://github.com/shadowsocks/v2ray-plugin/issues/292). Closing for now.
