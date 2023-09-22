From: "Vogtinator" <Vogtinator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sddm: enable Wayland support
Date: Fri, 22 Sep 2023 20:36:09 +0000
Message-ID: <242009.c1732005773@nixpkgs.nixlore.dev>
In-Reply-To: <242009@nixpkgs.nixlore.dev>
References: <242009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242009#issuecomment-1732005773
X-GitHub-Login: Vogtinator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't distros migrate from /etc/profile to /etc/environment?

It's not just distros but also user configuration. `/etc/environment` isn't as flexible.
