From: "armijnhemel" <armijnhemel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: packaging request: kaitai_compress
Date: Thu, 11 Mar 2021 13:29:35 +0000
Message-ID: <115931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115931
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
kaitai_compress is a helper package for use in the Kaitai Struct runtime environment providing some extra functionality. Currently nixpkgs only has the Python runtime environment for Kaitai Struct but more could follow in the future. I am wondering what the best way to package this would be:

* supplying it as an input to the kaitai struct runtime environment
* creating a separate module and somehow combining it

Guidance would be appreciated. I think the first would be the easiest, but not entirely sure.

**Metadata**

* homepage URL: http://kaitai.io/
* source URL: https://github.com/kaitai-io/kaitai_compress
* license: MIT
* platforms: linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/115931
