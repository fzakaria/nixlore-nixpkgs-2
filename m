From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ciscomobilityexpress: init at 0.3.9
Date: Thu, 17 Dec 2020 15:40:40 +0000
Message-ID: <107095.r554726334@nixpkgs.nixlore.dev>
In-Reply-To: <107095@nixpkgs.nixlore.dev>
References: <107095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107095#pullrequestreview-554726334
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks, LGTM.

One nit: The component-packages update is a change to the home-assistant package, and should therefore be in a separate commit `home-assistant: update component-packages`.
