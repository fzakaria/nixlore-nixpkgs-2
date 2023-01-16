From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtool: drop unused auto* dependencies
Date: Mon, 16 Jan 2023 20:27:36 +0000
Message-ID: <210118.c1384522651@nixpkgs.nixlore.dev>
In-Reply-To: <210118@nixpkgs.nixlore.dev>
References: <210118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210118#issuecomment-1384522651
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh.. sorry. You are right. The build process still includes help2man in my version. I jumped at this because I saw it being removed here. I have to investigate more than to know why it reports that it is not available in my case.
