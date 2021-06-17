From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pango: 1.48.4 -> 1.48.5
Date: Thu, 17 Jun 2021 14:18:57 +0000
Message-ID: <127215.r686372260@nixpkgs.nixlore.dev>
In-Reply-To: <127215@nixpkgs.nixlore.dev>
References: <127215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127215#pullrequestreview-686372260
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[Changes](https://ftp.gnome.org/pub/GNOME/sources/pango/1.48/pango-1.48.5.news) look okay:

> Overview of changes in 1.48.5
> =============================
> - Only initialize fontconfig once
> - Add missing deprecation notices
> - Add some missing apis to the markup docs
> - Speed up Emoji classification
> - win32: Fix msvc build
> - Fix hangs and memory leaks
> - Don't insert hyphens at word boundaries
> - Handle empty lines better
> - Avoid width fluctuations with ellipsized text
> - Add a utility to show text segmentation
> 

Thank you.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
