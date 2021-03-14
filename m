From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calls: 0.2.0 -> 0.3.1, callaudiod: 0.0.4 -> 0.1.0
Date: Sun, 14 Mar 2021 02:57:30 +0000
Message-ID: <114879.c798823806@nixpkgs.nixlore.dev>
In-Reply-To: <114879@nixpkgs.nixlore.dev>
References: <114879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114879#issuecomment-798823806
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll fix the extra dependencies soon. I added a few extra after misinterpreting the checkPhase error. I don't think either cmake or ~~vala~~ glib is needed, but I have to confirm.
