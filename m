From: "InternetUnexplorer" <InternetUnexplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blender 2.93: broken compilation
Date: Sat, 03 Jul 2021 08:57:06 +0000
Message-ID: <129092.c873372897@nixpkgs.nixlore.dev>
In-Reply-To: <129092@nixpkgs.nixlore.dev>
References: <129092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129092#issuecomment-873372897
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this will be fixed in #128997. Unfortunately, it targets staging and so it might take a while to reach the unstable channel.

In the meantime, Blender builds fine at commit https://github.com/NixOS/nixpkgs/commit/9959bb87e828206c365d87fee72ff740a4a89dcc :)
