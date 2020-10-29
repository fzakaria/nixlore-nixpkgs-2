From: "addict3d" <addict3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.diagrams: init at 0.17.0
Date: Thu, 29 Oct 2020 15:23:05 +0000
Message-ID: <101533.c718826202@nixpkgs.nixlore.dev>
In-Reply-To: <101533@nixpkgs.nixlore.dev>
References: <101533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101533#issuecomment-718826202
X-GitHub-Login: addict3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is my attempt to package this from the upstream GitHub instead of the pypi tarball. Currently this produces an empty python module. I'm not (yet) familiar with python packaging to understand what is happening.

https://github.com/addict3d/nixpkgs/tree/add-python-diagrams-from-github

It appears that the library code is generated correctly and the tests all pass, but getting the library working is important.
