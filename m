From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powershell: Add keyutils
Date: Fri, 09 Jul 2021 03:45:16 +0000
Message-ID: <129631.c876890496@nixpkgs.nixlore.dev>
In-Reply-To: <129631@nixpkgs.nixlore.dev>
References: <129631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129631#issuecomment-876890496
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't part of the powershell core, so it probably should be up to the user to override and add this if its needed by another module. Maybe at some point modules can be packaged from source to get their required dependencies. Closing for now at least.
