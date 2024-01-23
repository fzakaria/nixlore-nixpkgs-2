From: "apgapg" <apgapg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrading timescaledb plugin causes issues with ensureDatabases/ensureUsers
Date: Tue, 23 Jan 2024 16:42:58 +0000
Message-ID: <214367.c1906478339@nixpkgs.nixlore.dev>
In-Reply-To: <214367@nixpkgs.nixlore.dev>
References: <214367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214367#issuecomment-1906478339
X-GitHub-Login: apgapg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1

`ALTER EXTENSION timescaledb UPDATE;`
this worked.
@bouk thanks a lot
