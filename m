From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.zigpy: 0.43.0 -> 0.44.1
Date: Fri, 01 Apr 2022 09:31:46 +0000
Message-ID: <166551.c1085678085@nixpkgs.nixlore.dev>
In-Reply-To: <166551@nixpkgs.nixlore.dev>
References: <166551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166551#issuecomment-1085678085
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ZHA component tests fail without zha-quirks/zha-device-handlers 0.0.68+. This should probably be held until next home-assistant release with all zigpy/* updates together.
