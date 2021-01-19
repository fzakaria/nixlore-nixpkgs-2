From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gperftools: drop an option that seems no longer supported
Date: Tue, 19 Jan 2021 18:25:00 +0000
Message-ID: <109996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109996
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> warning: unknown warning option '-Wno-aligned-allocation-unavailable';
>   did you mean '-Wno-debug-compression-unavailable'? [-Wunknown-warning-option]

- - -
Only darwin gets rebuilt, but it needs to be tested.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/109996
base-commit: d1bfbb992db2ca20e5fc804ecdc174a419baa590
