From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.scalr: init at 1.0.4
Date: Tue, 21 Mar 2023 23:56:05 +0000
Message-ID: <222376.c1478739825@nixpkgs.nixlore.dev>
In-Reply-To: <222376@nixpkgs.nixlore.dev>
References: <222376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222376#issuecomment-1478739825
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it might even be better if we add a condition to the script to only update the ones with terraform.io as a substring of the homepage.
