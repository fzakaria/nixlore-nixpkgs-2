From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datadog-agent: 7.36.0 -> 7.38.2
Date: Fri, 16 Sep 2022 01:10:44 +0000
Message-ID: <180805.c1248803352@nixpkgs.nixlore.dev>
In-Reply-To: <180805@nixpkgs.nixlore.dev>
References: <180805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180805#issuecomment-1248803352
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be fixed upstream. New version pulls source without `proxyVendor` without issues... It fails building, but that's a separate PR I'll do soon.
