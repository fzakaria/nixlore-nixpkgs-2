From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: explicitly specify build platform to avoid WSL autodetection shenanigans
Date: Sat, 15 Apr 2023 12:03:42 +0000
Message-ID: <226242.c1509750843@nixpkgs.nixlore.dev>
In-Reply-To: <226242@nixpkgs.nixlore.dev>
References: <226242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226242#issuecomment-1509750843
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's about 600 rebuilds most of which are just wrapping existing JAR files so should be fine for master.
