From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_gnomeExtensions.ddterm_43_=E2=86=92_45?=
Date: Fri, 20 Oct 2023 23:37:26 +0000
Message-ID: <259035.c1773523887@nixpkgs.nixlore.dev>
In-Reply-To: <259035@nixpkgs.nixlore.dev>
References: <259035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259035#issuecomment-1773523887
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for the inconvenience, I know that you  (@piegamesde ) are busy with gnome-shell 44 -> 45 - but is it possible for ddterm to be updated for gnome 44 while gnome 45 is still in progress? 

I followed the commit trail so I'm aware of why this is tricky - it's simply an unfortunate coincidence between gnome-shell breaking every single extension, ddterm trying out an experiment with a library that didn't work out, and nixos taking longer to package GS45 (for good reason - I've found nixos to be quite stable, even on the "unstable" channel).

If it's relatively simple to do, an update to this would be appreciated - but if it's not worth the time, it's not the end of the world if I need to wait for GS45.
