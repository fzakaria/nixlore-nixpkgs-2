From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-online-accounts: 3.38.0 -> 3.38.1
Date: Thu, 18 Mar 2021 07:31:43 +0000
Message-ID: <116706.c801699138@nixpkgs.nixlore.dev>
In-Reply-To: <116706@nixpkgs.nixlore.dev>
References: <116706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116706#issuecomment-801699138
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116706` at 459ba584 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- gnome3.gnome-books
- gnome3.gnome-documents
- xmonad_log_applet

  3 packages skipped due to time constraints:

- adapta-gtk-theme
- empathy (gnome3.empathy)
- gnome3.geary

  57 packages built successfully:

- almanah <https://gist.github.com/a721b40b228e53d9b54af5ce18e45618>
- bubblemail <https://gist.github.com/985edcd4f0cfb3813f747c2ba16ecce5>
- calls <https://gist.github.com/09b34380a339ef8a0a3a43dfe6397f8a>
- chrome-gnome-shell <https://gist.github.com/7e44614fd22bd9842dc62b079686ba3f>
- cinnamon.cinnamon-common <https://gist.github.com/ef8bc8c6735fe2c693e23e72cb4741e3>
- cinnamon.cinnamon-control-center <https://gist.github.com/a43f7d209eec042efca9db28ed8bf861>
- cinnamon.cinnamon-screensaver <https://gist.github.com/d79d8a0c2566c21da5939e970f079f92>
- evolution <https://gist.github.com/efae807b93d3719041036e610645348c>
- evolution-data-server <https://gist.github.com/687b61c55fbbd90de8841e9368045585> (gnome3.evolution-data-server ,gnome3.evolution_data_server)
- evolution-ews <https://gist.github.com/d178615ef4dc165c0903b05ce1ff1baa>
- feedreader <https://gist.github.com/c80cebc08db920255eee0d9d22beeffc>
- folks <https://gist.github.com/b81f9787b43367207202f55c650c7727> (gnome3.folks)
- gfbgraph <https://gist.github.com/5895f56f31fae327c1f155a9e0ac8e1f> (gnome3.gfbgraph)
- gnome-online-accounts <https://gist.github.com/5f402cb78a33aefd02546abb675918e0> (gnome3.gnome-online-accounts ,gnome3.gnome_online_accounts)
- gnome-photos <https://gist.github.com/cb733a7746292878f156694596b0099a> (gnome3.gnome-photos)
- gnome-recipes <https://gist.github.com/a5945bae301a707c091335e1bd3ea499>
- gnome3.bijiben <https://gist.github.com/0bb447bd7299d39de8d03df34ebdedf2> (gnome3.gnome-notes)
- gnome3.cheese <https://gist.github.com/a7243f9ccea3b15ca87ea7da4cb91354>
- gnome3.file-roller <https://gist.github.com/2fd2a1f8215fc6c68978bdbb7e43a0fc>
- gnome3.gnome-applets <https://gist.github.com/92e30dae022f9b738e8ae38ae8439678>
- gnome3.gnome-boxes <https://gist.github.com/8e96f0655ae0c4d2e2bf350327f20a26>
- gnome3.gnome-calendar <https://gist.github.com/99fbbf9196d96a833143a72f25ff6d6a>
- gnome3.gnome-contacts <https://gist.github.com/e3f940a790409b633e6d4b5e1868a875>
- gnome3.gnome-control-center <https://gist.github.com/1e362fc1c8b884b421e5bad6a65a41e7> (gnome3.gnome_control_center)
- gnome3.gnome-flashback <https://gist.github.com/ed5954d5507f13de0ff90b5de5aa5b84>
- gnome3.gnome-initial-setup <https://gist.github.com/241c0c7563c3f6760ec9dfed47ab1fc4>
- gnome3.gnome-maps <https://gist.github.com/b229221a6a61b3e226216a1ab0aaddf5>
- gnome3.gnome-music <https://gist.github.com/ef62cc3128bcc172caee6d49b4683816>
- gnome3.gnome-online-miners <https://gist.github.com/b989e68b1ac75a883651f9c38308d394>
- gnome3.gnome-panel <https://gist.github.com/5795428b25664e3fbe22b324f50cbd34>
- gnome3.gnome-session <https://gist.github.com/f80431404d73bb653a3bddcda792ccb4> (gnome3.gnome_session)
- gnome3.gnome-shell <https://gist.github.com/bee42fd52b695e25caec6a6b7588b31b> (gnome3.gnome_shell)
- gnome3.gnome-software <https://gist.github.com/36f1c913433075bbc1a90c7a252f5a70>
- gnome3.gnome-terminal <https://gist.github.com/3ac54433980002e28476244ed23ebb02> (gnome3.gnome_terminal)
- gnome3.gnome-todo <https://gist.github.com/8cde4335cb59cee7d51fd378f5bb1adb>
- gnome3.gnome-tweaks <https://gist.github.com/76bc6524230ae4758fbfacb0b2b8bc19> (gnome3.gnome-tweak-tool)
- gnome3.gnome-user-share <https://gist.github.com/a67d6be842d66c0e1cf811644e867271>
- grilo-plugins <https://gist.github.com/28f851dc12bcd67fc06a082ce2f7f21d> (gnome3.grilo-plugins)
- gnome3.gvfs <https://gist.github.com/de684e61a525787e2abc4877382fd6eb>
- libgdata <https://gist.github.com/08760f7dabb3148e2eb17b82f2a66442> (gnome3.libgdata)
- libzapojit <https://gist.github.com/28c56e0671976a04ad5ff1bcebd41a11> (gnome3.libzapojit)
- gnome3.nautilus <https://gist.github.com/1a84913ecc9b565c7641661e8a87b52e>
- gnome3.nautilus-python <https://gist.github.com/414fe4b202c1781fdfe53e7c884ef911>
- gnome3.pomodoro <https://gist.github.com/ceecbe6325ef1a2518e05b618cf28da6>
- shotwell <https://gist.github.com/4e85d4ff3fe502b515df91e2c0201138> (gnome3.shotwell)
- gnome3.totem <https://gist.github.com/cf47ffc92e25a1662c6609462427aff4>
- tracker-miners <https://gist.github.com/501951f0b16f89f0e07cf0c078793fb2> (gnome3.tracker-miners)
- gnomeExtensions.easyScreenCast <https://gist.github.com/16b66024ba6ab2dc156d0a95a789a7cf>
- gnomeExtensions.gsconnect <https://gist.github.com/751b3116bb9f910f1633bbf1c7f15637>
- kgx <https://gist.github.com/cde330de7f8bd14afebb4516b0abbe4c>
- mailnagWithPlugins <https://gist.github.com/ba2a67f5dd8bfa293581251a7572cf81>
- pantheon.elementary-calendar <https://gist.github.com/18829a968d501782e8a96c7c4b8e5d0e>
- pantheon.elementary-greeter <https://gist.github.com/110b454ff03446667bf92bb874943254>
- pantheon.elementary-session-settings <https://gist.github.com/dffc60f2194958f443295058f96e8462>
- pantheon.extra-elementary-contracts <https://gist.github.com/78796da783bc33160ba4ebcf1e56ccc0>
- pantheon.wingpanel-indicator-datetime <https://gist.github.com/9e64ff4041d0730a02fdab3cd7490bd7>
- pantheon.wingpanel-with-indicators <https://gist.github.com/8993e2a621da16fdf452fed6682aa2ee>
