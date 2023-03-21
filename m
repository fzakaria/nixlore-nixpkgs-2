From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: Adjust Go tags to dynamically link against sqlite
Date: Tue, 21 Mar 2023 14:07:39 +0000
Message-ID: <222339.c1477902492@nixpkgs.nixlore.dev>
In-Reply-To: <222339@nixpkgs.nixlore.dev>
References: <222339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222339#issuecomment-1477902492
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Care to test K3s for Darwin?
> > 
> > 
> > It doesn't build on darwin.
> 
> I asked in the hope that can be fixed?

Upstream proposes to [build inside a Linux VM](https://github.com/k3s-io/k3s/blob/master/BUILDING.md#macos-considerations) on macOS, so no.
