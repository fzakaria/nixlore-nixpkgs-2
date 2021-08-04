From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jitsi meet sometimes breaks after switch
Date: Wed, 04 Aug 2021 08:43:07 +0000
Message-ID: <117212.c892479006@nixpkgs.nixlore.dev>
In-Reply-To: <117212@nixpkgs.nixlore.dev>
References: <117212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117212#issuecomment-892479006
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe adding some `RestartIfChanged`s somewhere would help?
