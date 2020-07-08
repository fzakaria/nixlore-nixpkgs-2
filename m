From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-language-server: init at 0.1.0.0
Date: Wed, 08 Jul 2020 19:16:45 +0000
Message-ID: <91279.c655705528@nixpkgs.nixlore.dev>
In-Reply-To: <91279@nixpkgs.nixlore.dev>
References: <91279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91279#issuecomment-655705528
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@414owen at the time ghc 8.8 came out no one had ever heard of the haskell-language-server project. So I am not sure if it is very reasonable to expect this to work. That being said. Maybe you wanna try with "pkgs.haskell.lib.doJailbreak"?
