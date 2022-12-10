From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: add a notice to the citation notice
Date: Sat, 10 Dec 2022 21:24:16 +0000
Message-ID: <182188.c1345387302@nixpkgs.nixlore.dev>
In-Reply-To: <182188@nixpkgs.nixlore.dev>
References: <182188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182188#issuecomment-1345387302
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @tomberek: bump

The PR still unilaterally adds the “will-cite”. We can expand the option to be applicable to the non-full variant as well. The option description seems to be the best place to add any commentary we may want to provide; but I hesitate to add such commentary or a patch as it starts to provide people with advice about their rights….. imagine there IS some jurisdiction in the world where the requirement is binding. I’d like to avoid taking on the role of interpreting legal issues. We package and patch to make things work.

If someone would like to maintain a fork that has different requirements and shows that their fork is worth including and will be maintained over time, that is another option.
