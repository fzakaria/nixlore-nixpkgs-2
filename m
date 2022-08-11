From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iosevka-comfy no longer builds after upgrade to 0.3.1
Date: Thu, 11 Aug 2022 10:19:05 +0000
Message-ID: <185633.c1211797894@nixpkgs.nixlore.dev>
In-Reply-To: <185633@nixpkgs.nixlore.dev>
References: <185633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185633#issuecomment-1211797894
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW, this also affects any other Iosevka custom build made via `iosevka.override` (I ran into it in my own builds too) -- `iosevka-comfy` is just one such popular custom build. So I believe this would affect anyone else with their own builds, not only users of `iosevka-comfy`.

I can confirm this.  More info here https://github.com/NixOS/nixpkgs/pull/185824#issuecomment-1210287028
