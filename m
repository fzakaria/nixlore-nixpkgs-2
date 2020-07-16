From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.python3-openid: 3.1.0 -> 3.2.0
Date: Thu, 16 Jul 2020 01:03:43 +0000
Message-ID: <93142.r449439677@nixpkgs.nixlore.dev>
In-Reply-To: <93142@nixpkgs.nixlore.dev>
References: <93142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93142#pullrequestreview-449439677
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/93142
4 packages failed to build:
mailman-web python37Packages.hyperkitty python37Packages.mailman-web python38Packages.hyperkitty

13 packages built:
apache-airflow python37Packages.django-allauth python37Packages.django-mailman3 python37Packages.flask-appbuilder python37Packages.flask-openid python37Packages.postorius python37Packages.python3-openid python38Packages.django-allauth python38Packages.django-mailman3 python38Packages.flask-appbuilder python38Packages.flask-openid python38Packages.postorius python38Packages.python3-openid
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
