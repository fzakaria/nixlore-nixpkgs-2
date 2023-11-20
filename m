From: "hydragyrum32" <hydragyrum32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak apps can't launch the default browser
Date: Mon, 20 Nov 2023 13:47:32 +0000
Message-ID: <189851.c1819096176@nixpkgs.nixlore.dev>
In-Reply-To: <189851@nixpkgs.nixlore.dev>
References: <189851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189851#issuecomment-1819096176
X-GitHub-Login: hydragyrum32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cizra Thanks, doing that and a quick `systemctl restart xdg-desktop-portal.service` fixed it for me
