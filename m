From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-kernel: Enable BTF
Date: Tue, 28 Sep 2021 20:04:37 +0000
Message-ID: <127922.c929583206@nixpkgs.nixlore.dev>
In-Reply-To: <127922@nixpkgs.nixlore.dev>
References: <127922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127922#issuecomment-929583206
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should be enabling these by default. People who want it can set `options.debug` like before.
