From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: pin distro==1.5.0 to fix build
Date: Tue, 19 Apr 2022 13:18:54 +0000
Message-ID: <169203.c1102641597@nixpkgs.nixlore.dev>
In-Reply-To: <169203@nixpkgs.nixlore.dev>
References: <169203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169203#issuecomment-1102641597
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have experience with conan but in general version pins in the python ecosystem are to be taken with big grains of salt. They are notorious for being overly strict for no reason. You should give it a try next time. Also conan is a bit out of date. The current version is 1.47.0, we are on 1.43.1.
