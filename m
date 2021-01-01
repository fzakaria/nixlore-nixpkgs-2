From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmh: fix static build
Date: Fri, 01 Jan 2021 11:29:32 +0000
Message-ID: <105923.c753304824@nixpkgs.nixlore.dev>
In-Reply-To: <105923@nixpkgs.nixlore.dev>
References: <105923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105923#issuecomment-753304824
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, switched to use cc.targetPrefix to get rid of conditionals. @veprbl
