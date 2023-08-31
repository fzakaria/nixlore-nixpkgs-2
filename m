From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] spdlog: 1.11.0 -> 1.12.0
Date: Thu, 31 Aug 2023 10:48:23 +0000
Message-ID: <250435.c1700806228@nixpkgs.nixlore.dev>
In-Reply-To: <250435@nixpkgs.nixlore.dev>
References: <250435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250435#issuecomment-1700806228
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the build failures, only irods is caused by this bump, the others seem to be unrelated failing tests. Fixing irods seems to be rather involved, and a bump and some cleanup would be very helpful. @bzizou would be available to help with that?
