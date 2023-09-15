From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop-1.11.33 crashes on startup with Wayland
Date: Fri, 15 Sep 2023 10:57:58 +0000
Message-ID: <238416.c1721079410@nixpkgs.nixlore.dev>
In-Reply-To: <238416@nixpkgs.nixlore.dev>
References: <238416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238416#issuecomment-1721079410
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Report: element package from nixpkgs master and `electron_26`, Nvidia GPU, and wayland (hyprland). Still does not work. I still have to launch with `NIXOS_OZONE_WL= element-desktop --use-gl=desktop` and even then the flickering and typing lag is extreme making it unusable.
