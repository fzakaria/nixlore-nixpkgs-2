From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_41_=E2=86=92_42?=
Date: Mon, 28 Mar 2022 16:17:23 +0000
Message-ID: <160343.c1080849426@nixpkgs.nixlore.dev>
In-Reply-To: <160343@nixpkgs.nixlore.dev>
References: <160343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160343#issuecomment-1080849426
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![image](https://user-images.githubusercontent.com/303897/160441972-fbc1c4da-abc7-412e-b61c-b09f217800fe.png)

Can't reproduce second issue on staging-next and no difference on gnome specific packages ( `git diff origin/master..HEAD -- pkgs/desktops/gnome/` is empty)

Probably fixed by a development library that is on staging-next.
