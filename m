From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elisa: backporting Qt < 5.14 fix
Date: Sat, 21 Nov 2020 16:58:13 +0000
Message-ID: <103802.c731605179@nixpkgs.nixlore.dev>
In-Reply-To: <103802@nixpkgs.nixlore.dev>
References: <103802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103802#issuecomment-731605179
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My Pull Request doesn't aim at fixing elisa build against Qt5.15 (which it doesn't need anyway as [the last build on staging-20.09](https://hydra.nixos.org/build/130348960) tells).
I just propose this pull request to fix [elisa builds](https://hydra.nixos.org/build/130350392) against Qt < 5.14 (in nixpkgs case, builds against Qt5.14)
