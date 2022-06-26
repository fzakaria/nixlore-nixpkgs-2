From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 5.10.{4,6} -> 5.11.1
Date: Sun, 26 Jun 2022 14:50:11 +0000
Message-ID: <178587.c1166555005@nixpkgs.nixlore.dev>
In-Reply-To: <178587@nixpkgs.nixlore.dev>
References: <178587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178587#issuecomment-1166555005
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> re: crash, it sounds like you may be missing pulseaudio support.

I don't set `pulseaudioSupport = false;` when I call the derivation if that's what you mean. Do you take any action to enable pulseaudio support?
