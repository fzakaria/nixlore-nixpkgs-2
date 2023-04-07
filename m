From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: using a newer mesa version for drivers crashes DEs under wayland
Date: Fri, 07 Apr 2023 18:43:49 +0000
Message-ID: <223729.c1500540748@nixpkgs.nixlore.dev>
In-Reply-To: <223729@nixpkgs.nixlore.dev>
References: <223729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223729#issuecomment-1500540748
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 I just tested it. I still get the same behavior.

- CPU: Ryzen 7950X
- iGPU: OpenGL renderer string: AMD Radeon Graphics (gfx1036, LLVM 15.0.7, DRM 3.49, 6.1.21)
- GPU: OpenGL renderer string: AMD Radeon RX 7900 XT (gfx1100, LLVM 15.0.7, DRM 3.49, 6.1.21)
