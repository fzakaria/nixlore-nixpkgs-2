From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadvisor: 0.36.0 -> 0.37.0
Date: Tue, 25 Aug 2020 11:34:20 +0000
Message-ID: <96233.r474390026@nixpkgs.nixlore.dev>
In-Reply-To: <96233@nixpkgs.nixlore.dev>
References: <96233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96233#pullrequestreview-474390026
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It builds an empty directory
```
$ ls -al /nix/store/la907nch2g8mbzr2h2fx0251mgfhlk3x-cadvisor-0.37.0/
total 140
dr-xr-xr-x 2 root root     4096 Jan  1  1970 .
drwxrwxr-t 1 root nixbld 135168 Aug 25 11:28 ..
```
