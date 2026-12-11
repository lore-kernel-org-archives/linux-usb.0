Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008351;
	b=P0bO82F6nRicXWyc89s+aF8SLzvhE/EdCMCIkO1VxyFl8NHQffCwoXtk/IDWUQZ3fRT3
	 bjJ4f/sHjggs9KaFJifRrwx93n5QiLp2pLRApDnWDGfXYAeUisf1hFAZl4BD8GcSaFB6z
	 otIT+xK7sKgLWQHzK6b6jfrj0d+kut/uIf9kbGvz4bEh5d39F81+K9DHl3hn4VFdHvCYN
	 y2AclbLAoZhmLz0m82zRjLaVC27CPyXD4YuGOFeNGNCmTaSr20LR5KMeZH8sAA7hx1qvK
	 FKETDllTKbwuUAKSMMkT2Sy3qsTcHFqOGfUUUeQn0gY3ppLyrflOIt08QqTXjozXTbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008351;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=hD1gDWHYTOR9OPBfW+gW9eL1VW9Vy7vakEMCPmF0KdQ=;
	b=WrJXLhR1+LiQGJC6jwzdxXXnG/08AQCYtuIDE3Wa17Cgf3ODHDTD/AIFFJ6KsAVKHs3F
	 vycGoq1+ByQCVvmQAaK8H4tM7mFUoKypM7B1LOvwkVUIsA5C7bNBIXLKJMC2R73SX4PGv
	 HxFCQnUHdD8llehOfGiQAg3yB5B7f0pzZOXF24SJ6oC5vGlZkqlyMIfo3chT8uQayZg8e
	 FZbV5spv+Y14SfmihUAOZX+hPjm5sbNRF/JrizqYZ7LrUlM0xyTKFLvX94UBXN3amU2kN
	 M942U+6+bcbKyAPjdS2VnD5iUduMhVbmZNjXoOZuLiXuUaD6KYpqffdyxj3Ye/nvTwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mJM1Alet;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E559606A32F;
	Fri, 11 Dec 2026 16:59:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mJM1Alet
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE80B1F01564;
	Fri, 11 Dec 2026 16:59:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008350;
	bh=hD1gDWHYTOR9OPBfW+gW9eL1VW9Vy7vakEMCPmF0KdQ=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=mJM1Aletciv0DhdHr/R7hOjYYjj5moiYBa5Vs1p5tZkAvdGOg2M8wesKmvLllRYCQ
	 6mFtJGwIcOgi4TSbEVrGNfxw3NXouYIZmzAmw/K+t7cw99shq3t53W1eO3ejQFUxYc
	 WSdRZer7cJyIcqy+xaO5hVGlqziMRV947Ku3RAcfJHXRODbYtPnaihkbpajjEDf1xi
	 KKNZS9vN6g5Xb06Zn6kSyqcSRBtz2EzD6LfqJ7jArdgctlRnnsNr7HLQ7w++Jimu3k
	 Y7T58l2t2fJ0ASz4aI35Fr3+YxbPkRhVqY4NoJ8EPHty7DyMp1bUl19TSlkPvnLZ+5
	 47vMjM+TnM45w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3B39391B056;
	Fri, 11 Dec 2026 16:59:10 +0000 (UTC)
Subject: Re: [GIT PULL] USB driver fixes for 7.4-rc7
From: pr-tracker-bot@kernel.org
In-Reply-To: <axwZwB3U7cR7fsnL@kroah.com>
References: <axwZwB3U7cR7fsnL@kroah.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <axwZwB3U7cR7fsnL@kroah.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/usb.git tags/usb-7.4-rc7
X-PR-Tracked-Commit-Id: 31c91301ab1b102861bc7e7ee422d88fa246b483
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 3f761cd67111a493baad50186d4661134858afe9
Message-Id: <179700834949.812748.14983327544970890929.pr-tracker-bot@kernel.org>
Date: Fri, 11 Dec 2026 16:59:09 +0000
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Fri, 11 Dec 2026 16:41:52 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/usb.git tags/usb-7.4-rc7

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/3f761cd67111a493baad50186d4661134858afe9

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
