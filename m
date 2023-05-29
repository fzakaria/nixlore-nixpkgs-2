From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet package fetching experience
Date: Mon, 29 May 2023 11:10:30 +0000
Message-ID: <179136.c1566985266@nixpkgs.nixlore.dev>
In-Reply-To: <179136@nixpkgs.nixlore.dev>
References: <179136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179136#issuecomment-1566985266
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, thats the shortest way to get the fetch-deps script, if the package isn't part of nixpkgs.

If you have any ideas how to update the manual to make it more clear @ppom0 , go for it. The dotnet related stuff is in https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/dotnet.section.md. After documentation updates we can close this issue.
