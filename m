From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rekor-cli, rekor-server: backport updates to resolve CVE-2023-30551
Date: Thu, 04 May 2023 13:36:50 +0000
Message-ID: <229844.c1534796056@nixpkgs.nixlore.dev>
In-Reply-To: <229844@nixpkgs.nixlore.dev>
References: <229844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229844#issuecomment-1534796056
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Anyway thanks, I will do some functional testing.
> 
> Amazing, thanks. At some point we should flesh out a nixos module & then we can add some nixos vm tests

For the server part it requires to first have Trillian modules, it's in my "want to do" list but I did not got the motivation to move forward on this.
