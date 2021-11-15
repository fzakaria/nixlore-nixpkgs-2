From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl88xxau-aircrack: fix build for linux 5.15
Date: Mon, 15 Nov 2021 22:43:56 +0000
Message-ID: <145697.c969392153@nixpkgs.nixlore.dev>
In-Reply-To: <145697@nixpkgs.nixlore.dev>
References: <145697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145697#issuecomment-969392153
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Although we have fairly good integration testing via Nixos tests , we need a test farm of real machines, connected to real hardware, to do bare metal nixos testing in realtime!... :-). I hear of projects in the embedded space, that do exactly that.

Random comment/response: I did this a few years ago with some ARM boards and software-defined radios, using Hydra for orchestration. It was glorious!
