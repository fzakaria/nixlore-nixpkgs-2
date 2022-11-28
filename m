From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cpython: drop python 3.5/3.6 logic, patches, packages
Date: Mon, 28 Nov 2022 13:07:27 +0000
Message-ID: <203385.c1329061412@nixpkgs.nixlore.dev>
In-Reply-To: <203385@nixpkgs.nixlore.dev>
References: <203385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203385#issuecomment-1329061412
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably also a good time to drop
-  <del>`functools32`,</del> backport to 2.7
- <del>`enum34`,</del> backport to 2.7
- `backports_ssl_match_hostname`
