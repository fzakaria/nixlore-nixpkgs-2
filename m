From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IOKit lacks `IOHIDCheckAccess` and associated enum members
Date: Thu, 20 Apr 2023 20:28:00 +0000
Message-ID: <227318.c1516905244@nixpkgs.nixlore.dev>
In-Reply-To: <227318@nixpkgs.nixlore.dev>
References: <227318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227318#issuecomment-1516905244
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lilyinstarlight helped over Discord - apparently it's `darwin.apple_sdk_11_0.frameworks.IOKit` which is different from `darwin.apple_sdk_11_0.IOKit`.

Weird.
