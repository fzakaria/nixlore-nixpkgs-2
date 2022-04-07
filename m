From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.pycurl: disable failing tests, add SuperSandro2000 as maintainer
Date: Thu, 07 Apr 2022 06:41:45 +0000
Message-ID: <166335.c1091137156@nixpkgs.nixlore.dev>
In-Reply-To: <166335@nixpkgs.nixlore.dev>
References: <166335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166335#issuecomment-1091137156
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you use http://localhost:631 in the meantime?

i did disable the tests in a fork until the PR gets to master. i dont see any issues related to CUPS. The web interface, and also KDEs printer frontend in the system settings, work without issues on my side.


2nd edit: i am on `NIXOS/unstable`s eval on  b6966d911da89e5a7301aaef8b4f0a44c77e103c  

next edit: ofc with out this PR its not usable / its not working like andrevmatos mentioned as system is not buildable
