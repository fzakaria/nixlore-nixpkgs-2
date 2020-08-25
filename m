From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: pending-{set,clear}
Date: Tue, 25 Aug 2020 06:56:37 +0000
Message-ID: <96056.rc476218584@nixpkgs.nixlore.dev>
In-Reply-To: <96056.rc476217871@nixpkgs.nixlore.dev>
References: <96056@nixpkgs.nixlore.dev> <96056.rc476217871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96056#discussion_r476218584
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/pending-clear.yml b/.github/workflows/pending-clear.yml
> @@ -0,0 +1,30 @@
> +name: "clear pending status"

Deleting a status doesn't seem to be possible.
