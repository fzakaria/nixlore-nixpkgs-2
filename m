From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: klatexformula
Date: Thu, 31 Aug 2023 21:11:33 +0000
Message-ID: <252640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252640
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Personal note**
I've already done a little work on [trying to package this](https://github.com/mibmo/nixpkgs/commit/9621e16c6365d667602ab5d1854373364db6b972), but Qt is a mystery to me.

Also check the installation page, as it was proving pretty useful. It specifies some dependencies (cmake, qt5 devel, etc):
https://klatexformula.sourceforge.io/doc/install

**Project description**

      This application provides an easy-to-use graphical user interface
      for generating images from LaTeX equations. These images can be
      dragged and dropped or copied and pasted into external applications
      (presentations, text documents, graphics...), or can be saved to
      disk in a variety of formats (PNG, JPG, BMP, EPS, PDF, etc.). In
      addition to the graphical user interface, a command-line interface
      and a C++ library is provided to perform the same job.


**Metadata**

* homepage URL: https://klatexformula.sourceforge.io
* source URL: https://github.com/klatexformula/klatexformula
* license: gpl2
* platforms: unix, linux, darwin (i think? windows too technically)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/252640
