From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformio-udev-rules: init at 4.3.4
Date: Sun, 28 Jun 2020 13:33:42 +0000
Message-ID: <91679.c650759372@nixpkgs.nixlore.dev>
In-Reply-To: <91679@nixpkgs.nixlore.dev>
References: <91679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91679#issuecomment-650759372
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @f4814 and thanks for your contribution!
Actually i'd think that patching the platformio package would be favorable. Some documentation somewhere(tm) would be nice to show that adding the package to the `services.udev.packages` helps setting up the rules.
