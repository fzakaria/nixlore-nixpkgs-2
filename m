From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: Shrink closure by disabling zfs by default
Date: Sat, 21 Nov 2020 17:13:55 +0000
Message-ID: <104490.c731607177@nixpkgs.nixlore.dev>
In-Reply-To: <104490@nixpkgs.nixlore.dev>
References: <104490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104490#issuecomment-731607177
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann Is relying on /run a good idea? I doubt this will work on non-NixOS systems
