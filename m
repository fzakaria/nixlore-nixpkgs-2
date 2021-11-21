From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libasyncns: fix build for darwin
Date: Sun, 21 Nov 2021 00:48:37 +0000
Message-ID: <146822.c974733792@nixpkgs.nixlore.dev>
In-Reply-To: <146822@nixpkgs.nixlore.dev>
References: <146822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146822#issuecomment-974733792
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 146822` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  17 packages marked as broken and skipped:

- flex-ndax
- kappanhang
- mousai
- musikcube
- patray
- persepolis
- pulseaudio
- pulseaudioFull
- python38Packages.pulsectl
- python39Packages.pulsectl
- recapp
- run-scaled
- wayfire
- wayfireApplications-unwrapped.wayfirePlugins.wf-shell
- wayfireApplications-unwrapped.wcm
- wayfirePlugins.wf-shell
- wcm

  3 packages built:

- libasyncns
- python38Packages.libasyncns
- python39Packages.libasyncns
