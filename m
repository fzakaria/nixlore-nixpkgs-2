From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Struggling to use initialScript + ensureDatabases + ensureUsers (postgresql)
Date: Thu, 14 Jan 2021 00:25:22 +0000
Message-ID: <109273.c759843080@nixpkgs.nixlore.dev>
In-Reply-To: <109273@nixpkgs.nixlore.dev>
References: <109273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109273#issuecomment-759843080
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI I've been trying to deprecate and remove the `ensureDatabases`+`ensureUsers` options for a while now.

See reasoning on why I think these options should be avoided [here](https://github.com/NixOS/nixpkgs/pull/107342).
