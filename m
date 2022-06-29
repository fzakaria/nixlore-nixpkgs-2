From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use `systemd-nspawn` as OCI backend
Date: Wed, 29 Jun 2022 09:13:55 +0000
Message-ID: <177602.c1169730795@nixpkgs.nixlore.dev>
In-Reply-To: <177602@nixpkgs.nixlore.dev>
References: <177602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177602#issuecomment-1169730795
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can come up with declarative image management, or simply stuff everything into /var/lib/whatever just like docker or podman do and then forget about them.
