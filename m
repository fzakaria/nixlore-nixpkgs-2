From: "shimunn" <shimunn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: snaps created with snapTools.makeSnap are broken if used with snapd >=2.36
Date: Sun, 20 Aug 2023 09:34:22 +0000
Message-ID: <100618.c1685238118@nixpkgs.nixlore.dev>
In-Reply-To: <100618@nixpkgs.nixlore.dev>
References: <100618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100618#issuecomment-1685238118
X-GitHub-Login: shimunn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to use something like [nix-user-chroot](https://github.com/lucabrunox/nix-user-chroot) like nix-bundle does to circumvent this problem?
