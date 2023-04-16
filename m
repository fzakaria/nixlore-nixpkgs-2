From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kicad: 6.0.11 -> 7.0.0
Date: Sun, 16 Apr 2023 04:36:10 +0000
Message-ID: <215985.c1510052866@nixpkgs.nixlore.dev>
In-Reply-To: <215985@nixpkgs.nixlore.dev>
References: <215985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215985#issuecomment-1510052866
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i hadn't considered the desire to use the old release

i recommend using the nixos-22.11 channel if you want KiCad 6

apparently i didn't backport the 6.0.11 update to the nixos-22.11 channel
so that'll get you 6.0.9, but the 6.0.11 update could be backported to that channel
