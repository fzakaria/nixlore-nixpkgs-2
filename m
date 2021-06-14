From: "neumantm" <neumantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox on nixos-21-05: Tabs immediatly crash
Date: Mon, 14 Jun 2021 13:36:36 +0000
Message-ID: <126602.c860690739@nixpkgs.nixlore.dev>
In-Reply-To: <126602@nixpkgs.nixlore.dev>
References: <126602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126602#issuecomment-860690739
X-GitHub-Login: neumantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zeorin Thank you a lot!
Yes, I may have quite a few fonts.
And changing `gfx.e10s.font-list.shared` to `false` did the trick.
