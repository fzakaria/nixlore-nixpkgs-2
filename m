From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-workspace: add systementry sessionmanagement patch
Date: Sun, 04 Oct 2020 23:45:19 +0000
Message-ID: <99582.c703333209@nixpkgs.nixlore.dev>
In-Reply-To: <99582@nixpkgs.nixlore.dev>
References: <99582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99582#issuecomment-703333209
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like no regressions from a program standpoint. Haven't tested
```
https://github.com/NixOS/nixpkgs/pull/99582
3 packages marked as broken and skipped:
libsForQt5.khotkeys libsForQt512.khotkeys libsForQt515.khotkeys

16 packages built:
kde-cli-tools kdeplasma-addons kdev-php kdev-python kdevelop kdevelop-unwrapped kmenuedit krohnkite kwin-dynamic-workspaces kwin-tiling plasma5.khotkeys plasma-desktop plasma-workspace powerdevil systemsettings wacomtablet
```
