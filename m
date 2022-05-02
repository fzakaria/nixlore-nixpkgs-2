From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: command_not_found_handle needs to be rewritten for flakes
Date: Mon, 02 May 2022 19:01:50 +0000
Message-ID: <171054.c1115252395@nixpkgs.nixlore.dev>
In-Reply-To: <171054@nixpkgs.nixlore.dev>
References: <171054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171054#issuecomment-1115252395
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Side note:  
You can set [`programs.command-not-found.enable`](https://search.nixos.org/options?channel=unstable&show=programs.command-not-found.enable&from=0&size=50&sort=relevance&type=packages&query=command-not-found) to `false` to suppress the error messages until this is fixed.
