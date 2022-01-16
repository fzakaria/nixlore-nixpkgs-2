From: "thblt" <thblt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-multiple-choice: add OpenOfficeOODoc perl module as dependency
Date: Sun, 16 Jan 2022 09:56:33 +0000
Message-ID: <155116.r853653629@nixpkgs.nixlore.dev>
In-Reply-To: <155116@nixpkgs.nixlore.dev>
References: <155116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155116#pullrequestreview-853653629
X-GitHub-Login: thblt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

XMLTwig seems to be a dependency of the OpenOfficeOODoc perl package, and should probably be pulled from there instead? (I may be wrong, I don't know the Perl packaging system)
