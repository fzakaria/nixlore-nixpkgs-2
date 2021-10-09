From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoneminder: 1.34.22 -> 1.36.8
Date: Sat, 09 Oct 2021 02:20:17 +0000
Message-ID: <141011.c939207229@nixpkgs.nixlore.dev>
In-Reply-To: <141011@nixpkgs.nixlore.dev>
References: <141011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141011#issuecomment-939207229
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm The one I've had my eye on for using with the pinecube is: https://github.com/scottlamb/moonfire-nvr  I can't say its unequivocally better, but definitely more modern and more focused on saving streams of pre-encoded video.  Once we get hardware accelerated encoding on the pinecube, I really want to use this to make a NixOS-based "CCTV in a box" module that could support a bunch of netbooting pinecubes streaming video back to a NixOS machine. :smile:
