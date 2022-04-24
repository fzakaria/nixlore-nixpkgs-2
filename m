From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica: Could not initialize GLX
Date: Sun, 24 Apr 2022 08:16:54 +0000
Message-ID: <169630.c1107788440@nixpkgs.nixlore.dev>
In-Reply-To: <169630@nixpkgs.nixlore.dev>
References: <169630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169630#issuecomment-1107788440
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIUC, packages installed with nix-env aren't updated with the system. So when it's deps updated it breaks silently.
