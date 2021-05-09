From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperwork: fix startup by adding GDK_PIXBUF_MODULE_FILE to wrapper
Date: Sun, 09 May 2021 20:14:07 +0000
Message-ID: <122382.c835878217@nixpkgs.nixlore.dev>
In-Reply-To: <122382@nixpkgs.nixlore.dev>
References: <122382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122382#issuecomment-835878217
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122382` at ae4e6c8b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- paperwork

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/applications/office/paperwork/paperwork-gtk.nix:102:0:
```
    |
102 |     description = "A personal document manager for scanned documents";
    | ^
```
--------

Result of `nixpkgs-review pr 122382` at ae4e6c8b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- paperwork

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/applications/office/paperwork/paperwork-gtk.nix:102:0:
```
    |
102 |     description = "A personal document manager for scanned documents";
    | ^
```
