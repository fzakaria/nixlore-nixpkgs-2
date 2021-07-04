From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gnomeExtensions: Some more cleanup
Date: Sun, 04 Jul 2021 23:38:35 +0000
Message-ID: <124315.c873686114@nixpkgs.nixlore.dev>
In-Reply-To: <124315@nixpkgs.nixlore.dev>
References: <124315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124315#issuecomment-873686114
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wucke13 This PR does not do any actual updates, see #126412 for the actual updates. As it only does refactoring, I'm kind of reluctant to backport it in the fear of breaking things (already happened not long ago). But on the other side it will probably be required or otherwise all extension updates on stable will have to be done manually & separately from unstable.
