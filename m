From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alertmanager-executor: init at unstable-2022-02-04 + module
Date: Mon, 31 Oct 2022 14:30:32 +0000
Message-ID: <189119.c1297178041@nixpkgs.nixlore.dev>
In-Reply-To: <189119@nixpkgs.nixlore.dev>
References: <189119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189119#issuecomment-1297178041
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds fails on `{aarch64,x86_64}-darwin` so maybe let's add `meta.platforms`
