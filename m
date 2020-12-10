From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmake: patch namelink regression
Date: Thu, 10 Dec 2020 21:42:46 +0000
Message-ID: <106363.c742818624@nixpkgs.nixlore.dev>
In-Reply-To: <106363@nixpkgs.nixlore.dev>
References: <106363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106363#issuecomment-742818624
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fixes `gdcm` and `itk` (which vendors `gdcm`) which were affected similarly to #106329.
