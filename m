From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go, buildGoModule, buildGoPackage: default to 1.21
Date: Sun, 01 Oct 2023 02:22:56 +0000
Message-ID: <254878.c1741928683@nixpkgs.nixlore.dev>
In-Reply-To: <254878@nixpkgs.nixlore.dev>
References: <254878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254878#issuecomment-1741928683
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I'll merge this to staging and start pinning stuff on master.

I haven't done any pinning yet as I've been a bit sick but seems like a lot of the failed builds were spurious as they are now succeeding on staging-next, I might just wait and pin the stuff that doesn't build on hydra.
