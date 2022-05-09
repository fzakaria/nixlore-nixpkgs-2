From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] Fix broken CMake-generated pkg-config files
Date: Mon, 09 May 2022 11:32:07 +0000
Message-ID: <172150.c1120981632@nixpkgs.nixlore.dev>
In-Reply-To: <172150@nixpkgs.nixlore.dev>
References: <172150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172150#issuecomment-1120981632
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there even a way to view the list ofborg computed?

You can click on

> ofborg-eval — ^.^!

in the Github Actions list:

![image](https://user-images.githubusercontent.com/399535/167401300-65216f3c-f99a-4f95-8786-c15abc2d834a.png)

That brings up the changed paths: https://gist.github.com/GrahamcOfBorg/67f0505e1d8f9c25d56caa663fbb64ad
