From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parsec: init at ???
Date: Mon, 04 Apr 2022 01:16:11 +0000
Message-ID: <165954.c1087009990@nixpkgs.nixlore.dev>
In-Reply-To: <165954@nixpkgs.nixlore.dev>
References: <165954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165954#issuecomment-1087009990
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unable to make it work reliably under Pipewire. 

If I open it firstly it works but if I open, for example, a video on any of the browsers it freezes.

If I open the browser first then parsec opens but without any audio.

I think that it's a thing about alsa compatibility but even disabling alsa on the pipewire module it keeps happening.
