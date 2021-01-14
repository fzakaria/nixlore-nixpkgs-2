From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] kdeApplications: Use latest qt515 by default
Date: Thu, 14 Jan 2021 09:10:16 +0000
Message-ID: <101369.c760056818@nixpkgs.nixlore.dev>
In-Reply-To: <101369@nixpkgs.nixlore.dev>
References: <101369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101369#issuecomment-760056818
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At first glance this looks to me as backported successfully in https://github.com/NixOS/nixpkgs/pull/102347.
Will remove the `needs: port to stable` then. Feel free to readd it if there is something missing.
