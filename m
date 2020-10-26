From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [20.09] treewide: mark broken for 20.09
Date: Mon, 26 Oct 2020 22:35:25 +0000
Message-ID: <101736.c716861077@nixpkgs.nixlore.dev>
In-Reply-To: <101736@nixpkgs.nixlore.dev>
References: <101736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101736#issuecomment-716861077
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jonringer Yes. But people can still contribute fixes to unbreak things. Be sure to comment there as well.

Of course, but it would be weird to have the ZHF item open indefinitely. I'll just change the original post to mention that the backport commit may need to remove "broken = true;"
