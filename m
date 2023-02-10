From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages: bump default 5.15 -> 6.1
Date: Fri, 10 Feb 2023 10:32:03 +0000
Message-ID: <215313.c1425587318@nixpkgs.nixlore.dev>
In-Reply-To: <215313@nixpkgs.nixlore.dev>
References: <215313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215313#issuecomment-1425587318
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think you need to keep fixing the docs conflict several times a day. It can be done when merging or shortly before (even by the merger).

Ok understood.
The way documentation is generated has changed within the lifetime of this PR (https://github.com/NixOS/nixpkgs/pull/215324) so I removed the produced xml.

I will leave it as is now :)
