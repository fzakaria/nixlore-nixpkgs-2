From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 6.0.0 -> 6.1.0
Date: Sat, 04 Sep 2021 14:54:14 +0000
Message-ID: <135877.c912987015@nixpkgs.nixlore.dev>
In-Reply-To: <135877@nixpkgs.nixlore.dev>
References: <135877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135877#issuecomment-912987015
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sort of, except (for me) it resulted in binaries suffixed `-unsigned`, which for me seemed to basically work in software mode but I have doubts they would work with `Hypervisor`. Unfortunately I can't test that on my darwin setup because already virtualized :(
