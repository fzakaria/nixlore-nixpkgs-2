From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl: warning: Setting locale failed after migration to nixos-22.11 channel
Date: Wed, 28 Dec 2022 10:26:47 +0000
Message-ID: <208080.c1366545088@nixpkgs.nixlore.dev>
In-Reply-To: <208080@nixpkgs.nixlore.dev>
References: <208080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208080#issuecomment-1366545088
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure `LC_TIME = "nb_NO.UTF-8"` is because of `console.keyMap` or `services.xserver.layout`.
