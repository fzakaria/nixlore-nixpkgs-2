From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to change settings in kooha
Date: Tue, 02 May 2023 06:11:53 +0000
Message-ID: <229406.c1530937657@nixpkgs.nixlore.dev>
In-Reply-To: <229406@nixpkgs.nixlore.dev>
References: <229406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229406#issuecomment-1530937657
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`programs.dconf.enable = true;`

Try this, it was needed for most gtk apps outside Gnome.
