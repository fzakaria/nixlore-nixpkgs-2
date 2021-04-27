From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bpython: fix build
Date: Tue, 27 Apr 2021 18:53:42 +0000
Message-ID: <120909.r646239035@nixpkgs.nixlore.dev>
In-Reply-To: <120909@nixpkgs.nixlore.dev>
References: <120909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120909#pullrequestreview-646239035
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

* [ ] Diff mostly LGTM. Could use small improvements to ``cwcwidth``.
* [ ] Commits: could squash the two bpython commits.
* [x] Builds via ``nix-review`` on x86-64-linux 

```
6 packages built:
python38Packages.bpython python38Packages.curtsies python38Packages.cwcwidth python39Packages.bpython python39Packages.curtsies python39Packages.cwcwidth
```
