From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: 89.0.2 -> 90.0
Date: Mon, 12 Jul 2021 18:19:44 +0000
Message-ID: <130019.c878493260@nixpkgs.nixlore.dev>
In-Reply-To: <130019@nixpkgs.nixlore.dev>
References: <130019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130019#issuecomment-878493260
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Built `firefox-unwrapped` on aarch64-linux
  ```
  /nix/store/nwv6ggpyzrdhpdb7bz8rf2apbqpqnyrs-firefox-unwrapped-90.0
  ```
- Tested `firefox-wayland` on x86_64-linux (sway, pipewire)
  ```
  /nix/store/j1vganal6v3hppprza5jcny7qhynjr3q-firefox-90.0
  ```
  - [x] YouTube Video Playback
  - [x] Webcam
  - [x] Microphone
  - [x] Screen Sharing
