From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thunar segfault after a background process finishes
Date: Tue, 26 Apr 2022 13:32:28 +0000
Message-ID: <170167.c1109802977@nixpkgs.nixlore.dev>
In-Reply-To: <170167@nixpkgs.nixlore.dev>
References: <170167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170167#issuecomment-1109802977
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I was not able to replicate this. I'm using nixos-unstable with i3 and I run thunar in daemon mode (although I also tried killing the daemon and spawning a new thunar process to try and replicate this).
