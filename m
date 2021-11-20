From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubecolor: init at 0.0.20
Date: Sat, 20 Nov 2021 16:52:28 +0000
Message-ID: <146742.c974678144@nixpkgs.nixlore.dev>
In-Reply-To: <146742@nixpkgs.nixlore.dev>
References: <146742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146742#issuecomment-974678144
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 146742` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- kubecolor

Doesn't print any output when running with any args probably because it can't connect to the daemon, but it builds
