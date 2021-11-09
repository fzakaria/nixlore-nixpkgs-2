From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nbval: disable failing tests
Date: Tue, 09 Nov 2021 23:31:27 +0000
Message-ID: <145267.c964638567@nixpkgs.nixlore.dev>
In-Reply-To: <145267@nixpkgs.nixlore.dev>
References: <145267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145267#issuecomment-964638567
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 145267` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.ipydatawidgets
- python39Packages.ipydatawidgets

  4 packages built:

- python38Packages.nbval
- python38Packages.onnx
- python39Packages.nbval
- python39Packages.onnx
