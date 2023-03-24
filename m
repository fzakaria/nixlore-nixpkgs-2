From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: psautohint-2.4.0 broken on x86_64
Date: Fri, 24 Mar 2023 00:37:22 +0000
Message-ID: <213854.c1482092772@nixpkgs.nixlore.dev>
In-Reply-To: <213854@nixpkgs.nixlore.dev>
References: <213854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213854#issuecomment-1482092772
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please provide a minimal reproducer for the issue – I won't dig through that massive repo trying to figure out what interactions of what parts may or may not cause an issue. You haven't even mentioned what platform this happens on (I assumed x86_64-linux same as the original issue for now).

For what it's worth in the last week no platform has exhibited a build failure for psautohint in nixpkgs, so you can just try updating your channel.
