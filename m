From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kaldi fails to build on master
Date: Fri, 24 Sep 2021 08:12:09 +0000
Message-ID: <138597.c926434703@nixpkgs.nixlore.dev>
In-Reply-To: <138597@nixpkgs.nixlore.dev>
References: <138597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138597#issuecomment-926434703
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an error when calling `git rev-parse HEAD`.
We should fix git wrapper.
