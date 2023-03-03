From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpa_supplicant: better compatibility with entreprise WiFi networks
Date: Fri, 03 Mar 2023 19:58:44 +0000
Message-ID: <219390.c1454059885@nixpkgs.nixlore.dev>
In-Reply-To: <219390@nixpkgs.nixlore.dev>
References: <219390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219390#issuecomment-1454059885
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> First of all please change the commit message, `wpa_supplicant: patch` isn't very helpful, the first line should be a brief summary.
> 
> Also, what's the rationale for this?

I changed the commit message, is it fine now?

The rationale is that I could not connect to my university network before this patch. I explained in more details in this issue https://github.com/NixOS/nixpkgs/issues/193646#issuecomment-1407312955, although the original issue is slightly different, and this PR does not fix that, rather it fixes the issues that I was facing.
