From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonRelaxDepsHook: fix usage in packages with `-` in pname
Date: Thu, 09 Jun 2022 17:12:20 +0000
Message-ID: <176721.c1151389288@nixpkgs.nixlore.dev>
In-Reply-To: <176721@nixpkgs.nixlore.dev>
References: <176721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176721#issuecomment-1151389288
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> are the failing builds related?

I don't think so. From the looks of the log it just seems to be a timeout in `darwin` builds.
