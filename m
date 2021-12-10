From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDM failing to start on boot: white screen, "Please contact a system administrator"
Date: Fri, 10 Dec 2021 14:54:00 +0000
Message-ID: <149539.c991038279@nixpkgs.nixlore.dev>
In-Reply-To: <149539@nixpkgs.nixlore.dev>
References: <149539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149539#issuecomment-991038279
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nix flake update --override-input nixpkgs 'https://github.com/NixOS/nixpkgs/archive/bcb4b714bdddec94d88ff974f242cdb3f3308dac.tar.gz'

Or `nix flake update --override-input nixpkgs nixpkgs/bcb4b714bdddec94d88ff974f242cdb3f3308dac` :)

but thanks :+1:
