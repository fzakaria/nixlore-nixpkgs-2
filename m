From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.graphene: 3.0.0b7 -> 3.0.0b8
Date: Mon, 04 Oct 2021 23:30:29 +0000
Message-ID: <140533.c933933266@nixpkgs.nixlore.dev>
In-Reply-To: <140533@nixpkgs.nixlore.dev>
References: <140533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140533#issuecomment-933933266
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 140533` at e11b3afd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  22 packages failed to build:

- dyndnsc <https://gist.github.com/7ac544994faa1059031ef13e2c498e78>
- home-assistant <https://gist.github.com/b9ec4db47ea2a9d863392f54240bbc53>
- python38Packages.dependency-injector <https://gist.github.com/b8f664c2990d2657c4f5b3fce89d62fb>
- python38Packages.envoy-reader <https://gist.github.com/bb41cbc0197e5ceec17884eab1ca9630>
- python38Packages.fastapi <https://gist.github.com/a77e68a00f088a8dd653151ec81dd035>
- python38Packages.ha-philipsjs <https://gist.github.com/97f928a18fa4f7fd1decd44084ac22d5>
- python38Packages.ismartgate <https://gist.github.com/9403c62a9bc8c972b17796ff17233489>
- python38Packages.json-logging <https://gist.github.com/ca2a90198089c06d796085e9be5210e0>
- python38Packages.respx <https://gist.github.com/9cf557e04835f4215050e3547ddf16ab>
- python38Packages.slowapi <https://gist.github.com/259192f75587e2525d17e13c849e78f2>
- python38Packages.starlette <https://gist.github.com/62a716ba13c6e725b4e8e635647ab587>
- python39Packages.dependency-injector <https://gist.github.com/277fe2c1ecf3ebc41243db93ad1bcdbb>
- python39Packages.envoy-reader <https://gist.github.com/0de10ab8552cd98dcc4d85b856446a90>
- python39Packages.fastapi <https://gist.github.com/7800ffe1e46abf43a3200e97b106d479>
- python39Packages.ha-philipsjs <https://gist.github.com/0371b205b746b94d0cd00b15eb3f846e>
- python39Packages.ismartgate <https://gist.github.com/dc3904224c6ac6fea2b8ccfb3bed5a3e>
- python39Packages.json-logging <https://gist.github.com/83e4fbddeb570e0f433fa5952568f4b4>
- python39Packages.respx <https://gist.github.com/4c760acab6eec0e9eac1df3d07e243ec>
- python39Packages.slowapi <https://gist.github.com/7e15d1ed7eceb47feaf552f51308c7d0>
- python39Packages.starlette <https://gist.github.com/4fc2fea7a1c63ebe0a16c9a24fb7ad24>
- theharvester <https://gist.github.com/54d219223db89f3c5dd2ccaad2b1c716>
- wapiti <https://gist.github.com/9368a27c0a5c68d06587ab0767e86a43>

  4 packages built successfully:

- esphome
- platformio
- python38Packages.graphene
- python39Packages.graphene

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
