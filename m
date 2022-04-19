From: "lxwntr" <lxwntr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] sdrangel: 6.18.1 -> 6.20.3
Date: Tue, 19 Apr 2022 15:54:33 +0000
Message-ID: <169078.c1102819583@nixpkgs.nixlore.dev>
In-Reply-To: <169078@nixpkgs.nixlore.dev>
References: <169078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169078#issuecomment-1102819583
X-GitHub-Login: lxwntr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbraud Thank you. I've added myself as a maintainer and rebased all recent changes. Of course I would also be happy with shared maintainership.

Meanwhile I've done more testing: DAB and DSD are stable and working, APT is working with a short sample recording, but I have problems getting the SigMF file sink to produce anything but empty files. I will continue testing but might stash SigMF support for later.
