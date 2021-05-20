From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clementine: fetchpatch to fix execution on wayland; some cleanup
Date: Thu, 20 May 2021 12:34:02 +0000
Message-ID: <121493.c845066761@nixpkgs.nixlore.dev>
In-Reply-To: <121493@nixpkgs.nixlore.dev>
References: <121493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121493#issuecomment-845066761
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just mentioning it in a comment as i don't think anyone gets notified of commit and title changes

this now uses the RC1 plus the wayland fix commit

plus the cleanup i had previously (i confirmed the missing config stuff is still looked for)
