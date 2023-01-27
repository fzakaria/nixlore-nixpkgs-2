From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pantheon.switchboard-plug-about: 6.1.0 -> 6.2.0
Date: Fri, 27 Jan 2023 04:40:10 +0000
Message-ID: <212896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212896
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

https://github.com/NixOS/nixpkgs/issues/170361

- [x] [`Handle Ryzen CPU and AMD GPU vendor string and break on first regex match (#250)`](https://github.com/elementary/switchboard-plug-about/commit/bd38ffcd2f4a6eb1f3c931b6665fe11330c7105c)
- [x] [`Better memory and storage info (#251)`](https://github.com/elementary/switchboard-plug-about/commit/fc4cdcf205d8c49601bcd5dea16007fd07bffa5a)
  - Files: `meson.build`
  - Keywords: `dependency`
- [x] [`Reboot to Firmware Setup (#253)`](https://github.com/elementary/switchboard-plug-about/commit/45f9360a51c328877c0654d715fc94e94a349ee5)
- [x] [`FirmwareView: Add missing ellipsis`](https://github.com/elementary/switchboard-plug-about/commit/d7f1640c5d3c8cb80fc1e8f0754452dd70f3a236)
- [x] [`actions/checkout@v3 (#256)`](https://github.com/elementary/switchboard-plug-about/commit/0c23f6eefa01199f6087a55f6f3594e78b9e796d)
- [x] [`Update io.elementary.switchboard.about.appdata.xml.in`](https://github.com/elementary/switchboard-plug-about/commit/524104676019393d28e35d47d075c379228547d2)
- [x] [`Add meson option for overlaying logo on wallpaper (#236)`](https://github.com/elementary/switchboard-plug-about/commit/bf5152a7edb58f087160c7e808baa950807bc4e1)
  - Files: `meson.build` `meson_options.txt`
- [x] [`HardwareView: Fix deprecation warnings`](https://github.com/elementary/switchboard-plug-about/commit/79f0700b131b65377d05a4bbf6103c6f9486b314)
- [x] [`Use /usr/lib/upstream-os-release instead of /etc/upstream-release/lsb-release (#259)`](https://github.com/elementary/switchboard-plug-about/commit/e0b8763777a6ea2e026343d482c13381c7fb346d)
  - Keywords: `usr`
- [x] [`Custom layperson-friendly format size (#252)`](https://github.com/elementary/switchboard-plug-about/commit/aa359cd964bff23d5625069f1acbeafacf32e785)
- [x] [`Release 6.2.0 (#257)`](https://github.com/elementary/switchboard-plug-about/commit/b8608874d764551207bc11e266b2b27a47a802e6)
  - Tags: `6.2.0`
  - Files: `meson.build`

----

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/212896
base-commit: c2c67fd2e69239618d9d8fee0795d8c3de860c48
