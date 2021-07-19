From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VSCode Javascript Debugger EACCESS Issue
Date: Mon, 19 Jul 2021 04:16:02 +0000
Message-ID: <130590.c882223231@nixpkgs.nixlore.dev>
In-Reply-To: <130590@nixpkgs.nixlore.dev>
References: <130590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130590#issuecomment-882223231
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this is something that's fixable if you want to change permissions of files in the Nix store.

Probably better to report upstream to not do duplicate copies or force overwrite the copy.
