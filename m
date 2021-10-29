From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plasma: use upstream xsession/wayland files
Date: Fri, 29 Oct 2021 11:34:56 +0000
Message-ID: <100057.c954671308@nixpkgs.nixlore.dev>
In-Reply-To: <100057@nixpkgs.nixlore.dev>
References: <100057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100057#issuecomment-954671308
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@e3bc54b2 
> Is there a final fix for missing clock on Wayland? 

It's introduced again by plasma5 5.23.1 https://github.com/NixOS/nixpkgs/pull/139657#issuecomment-950325378
There's a separated issue for it. #143272
