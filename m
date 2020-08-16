From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us fails to start
Date: Sun, 16 Aug 2020 19:55:27 +0000
Message-ID: <94958.c674570285@nixpkgs.nixlore.dev>
In-Reply-To: <94958@nixpkgs.nixlore.dev>
References: <94958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94958#issuecomment-674570285
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I did a `nix-channel --update`, `home-manager switch`, and reboot and then tried launching `zoom-us`. Here are the contents of my `~/.zoom/logs`:

[crash_skainsworth@gmail.com-757 1369 2318-5.1.422789.0705_skainswo-X58A-UD3R__2020-0816-193656.dmp.gz](https://github.com/NixOS/nixpkgs/files/5081284/crash_skainsworth%40gmail.com-757.1369.2318-5.1.422789.0705_skainswo-X58A-UD3R__2020-0816-193656.dmp.gz)
[crash_skainsworth@gmail.com-757 1369 2318-5.1.422789.0705_skainswo-X58A-UD3R__2020-0816-194852.dmp.gz](https://github.com/NixOS/nixpkgs/files/5081285/crash_skainsworth%40gmail.com-757.1369.2318-5.1.422789.0705_skainswo-X58A-UD3R__2020-0816-194852.dmp.gz)
[crash_skainsworth@gmail.com-757 1369 2318-5.1.422789.0705_skainswo-X58A-UD3R__2020-0816-195151.dmp.gz](https://github.com/NixOS/nixpkgs/files/5081286/crash_skainsworth%40gmail.com-757.1369.2318-5.1.422789.0705_skainswo-X58A-UD3R__2020-0816-195151.dmp.gz)
[zoom_stdout_stderr.log](https://github.com/NixOS/nixpkgs/files/5081287/zoom_stdout_stderr.log)
