From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mangohud no longer appears when loading games
Date: Sun, 14 May 2023 16:29:46 +0000
Message-ID: <230978.c1546939441@nixpkgs.nixlore.dev>
In-Reply-To: <230978@nixpkgs.nixlore.dev>
References: <230978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230978#issuecomment-1546939441
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Peculiarly, obs-vkcapture seem to do this for some time already:
```
VK_LAYER_OBS_vkcapture_32 (OBS Linux game capture) Vulkan version 1.3.249, layer version 1:
VK_LAYER_OBS_vkcapture_64 (OBS Linux game capture) Vulkan version 1.3.249, layer version 1:
```

@Scrumplex `VK_LAYER_MANGOAPP_overlay` from gamescope might need this fix too.
