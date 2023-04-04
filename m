From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-desktop: fix opening orca screen reader settings from kde systemsettings and kcmshell5 in kcm_access kcm
Date: Tue, 04 Apr 2023 22:57:06 +0000
Message-ID: <219498.c1496700625@nixpkgs.nixlore.dev>
In-Reply-To: <219498@nixpkgs.nixlore.dev>
References: <219498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219498#issuecomment-1496700625
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not just add it to the wrapper instead? We already have one, you might as well remove the indirection.
