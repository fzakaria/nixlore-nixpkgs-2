From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.ldap: 3.2.0 -> 3.3.1
Date: Tue, 07 Jul 2020 03:16:34 +0000
Message-ID: <92481.r443534224@nixpkgs.nixlore.dev>
In-Reply-To: <92481@nixpkgs.nixlore.dev>
References: <92481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92481#pullrequestreview-443534224
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/92481
1 package failed to build:
python27Packages.flask_ldap_login

15 packages built:
autofs5 python27Packages.ldap python27Packages.ldappool python37Packages.django-auth-ldap python37Packages.graphite-web python37Packages.ldap python37Packages.ldappool python37Packages.suseapi python38Packages.django-auth-ldap python38Packages.graphite-web python38Packages.ldap python38Packages.ldappool python38Packages.suseapi radicale1 sssd
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
