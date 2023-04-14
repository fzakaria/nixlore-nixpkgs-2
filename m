From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: explicitly disable __contentAddressed
Date: Fri, 14 Apr 2023 07:07:28 +0000
Message-ID: <225264.c1508030680@nixpkgs.nixlore.dev>
In-Reply-To: <225264@nixpkgs.nixlore.dev>
References: <225264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225264#issuecomment-1508030680
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Ericson2314 and @thufschmitt : is it a reasonable way to mark the package as incompatible with CA conversion?

Yes, that's definitely the right way to do it.
