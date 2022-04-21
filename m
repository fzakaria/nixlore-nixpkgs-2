From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Steam native remove
Date: Thu, 21 Apr 2022 19:06:59 +0000
Message-ID: <161997.c1105649496@nixpkgs.nixlore.dev>
In-Reply-To: <161997@nixpkgs.nixlore.dev>
References: <161997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161997#issuecomment-1105649496
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @Atemu, we should probably have a solution which isn't steam specific.

Actually, we should probably refactor the steamfhs.nix to use the generic solution + the steam specific options
