From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtksourceview5: 5.4.0 -> 5.4.1
Date: Fri, 22 Apr 2022 07:56:34 +0000
Message-ID: <169723.r949586070@nixpkgs.nixlore.dev>
In-Reply-To: <169723@nixpkgs.nixlore.dev>
References: <169723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169723#pullrequestreview-949586070
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

(https://ftp.gnome.org/pub/GNOME/sources/gtksourceview/5.4/gtksourceview-5.4.1.news)

> News in 5.4.1, 2022-04-21
> -------------------------
> 
>  * Improved styling for style scheme preview widgets
>  * Improved styling and positioning of completion windows
>  * Improved styling for various style schemes
>  * Unit test fixes
>  * Hover assistants will no longer be showed if no providers completed successfully to add widgets
>  * GtkSourceVimIMContext tries to handle various corner cases better with regards to reuse and being removed from an event controller or widget
>  * GtkSourceCompletionCell has improved fast-paths for resetting cells to empty state when already empty
>  * Improved sizing and placement of assistants including hover popovers, interactive tooltips, and completion windows
>  * The overview map has improved it's fallback styling
>  * The overview map will now properly update when the sourceview's right-margin-position changes
>  * Fixes to vala.lang for regex detection
>  * Translation updates

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
