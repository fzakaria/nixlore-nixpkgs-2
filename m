From: "carosy24" <carosy24@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker image scanning issue
Date: Wed, 12 Jul 2023 04:22:03 +0000
Message-ID: <240509.c1631825776@nixpkgs.nixlore.dev>
In-Reply-To: <240509@nixpkgs.nixlore.dev>
References: <240509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240509#issuecomment-1631825776
X-GitHub-Login: carosy24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ksilp thank you for reply!
but i tried

Usage: skims scan [OPTIONS] CONFIG_PATH
Try 'skims scan --help' for help.
Error: Invalid value for 'CONFIG_PATH': File './fluid-config.yaml' does not exist.

--

Here's the folder path I use
I can put the yaml file inside the repository, or in the same path as the repository, and the result is the same.

CASA
 ㄴ dockerfile
 ㄴ repo
   ㄴ fluid-config.yaml
