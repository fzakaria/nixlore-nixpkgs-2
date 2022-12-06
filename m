From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman: confusing reference to podman-mac-helper
Date: Tue, 06 Dec 2022 23:45:31 +0000
Message-ID: <204874.c1340165957@nixpkgs.nixlore.dev>
In-Reply-To: <204874@nixpkgs.nixlore.dev>
References: <204874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204874#issuecomment-1340165957
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this one feels like it is in a different class.

Yeah, that's fair. If it's just removing those couple of lines I guess we can live with that.

> what would be your proposed upstream fix ... 

I did have a couple of ideas but can't find were I kept note of them. 

TBH after upstream started publishing `.pkg` installers and the `podman-desktop` app I didn't really have much hope that they'd be willing to accommodate us. Also means anything we do to hack/patch around it is that much more fraught.
