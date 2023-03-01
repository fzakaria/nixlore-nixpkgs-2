From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python311Packages.myst-parser: 0.18.1 -> 0.19.0
Date: Wed, 01 Mar 2023 09:41:17 +0000
Message-ID: <218964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218964
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* python311Packages.myst-parser: 0.18.1 -> 0.19.0
* python311Packages.mdit-py-plugins: 0.3.3 -> 0.3.4

Fixes:
  - tensile #218901
    - [rocblas](https://hydra.nixos.org/build/210957726)
    - [hipsolver](https://hydra.nixos.org/build/210948018)
    - [rocalution](https://hydra.nixos.org/build/210957116)
    - [rocsolver](https://hydra.nixos.org/build/210948855)
    - [magma-hip](https://hydra.nixos.org/build/210956815)
    - [miopen-opencl](https://hydra.nixos.org/build/210957434)
    - [miopen](https://hydra.nixos.org/build/210958224)
    - [hipblas](https://hydra.nixos.org/build/210953336)
  - [home-assistant-component-tests.apple_tv](https://hydra.nixos.org/build/210955799)

This PR targets staging because problem exist only at staging.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/218964
base-commit: e3dc1573ff69f034be3c1faca07b632fe3a0334d
