From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dotnet license
Date: Tue, 12 Mar 2024 12:48:02 +0000
Message-ID: <169427.c1991576600@nixpkgs.nixlore.dev>
In-Reply-To: <169427@nixpkgs.nixlore.dev>
References: <169427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169427#issuecomment-1991576600
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source build is in master now for .net 8 and .net 9 preview 1.  One problem is that they don't actually support source builds (yet) for each release, so we have 8.0.102 source and 8.0.201 binary :|.
