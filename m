From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] blesh: init module
Date: Wed, 16 Nov 2022 01:05:54 +0000
Message-ID: <201345.c1316117581@nixpkgs.nixlore.dev>
In-Reply-To: <201345@nixpkgs.nixlore.dev>
References: <201345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201345#issuecomment-1316117581
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > How about adding config?
> 
> The config is full bash code, so it must be extraConfig.

However, iirc, there is no such thing as a global bleshrc. So should blesh config just go into bashrc? that doesn't seem clean to me either.
