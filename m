From: "eikooc" <eikooc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PANGO - Some fonts don't work on nixos 22.11
Date: Sat, 10 Jun 2023 16:51:07 +0000
Message-ID: <229585.c1585732879@nixpkgs.nixlore.dev>
In-Reply-To: <229585@nixpkgs.nixlore.dev>
References: <229585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229585#issuecomment-1585732879
X-GitHub-Login: eikooc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is `fc-cache -fr` needed when installing the system from scratch should be deterministic? Maybe that command should be run somewhere in my config that I don't know about?
