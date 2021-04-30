From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: palemoon: possible improvement
Date: Fri, 30 Apr 2021 07:54:43 +0000
Message-ID: <117369.c829915189@nixpkgs.nixlore.dev>
In-Reply-To: <117369@nixpkgs.nixlore.dev>
References: <117369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117369#issuecomment-829915189
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Fixed WebGL in #120930.
- Reduced package size in #120930. We're deleting the SDK files for now, but we should ask upstream if they are of any use to e.g. plugin developers.
