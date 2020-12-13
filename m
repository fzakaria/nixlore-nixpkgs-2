From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 246.6 -> 247
Date: Sun, 13 Dec 2020 23:31:13 +0000
Message-ID: <102355.c744087852@nixpkgs.nixlore.dev>
In-Reply-To: <102355@nixpkgs.nixlore.dev>
References: <102355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102355#issuecomment-744087852
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have broken the channel-blocking networking.networkd.privacy test: #106858.
