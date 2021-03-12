From: "jflanglois" <jflanglois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-chrome: add optional libva and vulkan support
Date: Fri, 12 Mar 2021 17:24:46 +0000
Message-ID: <116007.c797638519@nixpkgs.nixlore.dev>
In-Reply-To: <116007@nixpkgs.nixlore.dev>
References: <116007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116007#issuecomment-797638519
X-GitHub-Login: jflanglois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

General question: Are people ok with enabling this by default? Or should it default to false with maybe a `google-chrome-full` in the top level? I'm asking because I'd also like to add vulkan supprt and don't want to bloat the package if these are generally unused by users.
