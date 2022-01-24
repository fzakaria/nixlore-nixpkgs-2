From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next 2022-01-12
Date: Mon, 24 Jan 2022 16:16:56 +0000
Message-ID: <154708.c1020274052@nixpkgs.nixlore.dev>
In-Reply-To: <154708@nixpkgs.nixlore.dev>
References: <154708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154708#issuecomment-1020274052
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Other than that I can't see any large problems. The smallish remains are often python stuff, usually with
> 
> ```
> ERROR: No matching distribution found for typing-extensions...
> ```

Probably not worth picking up, since python-unstable is already queued for the next staging-next run.
