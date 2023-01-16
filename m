From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix expose forAllSystems
Date: Mon, 16 Jan 2023 20:35:28 +0000
Message-ID: <208020.c1384527756@nixpkgs.nixlore.dev>
In-Reply-To: <208020@nixpkgs.nixlore.dev>
References: <208020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208020#issuecomment-1384527756
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I never actually thought we shouldn't, and just followed what I perceived as an existing convention, agreeing with what @edolstra essentially argued today that using experimental features in examples will lead to confusion and churn.

By all means we should have a section that acknowledges experimental features and the extent to which Nixpkgs supports them. If there is much more than that, we should possibly set up a convention to mark functions as relying on experimental features.
