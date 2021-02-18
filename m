From: "kylesferrazza" <kylesferrazza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] todoist: move to official electron app
Date: Thu, 18 Feb 2021 15:58:34 +0000
Message-ID: <113544.c781446169@nixpkgs.nixlore.dev>
In-Reply-To: <113544@nixpkgs.nixlore.dev>
References: <113544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113544#issuecomment-781446169
X-GitHub-Login: kylesferrazza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran `file` on the icon png in the `0x0` directory. It was 512x512. Moving it to the `512x512`  directory seemed to fix the icon showing up in an app launcher.
