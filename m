From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colima: 0.5.0 -> 0.5.2
Date: Thu, 29 Dec 2022 20:50:14 +0000
Message-ID: <208094.c1367578409@nixpkgs.nixlore.dev>
In-Reply-To: <208094@nixpkgs.nixlore.dev>
References: <208094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208094#issuecomment-1367578409
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pecigonzalo Thank you for the info. I quickly scanned the [release notes of colima v0.5.0](https://github.com/abiosoft/colima/releases/tag/v0.5.0) and found:

> Support for virtiofs volumes (requires macOS 13 and Lima v0.14.0).

So let's head over to https://github.com/NixOS/nixpkgs/pull/206285 review it and bring it to master.
