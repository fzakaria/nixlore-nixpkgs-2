From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Bump gcc to gcc10 and binutils to 2.34
Date: Fri, 11 Sep 2020 20:34:33 +0000
Message-ID: <89793.c691299812@nixpkgs.nixlore.dev>
In-Reply-To: <89793@nixpkgs.nixlore.dev>
References: <89793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793#issuecomment-691299812
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really don't see a way to merge this with any level of confidence unless we make a hydra jobset for this PR and evaluate it by itself. We can't expect @luc65r to build the world by himself.
