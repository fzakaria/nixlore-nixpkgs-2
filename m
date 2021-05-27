From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Thu, 27 May 2021 12:28:53 +0000
Message-ID: <124435.c849591006@nixpkgs.nixlore.dev>
In-Reply-To: <124435@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#issuecomment-849591006
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Added a well-known location to other matrix servers now that we federate via 443 (thanks @ashkitten )
* Lifted the test from dendrite, so actual account/room creation and message sending/receiving is being tested.
