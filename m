From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trash doesn't work in Atom, Nemo, Nautilus
Date: Fri, 25 Jun 2021 01:49:50 +0000
Message-ID: <128026.c868134184@nixpkgs.nixlore.dev>
In-Reply-To: <128026@nixpkgs.nixlore.dev>
References: <128026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128026#issuecomment-868134184
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you declared `programs.sway.wrapperFeatures.gtk = true;`?
