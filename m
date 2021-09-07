From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Tue, 07 Sep 2021 15:00:10 +0000
Message-ID: <135477.c914380226@nixpkgs.nixlore.dev>
In-Reply-To: <135477@nixpkgs.nixlore.dev>
References: <135477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135477#issuecomment-914380226
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/matrix-org/synapse/blob/v1.41.1/synapse/python_dependencies.py#L52

Then this should be taken to the upstream. <s>Also I'm pretty sure matrix-synapse built on python-unstable.</s> Nope, didn't.

Synapse should be fixed with an override IMO.
