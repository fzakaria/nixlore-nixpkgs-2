From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: remove PrivateTmp for netdata-ipc
Date: Wed, 26 Jul 2023 15:30:14 +0000
Message-ID: <245538.c1652051995@nixpkgs.nixlore.dev>
In-Reply-To: <245538@nixpkgs.nixlore.dev>
References: <245538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245538#issuecomment-1652051995
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @RaitoBezarius Unfortunately, as far as I know, netdata and netdatacli don't provide a way to customize path of the socket file

Please first open an issue upstream to discuss this and I believe that upstream will be glad to take such a patch, then we can apply it locally and fix the problem until they do an upgrade.
