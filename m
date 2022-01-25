From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Improvements to qgis and grass packaging, introduce qgis-ltr derivation (revised)
Date: Tue, 25 Jan 2022 20:11:03 +0000
Message-ID: <156747.c1021566272@nixpkgs.nixlore.dev>
In-Reply-To: <156747@nixpkgs.nixlore.dev>
References: <156747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156747#issuecomment-1021566272
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

other than that, diff LGTM

the git history could use some squashing of fixup commits. I think there's around 8 logical actions done, there should be a commit for each:

```
the 3 bumps
wrapping of 2 packages
enabling of more use cases
```
