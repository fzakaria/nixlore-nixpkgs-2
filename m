From: "kamronm" <kamronm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayback_machine_downloader: 2.2.1 -> 2.3.1
Date: Mon, 14 Feb 2022 07:15:25 +0000
Message-ID: <159947.c1038733702@nixpkgs.nixlore.dev>
In-Reply-To: <159947@nixpkgs.nixlore.dev>
References: <159947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159947#issuecomment-1038733702
X-GitHub-Login: kamronm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gemfile was updated to fix the following warning from bundler:

> [DEPRECATED] This Gemfile does not include an explicit global source. Not using an explicit global source may result in a different lockfile being generated depending on the gems you have installed locally before bundler is run. Instead, define a global source in your Gemfile like this: source "https://rubygems.org".
