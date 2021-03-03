From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Remove google_default_client_{id,secret}
Date: Wed, 03 Mar 2021 13:44:43 +0000
Message-ID: <114977.c789723902@nixpkgs.nixlore.dev>
In-Reply-To: <114977@nixpkgs.nixlore.dev>
References: <114977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114977#issuecomment-789723902
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://archlinux.org/news/chromium-losing-sync-support-in-early-march/:
> We know for sure that data syncing will stop working (passwords, bookmarks, etc.). Other features such as geolocation or enhanced spell check might continue to function for a bit longer. Extensions integrating with Google Drive might misbehave and LibreOffice will lose access to documents stored there.

It also mentions this:
> Other distros such as openSUSE and Fedora have already removed the soon-to-be-limited API keys from their Chromium 88 packages.
