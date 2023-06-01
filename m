From: "p4block" <p4block@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Openldap fails to start in certain configurations, missing /run/slapd folder
Date: Thu, 01 Jun 2023 14:28:12 +0000
Message-ID: <207878.c1572163244@nixpkgs.nixlore.dev>
In-Reply-To: <207878@nixpkgs.nixlore.dev>
References: <207878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207878#issuecomment-1572163244
X-GitHub-Login: p4block
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Serious pebkac here. Edited my `/etc/openldap/slapd.d/cn=config.ldif` with the new path and all is good.
