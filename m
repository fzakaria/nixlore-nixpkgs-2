From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.httplib2: disable darwin incompatible test
Date: Fri, 18 Mar 2022 18:56:50 +0000
Message-ID: <164731.c1072709165@nixpkgs.nixlore.dev>
In-Reply-To: <164731@nixpkgs.nixlore.dev>
References: <164731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164731#issuecomment-1072709165
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as for the staging vs master. Since this was already broken on master, it wasn't really introducing any more rebuilds, as there was no successful builds to begin with.
