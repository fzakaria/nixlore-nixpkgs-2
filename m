From: "quinn-dougherty" <quinn-dougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging Request: `ocamlPackages.ppx_python`
Date: Thu, 04 Nov 2021 22:55:25 +0000
Message-ID: <144669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144669
X-GitHub-Login: quinn-dougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Generate functions to convert OCaml values to/from Python values.

`ppx_python` is a PPX syntax extension that generates code for
converting OCaml types to and from Python. This uses
the [pyml OCaml bindings for Python](https://github.com/thierry-martinez/pyml/)
to start a Python runtime, create the Python objects or analyze
them.

**Metadata**

* homepage URL: https://opam.ocaml.org/packages/ppx_python/ppx_python.v0.13.0/
* source URL: https://github.com/janestreet/ppx_python
* license: mit
* platforms: _uncertain_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144669
