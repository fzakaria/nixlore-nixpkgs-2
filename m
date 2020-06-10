From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perlPackages.ExtUtilsPkgConfig is broken on master
Date: Wed, 10 Jun 2020 23:35:29 +0000
Message-ID: <90084.c642320807@nixpkgs.nixlore.dev>
In-Reply-To: <90084@nixpkgs.nixlore.dev>
References: <90084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90084#issuecomment-642320807
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhm, It looks like it's also a problem for i3 users.
I'm not a perl programmer so I don't think I can do much to fix the package.
For rxvt-unicode, you can temporarily remove bidi from your plugins, see the [manual](https://nixos.org/nixpkgs/manual/#sec-urxvt-conf).
