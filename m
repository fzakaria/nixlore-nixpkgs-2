From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Add dry activation for users/groups
Date: Fri, 10 Sep 2021 17:40:12 +0000
Message-ID: <136605.c917088988@nixpkgs.nixlore.dev>
In-Reply-To: <136605@nixpkgs.nixlore.dev>
References: <136605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136605#issuecomment-917088988
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re: https://github.com/ryantm/agenix/issues/55

@dasJ it seems to me like this is maybe a bug with this that it considers an activation script to support dry-activation when one of its deps does not support it.
