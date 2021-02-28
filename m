From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-tour: build fails to find generated resources
Date: Sun, 28 Feb 2021 14:02:40 +0000
Message-ID: <114659.c787457351@nixpkgs.nixlore.dev>
In-Reply-To: <114659@nixpkgs.nixlore.dev>
References: <114659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114659#issuecomment-787457351
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gonna try to just switch it to `cargoSetupHook`. We should probably update gnome docs for Rust+Gnome packages
