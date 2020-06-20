From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some Mesa drivers break with patchelf 0.11
Date: Sat, 20 Jun 2020 06:51:54 +0000
Message-ID: <91145.c646953547@nixpkgs.nixlore.dev>
In-Reply-To: <91145@nixpkgs.nixlore.dev>
References: <91145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91145#issuecomment-646953547
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've bisected it to NixOS/patchelf@c4deb5e9e1ce9c98a48e0d5bb37d87739b8cfee4.
