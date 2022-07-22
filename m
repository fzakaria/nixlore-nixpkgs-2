From: "aiotter" <aiotter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blesh: init at 2022-07-24
Date: Fri, 22 Jul 2022 11:56:59 +0000
Message-ID: <181963.c1192497109@nixpkgs.nixlore.dev>
In-Reply-To: <181963@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963#issuecomment-1192497109
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know what I should do to fix the EditorConfig error...
It is right that I mixed up tabs and spaces, but it is intended. Here-document requires tabs.

Can I just ignore the failing test?

https://github.com/NixOS/nixpkgs/blob/8fd2f23bb5fdc9e6f5d2c7326abc4cd33f5f8276/pkgs/shells/bash/ble.sh/default.nix#L39-L53
