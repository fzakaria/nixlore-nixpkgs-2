From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calc: specify license
Date: Mon, 22 Feb 2021 16:13:47 +0000
Message-ID: <113992.c783488046@nixpkgs.nixlore.dev>
In-Reply-To: <113992@nixpkgs.nixlore.dev>
References: <113992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113992#issuecomment-783488046
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can conditional the license on the bool. Eg: https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/logstash/6.x.nix#L51
