From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Mycroft
Date: Wed, 02 Mar 2022 10:47:43 +0000
Message-ID: <161596.c1056782508@nixpkgs.nixlore.dev>
In-Reply-To: <161596@nixpkgs.nixlore.dev>
References: <161596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161596#issuecomment-1056782508
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The license of the files at https://github.com/MycroftAI/precise-data/tree/dist is unclear. Lots of shared libraries and other binaries in there, looking how to build this from source.

https://github.com/MycroftAI/mycroft-precise/blob/dev/requirements.txt#L38

Well, that may well be impossible for us to package.
