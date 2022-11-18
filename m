From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] gpxsee: 11.6 -> 11.8
Date: Fri, 18 Nov 2022 10:02:48 +0000
Message-ID: <201440.c1319785976@nixpkgs.nixlore.dev>
In-Reply-To: <201440@nixpkgs.nixlore.dev>
References: <201440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201440#issuecomment-1319785976
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

preConfigure blows up with qt6, but just for my understanding, how can you tell that the translations are gone? Do you set the language via the LANG env var?

FYI, the qt6 issue is separate and I’ll open an issue for that.
