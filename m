From: "ashsystems" <ashsystems@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minecraft client no longer works on NixOS
Date: Tue, 20 Jun 2023 21:02:57 +0000
Message-ID: <179323.c1599495964@nixpkgs.nixlore.dev>
In-Reply-To: <179323@nixpkgs.nixlore.dev>
References: <179323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179323#issuecomment-1599495964
X-GitHub-Login: ashsystems
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > (also to me it looks like the only blocking issue here is the requirement of nixpkgs to have reliable builds, and not any technical issue (can someone clarify?))
> 
> Untrue, to the best of my knowledge; the requirement also includes basic functionality of the build working correctly (as is evident from [this PR template checkbox requirement](https://nixos.org/manual/nixpkgs/stable/#submitting-changes-tested-execution).

Sorry, I had meant that the reason no one had fixed the problem of the launcher crashing [because of an outdated launcher] was that mojang does not offer a way to download specific versions of the more recent launcher builds. (unless this was not what you meant, in which case ignore what i just said)

Either way, thank you for looking into this more on the nixpkgs side of things
