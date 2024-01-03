From: "DarkOnion0" <DarkOnion0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Drawio >=21.5.0 crashing on wayland
Date: Wed, 03 Jan 2024 21:34:57 +0000
Message-ID: <243934.c1876001997@nixpkgs.nixlore.dev>
In-Reply-To: <243934@nixpkgs.nixlore.dev>
References: <243934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243934#issuecomment-1876001997
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, it's been quite a while now, but could you please recheck that the problem you were facing is still happening with the latest version (not merged yet, see #278499). On my side, I tried (and successfully) launched the app with `NIXOS_OZONE_WL=1` (since I'm using XWayland)!
