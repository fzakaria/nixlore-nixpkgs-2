From: "rbvermaa" <rbvermaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Too many old Julia versions, 1.5 is not packaged, and all versions fail in tests
Date: Thu, 16 Jul 2020 08:53:28 +0000
Message-ID: <91930.c659261479@nixpkgs.nixlore.dev>
In-Reply-To: <91930@nixpkgs.nixlore.dev>
References: <91930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91930#issuecomment-659261479
X-GitHub-Login: rbvermaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar I ran with sandbox enabled, and the expression I linked with works for me. So I think it is fine to just add curl to the deps, as with the full tarball, it isn't actually used.
