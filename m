From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 85: mp3splt-2.6.2: 2 advisories [5.5]
Date: Sun, 27 Oct 2024 08:16:31 +0000
Message-ID: <90907.c2439903180@nixpkgs.nixlore.dev>
In-Reply-To: <90907@nixpkgs.nixlore.dev>
References: <90907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90907#issuecomment-2439903180
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has had no releases in 10 years, per [their homepage](https://mp3splt.sourceforge.net/mp3splt_page/home.php):

> News :
> 10-11-2014 : MP3 bit reservoir handling for gapless playback - versions 0.9.2 & 2.6.2 released ([changes](https://sourceforge.net/p/mp3splt/news/2014/11/versions-262-and-092-released-/)).

We should drop this package once the feature freeze is over.
