From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Audacity` playback cursor doesn't get updated when running under Wayland
Date: Wed, 21 Jun 2023 08:25:34 +0000
Message-ID: <238910.c1600408969@nixpkgs.nixlore.dev>
In-Reply-To: <238910@nixpkgs.nixlore.dev>
References: <238910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238910#issuecomment-1600408969
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suggest adding an alias to `environment.shellAliases` to avoid triggering extra rebuild.
