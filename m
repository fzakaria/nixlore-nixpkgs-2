From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustfmt: fix warning
Date: Fri, 12 May 2023 23:48:01 +0000
Message-ID: <231555.c1546440877@nixpkgs.nixlore.dev>
In-Reply-To: <231555@nixpkgs.nixlore.dev>
References: <231555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231555#issuecomment-1546440877
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ofborg-eval` outputs all the rebuilds, so maybe it needs to eval both before and after this patch, and the warning could be from before this change
