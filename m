From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add option to load wireless regulatory database as firmware
Date: Tue, 27 Jul 2021 16:52:20 +0000
Message-ID: <121530.c887672296@nixpkgs.nixlore.dev>
In-Reply-To: <121530@nixpkgs.nixlore.dev>
References: <121530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121530#issuecomment-887672296
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would have been better to do it with mkDefault (in case of wpa or NetworkManager). But I'm to late now. Only saw it now
