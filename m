From: "cidkidnix" <cidkidnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KWinFT: a kwin fork focused on performance, maintance, wayland/wlroots
Date: Thu, 10 Feb 2022 16:50:31 +0000
Message-ID: <158827.c1035155503@nixpkgs.nixlore.dev>
In-Reply-To: <158827@nixpkgs.nixlore.dev>
References: <158827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158827#issuecomment-1035155503
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a local variation that does work but requires a patch from another PR that I can't seem to remember but I do have the related patch file needed for it still at https://gist.github.com/cidkidnix/b5fd486657e094f29a320579e72843c7. more work will have to be done because it drops-in to where kwin would be and doesn't support building the plasma desktop with kwinft replacing kwin.
