From: "gray-heron" <gray-heron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cantools: init at 38.0.2
Date: Sat, 05 Aug 2023 13:21:52 +0000
Message-ID: <232392.c1666505084@nixpkgs.nixlore.dev>
In-Reply-To: <232392@nixpkgs.nixlore.dev>
References: <232392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232392#issuecomment-1666505084
X-GitHub-Login: gray-heron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we need to run all the tests of cantools and textparser when building the packages?

I'm not sure what is the common practice, but I see tests are being run for some other Python packages. 


> I wasn't able to plot data with matplotlib, does it work on your end?

Good catch. Fixed.
