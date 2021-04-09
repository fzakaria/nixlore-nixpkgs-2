From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant: 2021.4.0 -> 2021.4.1
Date: Fri, 09 Apr 2021 11:04:17 +0000
Message-ID: <118865.c816604560@nixpkgs.nixlore.dev>
In-Reply-To: <118865@nixpkgs.nixlore.dev>
References: <118865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118865#issuecomment-816604560
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a reference (Raspberry Pi 4, 4 GB):

Result of `nixpkgs-review pr 118865` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- home-assistant

  2 packages built:

- speedtest-cli (python38Packages.speedtest-cli)
- python39Packages.speedtest-cli
