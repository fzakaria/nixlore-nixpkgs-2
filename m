From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subversion_1_10: 1.10.6 -> 1.10.7
Date: Sat, 17 Apr 2021 10:13:47 +0000
Message-ID: <119695.c821800685@nixpkgs.nixlore.dev>
In-Reply-To: <119695@nixpkgs.nixlore.dev>
References: <119695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119695#issuecomment-821800685
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119695` at b660a15b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- subversion_1_10

  20 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/cghvsabx6ihxnibcr8nfwz0rv8brk8zc-subversion-1.10.7/lib/libsvn_fs-1.la'
Near pkgs/applications/version-management/subversion/default.nix:99:0:
```
   |
99 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/cghvsabx6ihxnibcr8nfwz0rv8brk8zc-subversion-1.10.7/lib/libsvn_diff-1.la'
Near pkgs/applications/version-management/subversion/default.nix:99:0:
```
   |
99 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/cghvsabx6ihxnibcr8nfwz0rv8brk8zc-subversion-1.10.7/lib/libsvn_fs_base-1.la'
Near pkgs/applications/version-management/subversion/default.nix:99:0:
```
   |
99 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/cghvsabx6ihxnibcr8nfwz0rv8brk8zc-subversion-1.10.7/lib/libsvn_client-1.la'
Near pkgs/applications/version-management/subversion/default.nix:99:0:
```
   |
99 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/cghvsabx6ihxnibcr8nfwz0rv8brk8zc-subversion-1.10.7/lib/libsvn_diff-1.la'
Near pkgs/applications/version-management/subversion/default.nix:99:0:
```
   |
99 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/cghvsabx6ihxnibcr8nfwz0rv8brk8zc-subversion-1.10.7/lib/libsvn_fs_util-1.la'
Near pkgs/applications/version-management/subversion/default.nix:99:0:
```
   |
99 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/cghvsabx6ihxnibcr8nfwz0rv8brk8zc-subversion-1.10.7/lib/libsvn_fs_x-1.la'
Near pkgs/applications/version-management/subversion/default.nix:99:0:
```
   |
99 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/cghvsabx6ihxnibcr8nfwz0rv8brk8zc-subversion-1.10.7/lib/libsvn_ra-1.la'
Near pkgs/applications/version-management/subversion/default.nix:99:0:
```
   |
99 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/cghvsabx6ihxnibcr8nfwz0rv8brk8zc-subversion-1.10.7/lib/libsvn_ra_local-1.la'
Near pkgs/applications/version-management/subversion/default.nix:99:0:
```
   |
99 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/cghvsabx6ihxnibcr8nfwz0rv8brk8zc-subversion-1.10.7/lib/libsvn_client-1.la'
Near pkgs/applications/version-management/subversion/default.nix:99:0:
```
   |
99 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/cghvsabx6ihxnibcr8nfwz0rv8brk8zc-subversion-1.10.7/lib/libsvn_delta-1.la'
Near pkgs/applications/version-management/subversion/default.nix:99:0:
```
   |
99 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/cghvsabx6ihxnibcr8nfwz0rv8brk8zc-subversion-1.10.7/lib/libsvn_fs_base-1.la'
Near pkgs/applications/version-management/subversion/default.nix:99:0:
```
   |
99 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/cghvsabx6ihxnibcr8nfwz0rv8brk8zc-subversion-1.10.7/lib/libsvn_fs-1.la'
Near pkgs/applications/version-management/subversion/default.nix:99:0:
```
   |
99 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/cghvsabx6ihxnibcr8nfwz0rv8brk8zc-subversion-1.10.7/lib/libsvn_fs_util-1.la'
Near pkgs/applications/version-management/subversion/default.nix:99:0:
```
   |
99 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/cghvsabx6ihxnibcr8nfwz0rv8brk8zc-subversion-1.10.7/lib/libsvn_fs_fs-1.la'
Near pkgs/applications/version-management/subversion/default.nix:99:0:
```
   |
99 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/cghvsabx6ihxnibcr8nfwz0rv8brk8zc-subversion-1.10.7/lib/libsvn_delta-1.la'
Near pkgs/applications/version-management/subversion/default.nix:99:0:
```
   |
99 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/cghvsabx6ihxnibcr8nfwz0rv8brk8zc-subversion-1.10.7/lib/libsvn_fs_fs-1.la'
Near pkgs/applications/version-management/subversion/default.nix:99:0:
```
   |
99 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/cghvsabx6ihxnibcr8nfwz0rv8brk8zc-subversion-1.10.7/lib/libsvn_fs_x-1.la'
Near pkgs/applications/version-management/subversion/default.nix:99:0:
```
   |
99 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/apxpi7w14qkvbkpiy89lryarxv9svngy-openssl-1.1.1k-dev/lib' doesn't match anything in file '/nix/store/cghvsabx6ihxnibcr8nfwz0rv8brk8zc-subversion-1.10.7/lib/libsvn_ra-1.la'
Near pkgs/applications/version-management/subversion/default.nix:99:0:
```
   |
99 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/nix/store/p9ly9bawmldzmsryzd048xx2cbj5h757-expat-2.2.10-dev/lib' doesn't match anything in file '/nix/store/cghvsabx6ihxnibcr8nfwz0rv8brk8zc-subversion-1.10.7/lib/libsvn_ra_local-1.la'
Near pkgs/applications/version-management/subversion/default.nix:99:0:
```
   |
99 |       description = "A version control system intended to be a compelling replacement for CVS in the open source community";
   | ^
```
