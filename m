From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache_datasketches: init at 1.6.0
Date: Thu, 01 Jun 2023 13:47:40 +0000
Message-ID: <234987.r1455524006@nixpkgs.nixlore.dev>
In-Reply-To: <234987@nixpkgs.nixlore.dev>
References: <234987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234987#pullrequestreview-1455524006
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You must add the missing hooks in each phases of your derivation.
