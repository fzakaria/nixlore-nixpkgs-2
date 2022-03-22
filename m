From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: use log instead of echo, always print to stderr
Date: Tue, 22 Mar 2022 21:42:35 +0000
Message-ID: <165318.c1075672849@nixpkgs.nixlore.dev>
In-Reply-To: <165318@nixpkgs.nixlore.dev>
References: <165318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165318#issuecomment-1075672849
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like, this change isn’t really changing any policy, except for putting some more things to stderr, which can be argued was an oversight in the existing script.
