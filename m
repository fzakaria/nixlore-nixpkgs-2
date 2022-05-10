From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keepassxc 2.6.6 doesn't build on darwin
Date: Tue, 10 May 2022 14:37:56 +0000
Message-ID: <172165.c1122484740@nixpkgs.nixlore.dev>
In-Reply-To: <172165@nixpkgs.nixlore.dev>
References: <172165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172165#issuecomment-1122484740
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does keepassxc depend on Qt? We're stuck on an older Qt because of the SDK version for x86_64-darwin. I think keepassxc may require a newer SDK.
