From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome.mutter42:_42.7_=E2=86=92_42.9?=
Date: Wed, 22 Mar 2023 01:01:43 +0000
Message-ID: <222374.c1478779605@nixpkgs.nixlore.dev>
In-Reply-To: <222374@nixpkgs.nixlore.dev>
References: <222374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222374#issuecomment-1478779605
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want a backport for https://gitlab.gnome.org/GNOME/mutter/-/issues/2566 as well, I managed to reproduce the log spam when testing GNOME 44 PR (the log is available in the upstream issue) :sweat:

![](https://user-images.githubusercontent.com/20080233/226779550-5c4dc116-6781-42e2-8fdd-f58181bd79a0.png)


(For cinnamon there is a new muffin release to address that - #222449)
