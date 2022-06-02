From: "lunacd" <lunacd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iBus does not work in Firefox on 22.05
Date: Thu, 02 Jun 2022 18:44:05 +0000
Message-ID: <175802.c1145195585@nixpkgs.nixlore.dev>
In-Reply-To: <175802@nixpkgs.nixlore.dev>
References: <175802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175802#issuecomment-1145195585
X-GitHub-Login: lunacd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works! Didn't know there's a `firefox-wayland` package. Is there a way for the `firefox` package to emit a warning if `XDG_SESSION_TYPE` says wayland?
