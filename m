From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vikunja-desktop: init at 0.24.6
Date: Sat, 29 Oct 2022 13:15:02 +0000
Message-ID: <195231.c1295833743@nixpkgs.nixlore.dev>
In-Reply-To: <195231@nixpkgs.nixlore.dev>
References: <195231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195231#issuecomment-1295833743
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The deployment still uses 0.19.1.

> Vikunja frontend version 0.19.1

The redirect url is way off.

https://accounts.darmstadt.ccc.de/api/oidc/authorization?client_id=vikunja&redirect_uri=http://127.0.0.1:45735/auth/openid/sso&response_type=code&scope=openid%20email%20profile&state=whrvtu3tmwj
