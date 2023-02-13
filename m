From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gdtoolkit: Replace lark080 override
Date: Mon, 13 Feb 2023 23:42:01 +0000
Message-ID: <216243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216243
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As posted in #160040:

            
Overrides like that are no allowed when using `buildPythonPackage`.

See https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonrelaxdepshook-using-pythonrelaxdepshook

_Originally posted by @mweinelt in https://github.com/NixOS/nixpkgs/pull/160040#discussion_r1027113889_

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216243
