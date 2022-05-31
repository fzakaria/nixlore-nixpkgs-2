From: "dysinger" <dysinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonvpn-gui error: No modules named 'dbus'
Date: Tue, 31 May 2022 10:53:46 +0000
Message-ID: <175512.c1141979118@nixpkgs.nixlore.dev>
In-Reply-To: <175512@nixpkgs.nixlore.dev>
References: <175512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175512#issuecomment-1141979118
X-GitHub-Login: dysinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also hit this. dbus needs to be included in protonvpn's dependencies.
