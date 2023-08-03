From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pharo: old -> 10.0.5
Date: Thu, 03 Aug 2023 07:14:58 +0000
Message-ID: <237892.r1560387841@nixpkgs.nixlore.dev>
In-Reply-To: <237892@nixpkgs.nixlore.dev>
References: <237892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237892#pullrequestreview-1560387841
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I forgot one last nit.

I usually recommend to use `makeBinaryWrapper` by default since it has a much better compatibility with Darwin platforms.
