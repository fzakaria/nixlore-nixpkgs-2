From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix python3Packages.jaxlibWithCuda
Date: Tue, 19 Apr 2022 20:46:45 +0000
Message-ID: <169279.c1103142700@nixpkgs.nixlore.dev>
In-Reply-To: <169279@nixpkgs.nixlore.dev>
References: <169279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169279#issuecomment-1103142700
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed, it's unfortunate that we live in a world where multiple versions of cudaPackages are a requirement to begin with. I tried poking around with a number of alternatives, but this was the only solution that I managed to get to work. But yeah... it's annoying. Maybe there is a possible fix and I just couldn't find it though?
