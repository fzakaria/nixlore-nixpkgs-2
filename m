From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Advanced sound configuration doesn't work in Plasma
Date: Sun, 17 Jul 2022 15:15:16 +0000
Message-ID: <179515.c1186545643@nixpkgs.nixlore.dev>
In-Reply-To: <179515@nixpkgs.nixlore.dev>
References: <179515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179515#issuecomment-1186545643
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same error `qt.qpa.wayland: Wayland does not support QWindow::requestActivate()` when trying to configure `connections`, systemsettings5 segfaults. AFAIR, it worked fine in a previous nixos release.
