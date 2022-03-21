From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] pulseaudio: 14.2 -> 15.0, switch to meson, enable tests
Date: Mon, 21 Mar 2022 12:54:56 +0000
Message-ID: <160097.c1073860101@nixpkgs.nixlore.dev>
In-Reply-To: <160097@nixpkgs.nixlore.dev>
References: <160097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160097#issuecomment-1073860101
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can drop `pulseaudio-hsphfpd`. Last I remember is that pulseaudio wasn't allowed to use the code and it became unmaintained. Now I just use pipewire.
