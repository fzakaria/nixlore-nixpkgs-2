From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ArchiSteamFarm: 4.3.1.0 -> 5.1.5.3, use buildDotnetModule
Date: Wed, 03 Nov 2021 13:25:23 +0000
Message-ID: <144424.c959069898@nixpkgs.nixlore.dev>
In-Reply-To: <144424@nixpkgs.nixlore.dev>
References: <144424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144424#issuecomment-959069898
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed to build and run on my machine, great work!


One question though, would it be possible to add an update script? ASF updates rater often, and it does not have a maintainer. Upstream is very hostile towards people using outdated versions of asf.
 
I'd be open to writing it, but I'm not sure how you generate the nuget sources file
