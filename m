From: "Xyz00777" <Xyz00777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa broke rendering in Chromium/Chrome/Electron
Date: Sun, 26 Nov 2023 21:10:03 +0000
Message-ID: <244742.c1826897406@nixpkgs.nixlore.dev>
In-Reply-To: <244742@nixpkgs.nixlore.dev>
References: <244742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244742#issuecomment-1826897406
X-GitHub-Login: Xyz00777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have also a problem with my system, propably connected to these, while i used 23.11 pre build channel all applications worked. after switching to 24.05 pre build channel multiple applications are not rendering normal anymore. As example Obsidian, but it didnt worked with `obsidian --disable-gpu` instead it worked on my system with `rm -rf ~/.config/obsidian/GPUCache/` and than starting it, fixed my problam with obsidian but not with example bitwarden, because it dont have the simmilar folder like obsidian, is it connected?
