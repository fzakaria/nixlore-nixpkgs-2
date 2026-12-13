From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphest: run checkPhase
Date: Sun, 13 Dec 2026 12:22:27 +0000
Message-ID: <601816.c7672107061@nixpkgs.nixlore.dev>
In-Reply-To: <601816@nixpkgs.nixlore.dev>
References: <601816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601816#issuecomment-7672107061
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh sorry did not look carefully. The check you enabled is for the TypeScript part.

sorry, should've specified that better. yes, this runs the `checkPhase` using `yarn test`, i.e. the frontend's one. :)
