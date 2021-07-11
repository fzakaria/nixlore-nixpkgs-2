From: "cidkidnix" <cidkidnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Gnome: Add appstream refresh so new apps are picked up
Date: Sun, 11 Jul 2021 22:22:16 +0000
Message-ID: <129907.c877869718@nixpkgs.nixlore.dev>
In-Reply-To: <129907@nixpkgs.nixlore.dev>
References: <129907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129907#issuecomment-877869718
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe yes, but I'm also somewhat sure this is how gnome expects it to be done normally (eg. Arch, Fedora, and Ubuntu update appstream metadata on application install).

EDIT: Also this way it doesn't fail to find new icons
