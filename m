From: "adamgoose" <adamgoose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubectx: build fails on aarch64-darwin
Date: Thu, 21 Jul 2022 06:09:46 +0000
Message-ID: <182108.c1191079679@nixpkgs.nixlore.dev>
In-Reply-To: <182108@nixpkgs.nixlore.dev>
References: <182108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182108#issuecomment-1191079679
X-GitHub-Login: adamgoose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get this to build with the following:
- rev: `master`
- sha256: `1cd5bs7gd75sy38y83dcajr36j0cmj56fi3dv5yi41cr39h2d16b`
- vendorSha256: `sha256-LYGv0hFZy4dV9qRXdxNur8CN3IS4bWp03+BCwO+YrYc=`
