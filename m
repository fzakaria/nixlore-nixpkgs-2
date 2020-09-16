From: "theduke" <theduke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: package k3s-killall.sh script
Date: Wed, 16 Sep 2020 10:22:32 +0000
Message-ID: <98090.c693315275@nixpkgs.nixlore.dev>
In-Reply-To: <98090@nixpkgs.nixlore.dev>
References: <98090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98090#issuecomment-693315275
X-GitHub-Login: theduke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the scripts are created inside install.sh: https://github.com/rancher/k3s/blob/7ca50efb8b6c5218690e3f1a0a8df4b9843bb3e1/install.sh#L351
