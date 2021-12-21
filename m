From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager-wait-online is not waiting for a connection to be ready
Date: Tue, 21 Dec 2021 20:19:29 +0000
Message-ID: <133063.c999068147@nixpkgs.nixlore.dev>
In-Reply-To: <133063@nixpkgs.nixlore.dev>
References: <133063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133063#issuecomment-999068147
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but that `nm-online -s -q` is not in nixpkgs, it is in the example script from Network Manager's.
Does  all the other Linux distros use `-s` too ?
