From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.11] ansible: 2.12.0 -> 2.12.1; 2.10.15 -> 2.10.16
Date: Fri, 10 Dec 2021 18:33:41 +0000
Message-ID: <150039.r829207746@nixpkgs.nixlore.dev>
In-Reply-To: <150039@nixpkgs.nixlore.dev>
References: <150039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150039#pullrequestreview-829207746
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

```
https://github.com/NixOS/nixpkgs/pull/150039

1 package failed to build:
python38Packages.ansible-lint

6 packages built:
ansible ansible-lint ansible_2_10 ansible_2_11 python38Packages.ansible-base python38Packages.ansible-core
```

created https://github.com/NixOS/nixpkgs/pull/150106 to fix the false negative

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
