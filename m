From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glib package directory needs to have dbus uuid
Date: Wed, 27 Nov 2024 18:54:24 +0000
Message-ID: <166741.c2504589157@nixpkgs.nixlore.dev>
In-Reply-To: <166741@nixpkgs.nixlore.dev>
References: <166741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166741#issuecomment-2504589157
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Systemd nowadays should generate `/etc/machine-id` automatically.
This is still an issue on darwin https://github.com/NixOS/nixpkgs/issues/294640
