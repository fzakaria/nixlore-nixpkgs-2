From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: systemd: systemd.user.tmpfiles.users add default
Date: Tue, 17 Jan 2023 17:21:15 +0000
Message-ID: <211252.c1385766928@nixpkgs.nixlore.dev>
In-Reply-To: <211252@nixpkgs.nixlore.dev>
References: <211252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211252#issuecomment-1385766928
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just failed to rebuild my system due to this missing default; putting the empty set default direct in my config fixes it so I assume this will fix it globally as well.
