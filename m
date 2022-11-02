From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar-hyprland: init at 0.9.14
Date: Wed, 02 Nov 2022 18:56:06 +0000
Message-ID: <199175.c1301080895@nixpkgs.nixlore.dev>
In-Reply-To: <199175@nixpkgs.nixlore.dev>
References: <199175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199175#issuecomment-1301080895
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should edit the waybar package and create another derivation from it, instead of making another waybar package that is almost identical to the original one.
