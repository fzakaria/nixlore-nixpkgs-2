From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.djangorestframework: 3.11.0 -> 3.11.1
Date: Sun, 16 Aug 2020 16:23:25 +0000
Message-ID: <95563.r468076960@nixpkgs.nixlore.dev>
In-Reply-To: <95563@nixpkgs.nixlore.dev>
References: <95563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95563#pullrequestreview-468076960
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/95563
4 packages failed to build:
mailman-web python37Packages.hyperkitty python37Packages.mailman-web python38Packages.hyperkitty

11 packages built:
paperless python37Packages.django-rest-auth python37Packages.djangorestframework python37Packages.djangorestframework-jwt python37Packages.djangorestframework-simplejwt python37Packages.drf-yasg python38Packages.django-rest-auth python38Packages.djangorestframework python38Packages.djangorestframework-jwt python38Packages.djangorestframework-simplejwt python38Packages.drf-yasg
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
