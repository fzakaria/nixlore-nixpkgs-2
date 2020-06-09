From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pycurl: Exclude another flaky test
Date: Tue, 09 Jun 2020 23:46:04 +0000
Message-ID: <89544.r427619153@nixpkgs.nixlore.dev>
In-Reply-To: <89544@nixpkgs.nixlore.dev>
References: <89544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89544#pullrequestreview-427619153
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM
```
https://github.com/NixOS/nixpkgs/pull/89544
1 package failed to build:
python27Packages.nixpart0

25 packages built:
pyCA python27Packages.blivet python27Packages.koji python27Packages.nixpart python27Packages.osc python27Packages.pycurl python27Packages.pykickstart python27Packages.urlgrabber python27Packages.wfuzz python37Packages.bugwarrior python37Packages.nvchecker python37Packages.osc python37Packages.patator python37Packages.pycurl python37Packages.urlgrabber wfuzz python38Packages.bugwarrior python38Packages.nvchecker python38Packages.osc python38Packages.patator python38Packages.pycurl python38Packages.urlgrabber python38Packages.wfuzz system-config-printer udocker
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
