From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: 2022.20221227 -> 2022-final
Date: Tue, 21 Mar 2023 18:32:50 +0000
Message-ID: <222258.c1478400706@nixpkgs.nixlore.dev>
In-Reply-To: <222258@nixpkgs.nixlore.dev>
References: <222258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222258#issuecomment-1478400706
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The versions should be correct, but it appears that ftp.math.utah.edu hasn't fully synced yet (2 days after the directory appeared on the primary tug server). It will probably work soon, all the other mirrors listed on https://www.tug.org/historic/ have the snapshot. If it turns out that ftp.math.utah.edu doesn't sync, we might want to switch to (or add) another mirror.
