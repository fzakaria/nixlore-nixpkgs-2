From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Package.mautrix: 0.5.8 -> 0.8.1
Date: Tue, 10 Nov 2020 16:49:39 +0000
Message-ID: <103319.c724827401@nixpkgs.nixlore.dev>
In-Reply-To: <103319@nixpkgs.nixlore.dev>
References: <103319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103319#issuecomment-724827401
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why would you need this? The only package which actually uses this (`mautrix-telegram`) still requires `<0.6` of this library on its latest stable release (`0.8.2`).
