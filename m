From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinyobjloader: init at 1.0.6
Date: Tue, 01 Dec 2020 09:07:42 +0000
Message-ID: <105543.c736329805@nixpkgs.nixlore.dev>
In-Reply-To: <105543@nixpkgs.nixlore.dev>
References: <105543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105543#issuecomment-736329805
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 105543` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- python37Packages.tinyobjloader-py
- python38Packages.tinyobjloader-py
- python39Packages.tinyobjloader-py

  1 package built:

- tinyobjloader
```
running egg_info
writing tinyobjloader.egg-info/PKG-INFO
writing dependency_links to tinyobjloader.egg-info/dependency_links.txt
writing top-level names to tinyobjloader.egg-info/top_level.txt
reading manifest file 'tinyobjloader.egg-info/SOURCES.txt'
writing manifest file 'tinyobjloader.egg-info/SOURCES.txt'
running build_ext
copying build/lib.linux-x86_64-3.8/tinyobjloader.cpython-38-x86_64-linux-gnu.so ->

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
```
