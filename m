From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] buildRustPackage: support custom targets
Date: Fri, 16 Oct 2020 05:11:12 +0000
Message-ID: <95542.c709785341@nixpkgs.nixlore.dev>
In-Reply-To: <95542@nixpkgs.nixlore.dev>
References: <95542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95542#issuecomment-709785341
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm busy for the next few days, but next week I'll have the time & motivation to write a blog post about how to follow https://os.phil-opp.com/ using Nix.

I'd be happy to write up a full qemu blog os test some time next week. Maybe we could do a simple "Rust compiles blog os kernel (or redox kernel, for now) with exit code zero" for now then a follow-up PR next week that'll include a test with qemu to demo usage of this feature (and link to the test in Nixpkgs's Rust docs)?
