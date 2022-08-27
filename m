From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pyg4ometry: init at 1.0.2
Date: Sat, 27 Aug 2022 23:10:50 +0000
Message-ID: <188437.c1229300880@nixpkgs.nixlore.dev>
In-Reply-To: <188437@nixpkgs.nixlore.dev>
References: <188437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188437#issuecomment-1229300880
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos x86_64:

```
OSError: /nix/store/n8q18ymykjlghni9j9flw3y630w8s0al-gcc-9.5.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.29' not found (required by /nix/store/3zwmn2nsm66n5qmdczdh117mh2ks9c2q-python3.10-pyg4ometry-1.0.2/lib/python3.10/site-packages/pyg4ometry/pycgal/pyg4_cgal.cpython-310-x86_64-linux-gnu.so)
```
