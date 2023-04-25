From: "lloeki" <lloeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qemu: vmnet networking needs elevated permissions on darwin
Date: Tue, 25 Apr 2023 07:23:09 +0000
Message-ID: <121903.c1521278410@nixpkgs.nixlore.dev>
In-Reply-To: <121903@nixpkgs.nixlore.dev>
References: <121903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121903#issuecomment-1521278410
X-GitHub-Login: lloeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If this accurately describes the overall state of things

Looks like so, HVF does appear to work now.

> then my only further suggestion is that, documentation-wise, either this issue should be marked fixed and a new one opened for those remaining improvements

That sounds like a very sensible move to me.

> It looks like the processes to gain this entitlement is... not straightforward [...] So my humble opinion would be to close this as an upstream issue.

Agreed, definitely _not_ straightforward. Also OK with that action, either with a separate issue left open (which might linger on for a while) or a documentation note somewhere?

Thanks for having taken a look into this!
