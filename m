From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] angr dependencies: 9.0.5739 -> 9.0.5903
Date: Mon, 22 Feb 2021 23:28:48 +0000
Message-ID: <114046.c783752613@nixpkgs.nixlore.dev>
In-Reply-To: <114046@nixpkgs.nixlore.dev>
References: <114046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114046#issuecomment-783752613
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114046` at b13101cf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built:

- python37Packages.ailment <https://gist.github.com/e543cf53dae83b4939daba3b841c045a>
- python37Packages.archinfo <https://gist.github.com/33da7a8d9510e209f153fa595acf560c>
- python37Packages.claripy <https://gist.github.com/ddc31947bdbf333b7979c02c6ac829da>
- python37Packages.pyvex <https://gist.github.com/ae093a6af70e971904d7f67837e90126>
- python38Packages.ailment <https://gist.github.com/709327527dc4d17f65790594b3f5d0e2>
- python38Packages.archinfo <https://gist.github.com/c626b0be0928f2151ea2174776ea67fd>
- python38Packages.claripy <https://gist.github.com/c13d420840f266e02b6d102e7b7c937b>
- python38Packages.pyvex <https://gist.github.com/ee80dc3b345cd0f223590bdfaa344e46>
- python39Packages.ailment <https://gist.github.com/031d04ff8de797d1b87442bcf5adc47f>
- python39Packages.archinfo <https://gist.github.com/bf49eb8b9cf4e1bd5d7d517c995e5dbb>
- python39Packages.claripy <https://gist.github.com/76209ad956e4c8239a734928f89dca62>
- python39Packages.pyvex <https://gist.github.com/eaa586a06754ca9770e9d2a9c3081637>

--------

Result of `nixpkgs-review pr 114046` at b13101cf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- python37Packages.ailment <https://gist.github.com/5279c8aa6eb05d0b2ef77c99ff614499>
- python37Packages.pyvex <https://gist.github.com/08a90eba3e539b623c9c5483a5076ba0>
- python38Packages.ailment <https://gist.github.com/7414cba4d098ab21cad038de50491223>
- python38Packages.pyvex <https://gist.github.com/429b10c50d8b18928289995c0f444487>
- python39Packages.ailment <https://gist.github.com/9edac3ef55ca0f6c6b708ef8c289027f>
- python39Packages.pyvex <https://gist.github.com/0de5e3ce66c9f1b4448e849803d501c5>

  6 packages built:

- python37Packages.archinfo <https://gist.github.com/72e110c3fd6ed9d5937bfc03907997d1>
- python37Packages.claripy <https://gist.github.com/865955d55456bb873b7e00386e65a228>
- python38Packages.archinfo <https://gist.github.com/f16b73301f51f234da8077527274672f>
- python38Packages.claripy <https://gist.github.com/1249f7dfd3788d63b48e959d26f8b506>
- python39Packages.archinfo <https://gist.github.com/eb99ab52a2f12bf87a58885b62df5218>
- python39Packages.claripy <https://gist.github.com/96a4133400506e8e4e729df7db23cb6a>
