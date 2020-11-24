From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hetzner-kube: support for bash completion
Date: Tue, 24 Nov 2020 10:20:30 +0000
Message-ID: <103665.c732802249@nixpkgs.nixlore.dev>
In-Reply-To: <103665@nixpkgs.nixlore.dev>
References: <103665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103665#issuecomment-732802249
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fails on darwin:
> 
> ```
> installing
> 2020/11/23 22:03:29 open /Users/user/.hetzner-kube/config.json: no such file or directory
> ```

That's a usage error, not our fault.
