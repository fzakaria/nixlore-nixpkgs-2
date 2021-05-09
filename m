From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stgit: enable tests and install documentation
Date: Sun, 09 May 2021 18:11:51 +0000
Message-ID: <122370.c835856044@nixpkgs.nixlore.dev>
In-Reply-To: <122370@nixpkgs.nixlore.dev>
References: <122370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122370#issuecomment-835856044
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122370` at 8264b9db run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- stgit

  10 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'http://docbook.sourceforge.net/release/xsl-ns/current/manpages/docbook.xsl' doesn't match anything in file 'Documentation/docbook.xsl'
Near pkgs/applications/version-management/git-and-tools/stgit/default.nix:54:0:
```
   |
54 |     description = "A patch manager implemented on top of Git";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'http://docbook.sourceforge.net/release/xsl/current/html/docbook.xsl' doesn't match anything in file 'Documentation/manpage-bold-literal.xsl'
Near pkgs/applications/version-management/git-and-tools/stgit/default.nix:54:0:
```
   |
54 |     description = "A patch manager implemented on top of Git";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'http://docbook.sourceforge.net/release/xsl/current/html/docbook.xsl' doesn't match anything in file 'Documentation/manpage.xsl'
Near pkgs/applications/version-management/git-and-tools/stgit/default.nix:54:0:
```
   |
54 |     description = "A patch manager implemented on top of Git";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'http://docbook.sourceforge.net/release/xsl/current/html/docbook.xsl' doesn't match anything in file 'Documentation/manpage-quote-apos.xsl'
Near pkgs/applications/version-management/git-and-tools/stgit/default.nix:54:0:
```
   |
54 |     description = "A patch manager implemented on top of Git";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'http://docbook.sourceforge.net/release/xsl-ns/current/manpages/docbook.xsl' doesn't match anything in file 'Documentation/manpage-normal.xsl'
Near pkgs/applications/version-management/git-and-tools/stgit/default.nix:54:0:
```
   |
54 |     description = "A patch manager implemented on top of Git";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'http://docbook.sourceforge.net/release/xsl/current/html/docbook.xsl' doesn't match anything in file 'Documentation/manpage-normal.xsl'
Near pkgs/applications/version-management/git-and-tools/stgit/default.nix:54:0:
```
   |
54 |     description = "A patch manager implemented on top of Git";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'http://docbook.sourceforge.net/release/xsl-ns/current/manpages/docbook.xsl' doesn't match anything in file 'Documentation/manpage-quote-apos.xsl'
Near pkgs/applications/version-management/git-and-tools/stgit/default.nix:54:0:
```
   |
54 |     description = "A patch manager implemented on top of Git";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'http://docbook.sourceforge.net/release/xsl-ns/current/manpages/docbook.xsl' doesn't match anything in file 'Documentation/texi.xsl'
Near pkgs/applications/version-management/git-and-tools/stgit/default.nix:54:0:
```
   |
54 |     description = "A patch manager implemented on top of Git";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'http://docbook.sourceforge.net/release/xsl-ns/current/manpages/docbook.xsl' doesn't match anything in file 'Documentation/manpage-bold-literal.xsl'
Near pkgs/applications/version-management/git-and-tools/stgit/default.nix:54:0:
```
   |
54 |     description = "A patch manager implemented on top of Git";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'http://docbook.sourceforge.net/release/xsl/current/html/docbook.xsl' doesn't match anything in file 'Documentation/texi.xsl'
Near pkgs/applications/version-management/git-and-tools/stgit/default.nix:54:0:
```
   |
54 |     description = "A patch manager implemented on top of Git";
   | ^
```
--------

Result of `nixpkgs-review pr 122370` at 8264b9db run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- stgit

  10 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'http://docbook.sourceforge.net/release/xsl-ns/current/manpages/docbook.xsl' doesn't match anything in file 'Documentation/manpage-normal.xsl'
Near pkgs/applications/version-management/git-and-tools/stgit/default.nix:54:0:
```
   |
54 |     description = "A patch manager implemented on top of Git";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'http://docbook.sourceforge.net/release/xsl/current/html/docbook.xsl' doesn't match anything in file 'Documentation/manpage.xsl'
Near pkgs/applications/version-management/git-and-tools/stgit/default.nix:54:0:
```
   |
54 |     description = "A patch manager implemented on top of Git";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'http://docbook.sourceforge.net/release/xsl-ns/current/manpages/docbook.xsl' doesn't match anything in file 'Documentation/manpage-bold-literal.xsl'
Near pkgs/applications/version-management/git-and-tools/stgit/default.nix:54:0:
```
   |
54 |     description = "A patch manager implemented on top of Git";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'http://docbook.sourceforge.net/release/xsl-ns/current/manpages/docbook.xsl' doesn't match anything in file 'Documentation/docbook.xsl'
Near pkgs/applications/version-management/git-and-tools/stgit/default.nix:54:0:
```
   |
54 |     description = "A patch manager implemented on top of Git";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'http://docbook.sourceforge.net/release/xsl-ns/current/manpages/docbook.xsl' doesn't match anything in file 'Documentation/manpage-quote-apos.xsl'
Near pkgs/applications/version-management/git-and-tools/stgit/default.nix:54:0:
```
   |
54 |     description = "A patch manager implemented on top of Git";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'http://docbook.sourceforge.net/release/xsl/current/html/docbook.xsl' doesn't match anything in file 'Documentation/texi.xsl'
Near pkgs/applications/version-management/git-and-tools/stgit/default.nix:54:0:
```
   |
54 |     description = "A patch manager implemented on top of Git";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'http://docbook.sourceforge.net/release/xsl-ns/current/manpages/docbook.xsl' doesn't match anything in file 'Documentation/texi.xsl'
Near pkgs/applications/version-management/git-and-tools/stgit/default.nix:54:0:
```
   |
54 |     description = "A patch manager implemented on top of Git";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'http://docbook.sourceforge.net/release/xsl/current/html/docbook.xsl' doesn't match anything in file 'Documentation/manpage-normal.xsl'
Near pkgs/applications/version-management/git-and-tools/stgit/default.nix:54:0:
```
   |
54 |     description = "A patch manager implemented on top of Git";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'http://docbook.sourceforge.net/release/xsl/current/html/docbook.xsl' doesn't match anything in file 'Documentation/manpage-bold-literal.xsl'
Near pkgs/applications/version-management/git-and-tools/stgit/default.nix:54:0:
```
   |
54 |     description = "A patch manager implemented on top of Git";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'http://docbook.sourceforge.net/release/xsl/current/html/docbook.xsl' doesn't match anything in file 'Documentation/manpage-quote-apos.xsl'
Near pkgs/applications/version-management/git-and-tools/stgit/default.nix:54:0:
```
   |
54 |     description = "A patch manager implemented on top of Git";
   | ^
```
