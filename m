From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Buildstream (1 and 2)
Date: Mon, 21 Oct 2024 16:34:16 +0000
Message-ID: <248000.c2427170056@nixpkgs.nixlore.dev>
In-Reply-To: <248000@nixpkgs.nixlore.dev>
References: <248000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248000#issuecomment-2427170056
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of my work at Codethink, I have created a initial Buildstream and Buildbox package. I will be upstreaming these to the relevant projects, as well as Nixpkgs. However, for Buildstream, I have only packaged v2. I am not sure if it is worth packaging v1.

These derivations work as expected on `freedesktop-sdk` - with tweaks in the package call.
