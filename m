From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox-{beta,devedition}-unwrapped: init at 112.0b6
Date: Fri, 24 Mar 2023 12:58:25 +0000
Message-ID: <222701.c1482757203@nixpkgs.nixlore.dev>
In-Reply-To: <222701@nixpkgs.nixlore.dev>
References: <222701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222701#issuecomment-1482757203
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The attribute name need to be `firefox-beta-unwrapped` and `firefox-devedition-unwrapped`, because that is where the passthru tests are also attached. Please update the commits and keep that in mind.

Also, 112.0b6 is out.
