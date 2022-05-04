From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2: 1.7.2105 -> 1.7.2731, support Vulkan
Date: Wed, 04 May 2022 11:30:19 +0000
Message-ID: <164741.c1117202764@nixpkgs.nixlore.dev>
In-Reply-To: <164741@nixpkgs.nixlore.dev>
References: <164741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164741#issuecomment-1117202764
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `GDK_BACKEND=x11` forces XWayland, making it work on a Wayland environment.
