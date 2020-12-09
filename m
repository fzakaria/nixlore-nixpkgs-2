From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.aniso8601: 8.0.0 -> 8.1.0
Date: Wed, 09 Dec 2020 07:04:49 +0000
Message-ID: <106111.r547890728@nixpkgs.nixlore.dev>
In-Reply-To: <106111@nixpkgs.nixlore.dev>
References: <106111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106111#pullrequestreview-547890728
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/106111
5 packages failed to build:
flexget python37Packages.flask-restx python38Packages.flask-restx python39Packages.WSME python39Packages.flask-restx

14 packages built:
python37Packages.WSME python37Packages.aniso8601 python37Packages.flask-restful python37Packages.flask-restplus python37Packages.ihatemoney python38Packages.WSME python38Packages.aniso8601 python38Packages.flask-restful python38Packages.flask-restplus python38Packages.ihatemoney python39Packages.aniso8601 python39Packages.flask-restful python39Packages.flask-restplus python39Packages.ihatemoney
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
