From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Maintainers: please don't push directly to master/release branches
Date: Mon, 19 Apr 2021 12:10:08 +0000
Message-ID: <118661.c822417483@nixpkgs.nixlore.dev>
In-Reply-To: <118661@nixpkgs.nixlore.dev>
References: <118661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118661#issuecomment-822417483
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not opposed to this, but I'm curious who "we" is here, and how this decision was arrived at. It sounds very authoritative for a change whose RFC was closed.

RFCs are not really mandatory for improving the process as per https://github.com/NixOS/rfcs#when-this-process-is-followed

As for "we": this has been discussed a lot of times and at the volume of nixpkgs committers we're not at 100% agreement (which isn't even possible) and there's no other agreed way to reach a consensus currently.

This issue is open for anyone to comment if they disagree with the practice, but we're kind of stuck: there's no process to accept change of process while the current workflow requires major changes.

I'd prefer we avoid perfectionism by only adding a warning to drive communication here for those that did push directly. Note that they are still allowed to push.

If there's wording that sounds less authoritative, feel free to suggest it :)
