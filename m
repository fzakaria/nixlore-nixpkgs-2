From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_6: init at 6.0
Date: Wed, 22 Mar 2023 18:27:11 +0000
Message-ID: <222549.r1353229154@nixpkgs.nixlore.dev>
In-Reply-To: <222549@nixpkgs.nixlore.dev>
References: <222549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222549#pullrequestreview-1353229154
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In its current form, this needs to go to staging.

I think the changes to ffmpeg_4 and ffmpeg_5 should be a separate commit though and this one should be focused on introducing ffmpeg_6, which does not require staging.
