From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruby: remove build references from cross compiles
Date: Sat, 25 Sep 2021 13:49:25 +0000
Message-ID: <138368.c927124214@nixpkgs.nixlore.dev>
In-Reply-To: <138368@nixpkgs.nixlore.dev>
References: <138368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138368#issuecomment-927124214
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we just always do this, and add the baseruby to disallowedRequisites to enforce it?
