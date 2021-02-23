From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp: Factor out version specific attrs
Date: Tue, 23 Feb 2021 01:26:07 +0000
Message-ID: <113796.c783798574@nixpkgs.nixlore.dev>
In-Reply-To: <113796@nixpkgs.nixlore.dev>
References: <113796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113796#issuecomment-783798574
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I get rid of the older version of `abseil-cpp` (`20200225`) that's not being used in Nixpkgs anymore?

Yes please. Please pay attention to keep the fit history clean and remove all traces of it if it was introduced with this PR.
