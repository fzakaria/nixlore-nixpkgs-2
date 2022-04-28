From: "alexshpilkin" <alexshpilkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pfstools: fix build of pfsglview with newer cmake
Date: Thu, 28 Apr 2022 03:45:43 +0000
Message-ID: <167238.c1111711840@nixpkgs.nixlore.dev>
In-Reply-To: <167238@nixpkgs.nixlore.dev>
References: <167238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167238#issuecomment-1111711840
X-GitHub-Login: alexshpilkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out somebody else filed [an upstream bug][1] for this in January. (I missed this initially.) The patch there is a bit different, and I don’t understand CMake nearly well enough to tell what the functional difference is.

[1]: https://sourceforge.net/p/pfstools/bugs/53/
