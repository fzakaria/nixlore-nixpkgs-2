From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flutter: 3.3.8 -> 3.7.9
Date: Sat, 01 Apr 2023 02:28:19 +0000
Message-ID: <224090.c1492799235@nixpkgs.nixlore.dev>
In-Reply-To: <224090@nixpkgs.nixlore.dev>
References: <224090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224090#issuecomment-1492799235
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patches are failing to apply
```
       > applying patch /nix/store/9671j6kqrbyrpzpas7rr172kk7jwbkj5-remove-test-dependency.patch
       > patching file packages/flutter_tools/pubspec.yaml
       > Hunk #1 FAILED at 98.
       > 1 out of 1 hunk FAILED -- saving rejects to file packages/flutter_tools/pubspec.yaml.re
```
