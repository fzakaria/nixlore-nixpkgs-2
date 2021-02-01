From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helmfile: 0.137.0 -> 0.138.1
Date: Mon, 01 Feb 2021 02:59:37 +0000
Message-ID: <111109.c770530711@nixpkgs.nixlore.dev>
In-Reply-To: <111109@nixpkgs.nixlore.dev>
References: <111109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111109#issuecomment-770530711
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! FWIW I don't think I've seen an automated update for helmfile that has had any issues. Sometimes there's a regression or something upstream, but as far as packaging goes, it seems fine. In my local packages, I've had `doCheck = true` for the last several versions, at least. I'll plan to open a PR.
