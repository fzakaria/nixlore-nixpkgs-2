From: "mnuccioarpae" <mnuccioarpae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to open VSCode
Date: Wed, 11 May 2022 07:12:15 +0000
Message-ID: <172450.c1123267721@nixpkgs.nixlore.dev>
In-Reply-To: <172450@nixpkgs.nixlore.dev>
References: <172450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172450#issuecomment-1123267721
X-GitHub-Login: mnuccioarpae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue, but it works with:

    code --enable-features=UseOzonePlatform --ozone-platform=wayland
