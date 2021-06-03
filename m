From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests/test-driver: add shell_interact
Date: Thu, 03 Jun 2021 02:36:03 +0000
Message-ID: <125372.c853515721@nixpkgs.nixlore.dev>
In-Reply-To: <125372@nixpkgs.nixlore.dev>
References: <125372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125372#issuecomment-853515721
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recording outcomes:

We had a little bouncing of ideas in the chat, @nlewo pointed to prior art that they had done which was improved by @tfc [here](https://github.com/tfc/nixpkgs/tree/tmux-test-driver/nixos/lib/test-driver).

As a consequence of this brainstorming, I started cleanup work in #125418, which we hope should us enable to implement a very nice implementation of host access in a relatively short timespan. 

@nlewo shared an asciinema showcase of what we are aiming for, here: https://asciinema.org/a/8a1wfDnzWHWfff2AHqSmGeRV0 (ssh-free implementation)

Amazing!
