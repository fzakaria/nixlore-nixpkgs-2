From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] kde-applications: 19.12.3 -> 20.04.1
Date: Mon, 13 Jul 2020 16:37:59 +0000
Message-ID: <91571.c657665218@nixpkgs.nixlore.dev>
In-Reply-To: <91571@nixpkgs.nixlore.dev>
References: <91571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91571#issuecomment-657665218
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the patches for `kcmutils` which were causing that build to fail. (The offending patch was no longer needed.) I pushed the changes to the branch.
