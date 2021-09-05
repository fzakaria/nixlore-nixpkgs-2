From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce.xfce4-notifyd: enable starting the daemon via DBus
Date: Sun, 05 Sep 2021 20:48:30 +0000
Message-ID: <136705.c913225185@nixpkgs.nixlore.dev>
In-Reply-To: <136705@nixpkgs.nixlore.dev>
References: <136705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136705#issuecomment-913225185
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Works for me. Any particular reason `exo` disappeared from buildInputs?
> 
> It is not needed.

`exo-csource` is deprecated: https://gitlab.xfce.org/apps/xfce4-notifyd/-/commit/ba2b87ba1bd6817c0c4baad7e9ed2fb957c2871b
