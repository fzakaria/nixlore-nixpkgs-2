From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.push-receiver: init at 0.1.1
Date: Tue, 13 Jul 2021 09:29:29 +0000
Message-ID: <130078.c878930677@nixpkgs.nixlore.dev>
In-Reply-To: <130078@nixpkgs.nixlore.dev>
References: <130078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130078#issuecomment-878930677
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130078` at 8fa9b163 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.push_receiver
- python39Packages.push_receiver

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/push_receiver/default.nix:31:0:
```
   |
31 |     description = "Subscribe to GCM/FCM and receive notifications";
   | ^
```
--------

Result of `nixpkgs-review pr 130078` at 8fa9b163 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.push_receiver
- python39Packages.push_receiver

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/push_receiver/default.nix:31:0:
```
   |
31 |     description = "Subscribe to GCM/FCM and receive notifications";
   | ^
```
