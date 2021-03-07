From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solc: 0.7.4 -> 0.8.2
Date: Sun, 07 Mar 2021 19:27:41 +0000
Message-ID: <115034.c792337556@nixpkgs.nixlore.dev>
In-Reply-To: <115034@nixpkgs.nixlore.dev>
References: <115034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115034#issuecomment-792337556
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is CVC being built with gccStdenv? If it is and still fails, can we disable CVC for Darwin and still have `solc` working just with fewer tests?
