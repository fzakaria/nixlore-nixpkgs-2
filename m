From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia unable to find compatible target in system image
Date: Thu, 12 Jan 2023 14:05:54 +0000
Message-ID: <208700.c1380404493@nixpkgs.nixlore.dev>
In-Reply-To: <208700@nixpkgs.nixlore.dev>
References: <208700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208700#issuecomment-1380404493
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may check the latest build status at:
https://hydra.nixos.org/job/nixos/release-22.11/nixpkgs.julia_18.x86_64-linux
And find installation instructions  by clicking the links to individual builds.
(It unfortunately failed last time due to the flakiness of tests, hope we get better luck with the newly merged 1.8.5 release)
