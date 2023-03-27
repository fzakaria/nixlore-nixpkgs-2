From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ffmpeg-avdevice: add missing AVFoundation library on macOS
Date: Mon, 27 Mar 2023 19:02:24 +0000
Message-ID: <220603.c1485711652@nixpkgs.nixlore.dev>
In-Reply-To: <220603@nixpkgs.nixlore.dev>
References: <220603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220603#issuecomment-1485711652
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After many mass rebuild it was https://github.com/NixOS/nixpkgs/commit/4fc9f2e86b3fd1d6604cc2f65c7c18466d7c37cf that add AVFoundation in builDeps and ffmpeg detect it to enable more feature. So it may explain it got un notified
