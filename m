From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python.pkgs.grpcio is broken in latest master
Date: Sun, 13 Sep 2020 22:27:20 +0000
Message-ID: <97811.c691734238@nixpkgs.nixlore.dev>
In-Reply-To: <97811@nixpkgs.nixlore.dev>
References: <97811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97811#issuecomment-691734238
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This error seems to be present since  #97623 (more specifically 4051e867ba04cf4c1bccf0a2da5553cde2645821), so 849f26d61cb4fcacb74de3c4d907688b85624f4f is probably mostly unrelated to it.
