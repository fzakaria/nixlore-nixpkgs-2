From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgdata: 0.18.0 -> 0.18.1
Date: Fri, 12 Mar 2021 00:56:02 +0000
Message-ID: <116008.c797157404@nixpkgs.nixlore.dev>
In-Reply-To: <116008@nixpkgs.nixlore.dev>
References: <116008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116008#issuecomment-797157404
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116008` at 11a4a1bc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- gnome3.gnome-books
- gnome3.gnome-documents
- xmonad_log_applet

  1 package failed to build (new failures):

- gnome3.gnome-boxes <https://gist.github.com/afcbf9b984f2dc6f559689a2fa1c6551>

  2 packages skipped due to time constraints:

- empathy (gnome3.empathy)
- gnome3.gnome-flashback

  45 packages built successfully:

- adapta-gtk-theme <https://gist.github.com/6e899af2f75a77b0025c5e8971941ad8>
- almanah <https://gist.github.com/a8daf8be770c2f593a8514e41df1f6d6>
- bubblemail <https://gist.github.com/4eb8642a798436c5e8a84abd2a0a6dfa>
- calls <https://gist.github.com/3525fa23e47764f61e7d890ee16c6e86>
- chrome-gnome-shell <https://gist.github.com/821ef83595ae941acefa274fef129cf5>
- evolution <https://gist.github.com/7d1f37e83d36e62e91d62d563ec3d812>
- evolution-data-server <https://gist.github.com/4fa4f3bf085c742c73d259f8ace830d9> (gnome3.evolution-data-server ,gnome3.evolution_data_server)
- evolution-ews <https://gist.github.com/cfa6d0214424a88b1da943e224d700a7>
- folks <https://gist.github.com/915951ceaab02365d79349bf20894d46> (gnome3.folks)
- gnome-photos <https://gist.github.com/24281546bb0cc0e675329d07b5b7ab80> (gnome3.gnome-photos)
- gnome3.bijiben <https://gist.github.com/55c9bee9616bb8bd76d34483c6a9504f> (gnome3.gnome-notes)
- gnome3.cheese <https://gist.github.com/4eb440f1bdbe42d2f86260d703bc4c9c>
- gnome3.file-roller <https://gist.github.com/1487e4c9441adaa790e5ddcae6d3cd32>
- gnome3.geary <https://gist.github.com/5efaa1796edba73ba4555dca96ed7d51>
- gnome3.gnome-applets <https://gist.github.com/cfe857aaa276cbb273c492ec2aefc543>
- gnome3.gnome-calendar <https://gist.github.com/450f92aa7bb3b993cd2f37a54a441d8b>
- gnome3.gnome-contacts <https://gist.github.com/1ef3fe2a9215e7c092723eda109b7c63>
- gnome3.gnome-control-center <https://gist.github.com/4e882c16cc8fde1d1c963e2442fb06fe> (gnome3.gnome_control_center)
- gnome3.gnome-maps <https://gist.github.com/1ceacc802250185e9d1a1308c34e9a38>
- gnome3.gnome-music <https://gist.github.com/7e9e87d7a4fa7ebdb539a518d9e1fa67>
- gnome3.gnome-online-miners <https://gist.github.com/9733e86bc50ca946ab3d8b4f4045b253>
- gnome3.gnome-panel <https://gist.github.com/3f08d0ab707584422209ff32686d930f>
- gnome3.gnome-session <https://gist.github.com/1a414aec82f71614b0e6266c307d4559> (gnome3.gnome_session)
- gnome3.gnome-shell <https://gist.github.com/69a33d47712c1505f5b26edf334873c6> (gnome3.gnome_shell)
- gnome3.gnome-terminal <https://gist.github.com/4311a750f95b5343227d743fdd0eba7b> (gnome3.gnome_terminal)
- gnome3.gnome-todo <https://gist.github.com/ea80c0df11b0b076d2f1fd5147013ab1>
- gnome3.gnome-tweaks <https://gist.github.com/fd7d5db869b4a3582190f23826ffff52> (gnome3.gnome-tweak-tool)
- gnome3.gnome-user-share <https://gist.github.com/8c1aa32da90ad8a7087079c4eaef9628>
- grilo-plugins <https://gist.github.com/0c947041b8bd4ea692d9dc6211a94e27> (gnome3.grilo-plugins)
- gnome3.gvfs <https://gist.github.com/899972089055aab7d2a7eb3f82b1dc8a>
- libgdata <https://gist.github.com/a01046a82256cfe3c9c188cc7eb31009> (gnome3.libgdata)
- gnome3.nautilus <https://gist.github.com/34a13df9be96ff8a2c10cd2d1f560977>
- gnome3.nautilus-python <https://gist.github.com/5ed9f973379cf6bfca59363e8fc6a1d6>
- gnome3.pomodoro <https://gist.github.com/14fd3d7b403bba92f832f213744e6577>
- shotwell <https://gist.github.com/a812554098c47f2c4d5867b4f740f463> (gnome3.shotwell)
- gnome3.totem <https://gist.github.com/0d7f8f8de7e7c672701e454f63eaa96d>
- tracker-miners <https://gist.github.com/e3808c3ff8c93594688c691d3696c064> (gnome3.tracker-miners)
- gnomeExtensions.easyScreenCast <https://gist.github.com/51853c9d5667e31bd4334db1a9dbde17>
- gnomeExtensions.gsconnect <https://gist.github.com/a1eb01d85293d836255825048ff8cc37>
- pantheon.elementary-calendar <https://gist.github.com/f822b11850b5e59c4ded619fa1e890aa>
- pantheon.elementary-greeter <https://gist.github.com/4882b4c9db0b6088dcebedc2cd274fac>
- pantheon.elementary-session-settings <https://gist.github.com/82abbb88ba7dcda900f6eace7305a645>
- pantheon.extra-elementary-contracts <https://gist.github.com/b8fbca738215248eb071468f4140ad5e>
- pantheon.wingpanel-indicator-datetime <https://gist.github.com/77c5411b6c1a55dd89b5eedd6248cb5b>
- pantheon.wingpanel-with-indicators <https://gist.github.com/bf74af7576a9681d5c4e36d7cb137b0e>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/libgdata/default.nix:34:5:
```
   |
34 |     ./installed-tests-path.patch
   |     ^
```
