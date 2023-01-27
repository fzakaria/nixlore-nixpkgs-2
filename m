From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlroots: backport patch for free() of ununitialized
Date: Fri, 27 Jan 2023 09:36:34 +0000
Message-ID: <212298.c1406250977@nixpkgs.nixlore.dev>
In-Reply-To: <212298@nixpkgs.nixlore.dev>
References: <212298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212298#issuecomment-1406250977
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@B4dM4n Sorry for the inconvenience! Reverted.

@amjoseph-nixpkgs It looks like `wlroots` points to `wlroots_0_15`, so ofborg didn't catch the error. Could you please check if the patch has already been applied?
