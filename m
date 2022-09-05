From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bcc: 0.24.0 -> 0.25.0; bpftrace: 0.15.0 -> 0.16.0
Date: Mon, 05 Sep 2022 06:19:41 +0000
Message-ID: <189078.c1236580386@nixpkgs.nixlore.dev>
In-Reply-To: <189078@nixpkgs.nixlore.dev>
References: <189078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189078#issuecomment-1236580386
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So should we wait a bit with the upgrade? Looks like https://github.com/iovisor/gobpf/pull/311 might have chance of being merged soon.

Yeah, this isn't in any real hurry -- after looking there really isn't much to do that isn't either already done or horrible, so I've subscribed to both this and the oci-seccomp-bpf-hook issues and will update this when either have moved.


There doesn't seem to be any "on hold" kind of label, if I missed it feel free to add it :)

(and I'll remove the fetchpatch input as pointed out by @SuperSandro2000 with the hook fix)
