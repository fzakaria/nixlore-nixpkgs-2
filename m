From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.ldap: 3.3.1 -> 3.4.0
Date: Sat, 11 Dec 2021 18:51:12 +0000
Message-ID: <149010.r829554998@nixpkgs.nixlore.dev>
In-Reply-To: <149010@nixpkgs.nixlore.dev>
References: <149010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149010#pullrequestreview-829554998
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/149010

3 packages failed to build:
autofs5 radicale1 sssd

11 packages built:
_389-ds-base odoo powerdns-admin python38Packages.django-auth-ldap python38Packages.ldap python38Packages.ldappool python38Packages.suseapi python39Packages.django-auth-ldap python39Packages.ldap python39Packages.ldappool python39Packages.suseapi
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
