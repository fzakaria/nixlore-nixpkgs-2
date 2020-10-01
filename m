From: "rileyinman" <rileyinman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add all Iosevka build plans, including Aile, Etoile, and Sparkle
Date: Thu, 01 Oct 2020 19:41:59 +0000
Message-ID: <98489.r500663205@nixpkgs.nixlore.dev>
In-Reply-To: <98489@nixpkgs.nixlore.dev>
References: <98489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98489#pullrequestreview-500663205
X-GitHub-Login: rileyinman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm not sure how I feel about this. On the one hand other repos (like the AUR) put all the variants at the top level, but on the other hand we might be able to do it in a more organized way. I'm not actually sure how this would be done though, your idea about generating automatically from the build plans could work. Maybe it's something that could be done in the new update script for the package?
