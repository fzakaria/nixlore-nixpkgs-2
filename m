From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esptool: 3.0 -> 3.1
Date: Fri, 28 May 2021 04:06:47 +0000
Message-ID: <124723.c850097985@nixpkgs.nixlore.dev>
In-Reply-To: <124723@nixpkgs.nixlore.dev>
References: <124723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124723#issuecomment-850097985
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124723` at 1d5c2444 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- esptool

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/tools/misc/esptool/default.nix:32:0:
```
   |
32 |     description = "ESP8266 and ESP32 serial bootloader utility";
   | ^
```
--------

Result of `nixpkgs-review pr 124723` at 1d5c2444 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- esphome
- esptool

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/tools/misc/esptool/default.nix:32:0:
```
   |
32 |     description = "ESP8266 and ESP32 serial bootloader utility";
   | ^
```
