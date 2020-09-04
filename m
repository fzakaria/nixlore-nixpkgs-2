From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.apsw: 3.32.2-r1 -> 3.33.0-r1
Date: Fri, 04 Sep 2020 16:16:11 +0000
Message-ID: <97079.r482784640@nixpkgs.nixlore.dev>
In-Reply-To: <97079@nixpkgs.nixlore.dev>
References: <97079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97079#pullrequestreview-482784640
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM
failures on masters

```
https://github.com/NixOS/nixpkgs/pull/97079
5 packages failed to build:
apache-airflow buku python27Packages.flask-admin python37Packages.flask-admin python38Packages.flask-admin

27 packages built:
calibre cozy etesync-dav mirage-im pantalaimon python27Packages.apsw python27Packages.peewee python27Packages.wtf-peewee python37Packages.apsw python37Packages.etesync python37Packages.fastapi python37Packages.matrix-nio python37Packages.nplusone python37Packages.peewee python37Packages.wtf-peewee python38Packages.apsw python38Packages.etesync python38Packages.fastapi python38Packages.matrix-nio python38Packages.nplusone python38Packages.peewee python38Packages.wtf-peewee s3ql sqlite-web sublime-music vorta weechatScripts.weechat-matrix
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
