From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: indilib: ZWO and QHY cameras aren't recognised
Date: Wed, 25 Oct 2023 17:35:36 +0000
Message-ID: <176838.c1779748339@nixpkgs.nixlore.dev>
In-Reply-To: <176838@nixpkgs.nixlore.dev>
References: <176838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176838#issuecomment-1779748339
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a Qhy camera and it works with #258667 You'll need to add indi-full to services.udev.packages to make sure the rules are used in the system.

good to know...though I made a PR for the QHY SDK : https://github.com/NixOS/nixpkgs/pull/254714
