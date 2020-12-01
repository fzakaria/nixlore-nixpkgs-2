From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes: misc fixes
Date: Tue, 01 Dec 2020 21:42:33 +0000
Message-ID: <105619.c736838811@nixpkgs.nixlore.dev>
In-Reply-To: <105619@nixpkgs.nixlore.dev>
References: <105619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105619#issuecomment-736838811
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-related question: Is there a reason we have [`mk-docker-opts.sh`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/cluster/kubernetes/mk-docker-opts.sh) checked in here instead of using the one that is included with [`flannel`](https://github.com/coreos/flannel/blob/master/dist/mk-docker-opts.sh)?
