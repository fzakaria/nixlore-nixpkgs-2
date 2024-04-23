From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd device-timeout settings are not congruent
Date: Tue, 23 Apr 2024 19:27:52 +0000
Message-ID: <110916.c2073251267@nixpkgs.nixlore.dev>
In-Reply-To: <110916@nixpkgs.nixlore.dev>
References: <110916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110916#issuecomment-2073251267
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've set ``options = [ "x-systemd.device-timeout=5s" ]`` on my root disk and swap and then switched and didn't run into this. I assume this is no longer relevant, so I am going to close.
