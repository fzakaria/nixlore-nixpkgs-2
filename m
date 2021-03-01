From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgxps: 0.3.1 -> 0.3.2
Date: Mon, 01 Mar 2021 13:24:38 +0000
Message-ID: <114750.r600725266@nixpkgs.nixlore.dev>
In-Reply-To: <114750@nixpkgs.nixlore.dev>
References: <114750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114750#pullrequestreview-600725266
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[changes](https://ftp.gnome.org/pub/GNOME/sources/libgxps/0.3/libgxps-0.3.2.news) look okay:

> libgxps 0.3.2 (16 February 2021)
> ================================
> 
> New features:
> 
> - Add support to wdp images on Windows using WIC API (Vittorio Vaselli)
> 
> Bug fixes:
> 
> - Fix a crash in tools when the surface is NULL on conversion end ([#3](https://gitlab.gnome.org/GNOME/libgxps/issues/3), Qiuhao Li)
> 
> Build:
> 
> - Improve dependency check on Windows (Chun-wei Fan)
> - Don't assume that cross builds can't generate gir (maxice8)
>

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
