From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gvfs: 1.46.1 -> 1.46.2
Date: Sat, 30 Jan 2021 15:32:41 +0000
Message-ID: <111265.r579765585@nixpkgs.nixlore.dev>
In-Reply-To: <111265@nixpkgs.nixlore.dev>
References: <111265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111265#pullrequestreview-579765585
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[Changes](https://ftp.gnome.org/pub/GNOME/sources/gvfs/1.46/gvfs-1.46.2.news) look okay:

> Major changes in 1.46.2
> =======================
> * ftp: Prevent source file removal in case of transfer failure
> * trash: Explicitly cancel file monitor to prevent deadlock
> * smb: Set fast content type independently of other attributes
> * smb: Report progress when move operation is done
> * google: Set the display name for the root folder also
> * Translation updates
>

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
