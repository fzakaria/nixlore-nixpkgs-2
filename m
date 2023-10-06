From: "SayantanRC" <SayantanRC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postman cannot be downloaded from nixpkgs.
Date: Fri, 06 Oct 2023 10:50:31 +0000
Message-ID: <259147.c1750400903@nixpkgs.nixlore.dev>
In-Reply-To: <259147@nixpkgs.nixlore.dev>
References: <259147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259147#issuecomment-1750400903
X-GitHub-Login: SayantanRC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As confirmed [here](https://github.com/postmanlabs/postman-app-support/issues/12383#issuecomment-1750338961), there are no plans for them to re-upload older versions.

In case we have no way to cache the packages from NixOS, we will have to remove Postman from nixpkgs. Users will need to use flatpak.
