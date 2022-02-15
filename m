From: "buehlefs" <buehlefs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vivaldi browser segfaults when experimental wayland support is enabled
Date: Tue, 15 Feb 2022 22:01:37 +0000
Message-ID: <144860.c1040839893@nixpkgs.nixlore.dev>
In-Reply-To: <144860@nixpkgs.nixlore.dev>
References: <144860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144860#issuecomment-1040839893
X-GitHub-Login: buehlefs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could reopen this issue and use #126652 only for screen sharing under wayland. If I remember right adding `libglvnd` worked without any crashes at the time, but that may have changed by now.
