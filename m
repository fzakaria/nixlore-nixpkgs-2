From: "friday" <friday@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ulauncher does not show installed apps
Date: Sun, 13 Jul 2025 11:27:41 +0000
Message-ID: <214668.c3066987793@nixpkgs.nixlore.dev>
In-Reply-To: <214668@nixpkgs.nixlore.dev>
References: <214668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214668#issuecomment-3066987793
X-GitHub-Login: friday
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can override PATH or any other environment variable in systemd per unit:

https://github.com/Ulauncher/Ulauncher/discussions/1351
