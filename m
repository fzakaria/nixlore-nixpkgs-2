From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncplay: fix client tls support
Date: Sun, 18 Jun 2023 00:59:35 +0000
Message-ID: <238076.rc1233168531@nixpkgs.nixlore.dev>
In-Reply-To: <238076.patch.aefce34bc550@nixpkgs.nixlore.dev>
References: <238076@nixpkgs.nixlore.dev> <238076.patch.aefce34bc550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238076#discussion_r1233168531
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/syncplay/trusted_certificates.patch b/pkgs/applications/networking/syncplay/trusted_certificates.patch
> @@ -0,0 +1,12 @@
> +diff --git a/syncplay/client.py b/syncplay/client.py

Is this patch upstreamable?
