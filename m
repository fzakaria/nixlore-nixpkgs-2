From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add snappy dependency to leveldb.
Date: Wed, 10 Jun 2020 00:06:39 +0000
Message-ID: <89852.r427626312@nixpkgs.nixlore.dev>
In-Reply-To: <89852@nixpkgs.nixlore.dev>
References: <89852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89852#pullrequestreview-427626312
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
7 package marked as broken and skipped:
bareos chaps chronos cpp_ethereum marathon mesos spark

3 package failed to build:
caffe python37Packages.caffe python38Packages.caffe

19 package built:
brise ceph ceph-client fcitx-engines.rime gerbil gerbil-unstable haskellPackages.higher-leveldb haskellPackages.leveldb-haskell haskellPackages.leveldb-haskell-fork leveldb libceph librime minetestserver_4 minetestserver_5 python27Packages.plyvel python37Packages.plyvel python38Packages.plyvel sambaFull wiredtiger
```

Reviewed-by: veprbl <veprbl@users.noreply.github.com>
