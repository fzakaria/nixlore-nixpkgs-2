From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gstreamermm: mark broken
Date: Sat, 24 Sep 2022 13:12:38 +0000
Message-ID: <192767.c1256965719@nixpkgs.nixlore.dev>
In-Reply-To: <192767@nixpkgs.nixlore.dev>
References: <192767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192767#issuecomment-1256965719
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From the [homepage](https://gstreamer.freedesktop.org/bindings/cplusplus.html):
> 
> > The GStreamer API C++ bindings are based on gtkmm. They are currently not actively developed and won't compile with the latest GStreamer and glibmm versions.

I'm out of context. I just wanted to mark package as broken because it is showing up in downstream build results.
If you have a solution in mind (which seems you do), feel free to make a PR for that (and can add myself as reviewer). In the **meanwhile**, I'd prefer to have package as marked as broken.
