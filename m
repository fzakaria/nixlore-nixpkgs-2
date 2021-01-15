From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] envoy: init at 1.16.2
Date: Fri, 15 Jan 2021 13:11:09 +0000
Message-ID: <108741.c760933452@nixpkgs.nixlore.dev>
In-Reply-To: <108741@nixpkgs.nixlore.dev>
References: <108741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108741#issuecomment-760933452
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm unconvinced by those build failures:

@ofborg build bazel-remote python37Packages.edward python37Packages.tensorflow python37Packages.tflearn python38Packages.edward python38Packages.tensorflow python38Packages.tflearn
