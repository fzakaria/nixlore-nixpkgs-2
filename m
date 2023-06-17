From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_graphql: init at 1.2.2
Date: Sat, 17 Jun 2023 21:45:05 +0000
Message-ID: <237902.c1595868709@nixpkgs.nixlore.dev>
In-Reply-To: <237902@nixpkgs.nixlore.dev>
References: <237902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237902#issuecomment-1595868709
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marsam I understand your concerns about having to maintain several versions of pgrx, I've opened an issue upstream to ask about api stability https://github.com/tcdi/pgrx/issues/1173. 
I won't merge this for now, just to try to avoid having to maintain several versions of pgrx.
