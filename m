From: "jqueuniet" <jqueuniet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some gtk3 programs crash when using file picker component when on plasma desktop
Date: Mon, 11 May 2026 04:34:49 +0000
Message-ID: <149812.c4417620580@nixpkgs.nixlore.dev>
In-Reply-To: <149812@nixpkgs.nixlore.dev>
References: <149812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149812#issuecomment-4417620580
X-GitHub-Login: jqueuniet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also having this issue with the `basiliskii` package. The workaround of settings XDG_DATA_DIRS for the whole session solves it for now.
