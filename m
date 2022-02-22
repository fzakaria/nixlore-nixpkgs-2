From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium seems blurry since 81 -> 83 update
Date: Tue, 22 Feb 2022 18:36:05 +0000
Message-ID: <89512.c1048095734@nixpkgs.nixlore.dev>
In-Reply-To: <89512@nixpkgs.nixlore.dev>
References: <89512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89512#issuecomment-1048095734
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you run wayland and set NIXOS_OZONE=1, the latest builds are nice and sharp. Eventually, Ozone will be the default Chromium renderer. So I propose this issue be closed.
