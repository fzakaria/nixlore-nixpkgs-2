From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runc: add wrapper for systemd
Date: Sun, 22 Nov 2020 19:13:02 +0000
Message-ID: <104545.c731822019@nixpkgs.nixlore.dev>
In-Reply-To: <104545@nixpkgs.nixlore.dev>
References: <104545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104545#issuecomment-731822019
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you also add `procps` to the wrapper? That seems to be required by `runc ps`…
