From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] checkov: 2.0.1034 -> 2.0.1065
Date: Thu, 14 Apr 2022 21:46:19 +0000
Message-ID: <168710.r942826446@nixpkgs.nixlore.dev>
In-Reply-To: <168710@nixpkgs.nixlore.dev>
References: <168710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168710#pullrequestreview-942826446
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

* [ ] Diff LGTM, **minus conversion from pytest -> python unittest**.
* [x] Commit LGTM
* [x] Builds via ``nix-review`` on x86-64-linux:

```
7 packages built:
checkov python310Packages.bc-python-hcl2 python310Packages.cyclonedx-python-lib python310Packages.pycep-parser python39Packages.bc-python-hcl2 python39Packages.cyclonedx-python-lib python39Packages.pycep-parser
```
