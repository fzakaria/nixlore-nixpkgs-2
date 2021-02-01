From: "tmountain" <tmountain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uboot: add ubootNanoPCT4 for NanoPC-T4
Date: Mon, 01 Feb 2021 13:24:19 +0000
Message-ID: <111034.c770854009@nixpkgs.nixlore.dev>
In-Reply-To: <111034@nixpkgs.nixlore.dev>
References: <111034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111034#issuecomment-770854009
X-GitHub-Login: tmountain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just wanted to say thank you very much @tmountain for this. I was [doing some research](https://github.com/jakubgs/nixos-nanopc-t4) into running NixOS on my NanoPC T4 but as these kind of devices with uboot are not my area I was mostly just flailing around. Much appreciated, especially with the [wiki page instructions](https://nixos.wiki/wiki/NixOS_on_ARM/NanoPC-T4). Thanks!

I'm happy to hear that you have found some benefit in this work. If this pull request gets merged, the next step is to integrate the NanoPC-T4 with [this image builder](https://github.com/Mic92/nixos-aarch64-images). That should make the process of installing Nix painless for everyone.

I will continue refining the guide as we make progress. Thank you for the positive feedback.
