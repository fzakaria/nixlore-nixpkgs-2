From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc48: remove
Date: Thu, 21 Sep 2023 10:23:46 +0000
Message-ID: <256328.c1729287761@nixpkgs.nixlore.dev>
In-Reply-To: <256328@nixpkgs.nixlore.dev>
References: <256328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256328#issuecomment-1729287761
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The minimal bootstrap has it's own expression for gcc4.6, and I'd be surprised if there were plans to consolidate with the regular gcc expression (@emilytrau please correct me on that).

There are no plans to use the gcc expressions in minimal-bootstrap.
