From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove Qt 5.14
Date: Fri, 01 Jan 2021 18:43:46 +0000
Message-ID: <108129.c753364394@nixpkgs.nixlore.dev>
In-Reply-To: <108129@nixpkgs.nixlore.dev>
References: <108129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108129#issuecomment-753364394
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can't be removed yet because it would break a lot of programs on darwin cause we can't use 5.15 there because we need to update the apple sdk.
