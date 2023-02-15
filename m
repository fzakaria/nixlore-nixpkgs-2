From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scilab-bin: refactor
Date: Wed, 15 Feb 2023 14:13:50 +0000
Message-ID: <211867.c1431436133@nixpkgs.nixlore.dev>
In-Reply-To: <211867@nixpkgs.nixlore.dev>
References: <211867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211867#issuecomment-1431436133
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Indeed, you need to set `isNixOS` to true for it to run on NixOS.
> 
> I wasn't understand. This error is available in scilab-bin in NixOS repo too.

I mean, you won't get these errors under NixOS on top of my PR now, or if you set `isNixOS` to true before my force push.
