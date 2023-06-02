From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst-plugins-bad: remove opencv to improve build time
Date: Fri, 02 Jun 2023 00:38:13 +0000
Message-ID: <235481.c1572962717@nixpkgs.nixlore.dev>
In-Reply-To: <235481@nixpkgs.nixlore.dev>
References: <235481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235481#issuecomment-1572962717
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it turns out that something needs the opencv plugin, do we add a `enableOpencv` option, make a `gst-plugins-opencv` package, or something else?
