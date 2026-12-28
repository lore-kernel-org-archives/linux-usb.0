Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798486360;
	b=hi4QHEYik8RdBS9oSA6tL+dQe99o2LagpajAGG5lp3OuBSUrbAf9AV7ZEcAbnN/92tI+
	 wMcnRu0DPE5Va5oJoxKz9un3KrkUi8nYq45Q7SPMI10kS91WRF8D2ObnZbLfWK3yrvzM0
	 q0ry6YbfNoW6kQt0MECPMcUS/FGWykb2C9gMNlUBy0ncnYmTkkAKggdbL4n1ZGlz2cPoK
	 CukFow6agu1yeJV10sFqiRUnGsMaJPtSyEIY4ZiGMdWBnVJg/T0nLi51K0mvOrgopY5qj
	 XX+8rKpWETDjQzBlrBYsxzZOeNzaDaWOS4w1flJaufAWoMWhuIQcTrapQ1HWSy9Zddw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486360;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=6HAP2HtNTsyVQSIUiAur+YyTjFBU39hazKId6ONI3zo=;
	b=1uW/HnLyeXndx89aFhaicdOZ0ObIh/jZ9NV+bmYXc5hPYEB1+4m4vvk5WA0H7CEVnaPV
	 qz8wddaxba60ASvW13+v3IZioFTwg06mn1gC+YzhlG/w0SltlAVPdfhfBqk1xhUz4mWZG
	 XySzfwEOVtcilH65qtrvqV9sh6Ti39ygkP3uYWJk4zU2oCzs0NBdLJo3Chz/Sb/H9BSQe
	 SRoVqGFFHZEa6pNeF9+UirX1eHOpKAS06H8Bh2Cb2Z7jbTL7KDK3FJ5Umwv7VmQHlfkYL
	 VW5K1tSp8EB+iyYJ1rO4jwfKvksW40FZB14pphCW0CtSlWlI1twnlY16FVaRoD6UzFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HAejph8N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B18606A69A;
	Mon, 28 Dec 2026 19:32:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HAejph8N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 843041F000DA;
	Mon, 28 Dec 2026 19:32:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798486360;
	bh=6HAP2HtNTsyVQSIUiAur+YyTjFBU39hazKId6ONI3zo=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=HAejph8N/XfvtGPxg4BXB5L+Ni3M2Gdq5tm9lv4iRQtQvZKo1WkGKguGEPlbJN0od
	 9oqqnDU0v6HCqkcAP+x9iqH5dgQYoJ0CeZCEqCZ134gC06GkxKrFrouP3iTy6KYPyn
	 Jy4tUj7+R+/SX4N1AXYJySmB2OJD9I3hw7ah/17lgBlwwMAWEYtPBG57TUSLWIhKeN
	 1rptx4fWZSXbAOsrlEPkSrZZPPr3lZhjZIhj7hSSg4dWvN5plgDbMIvbJhGQ9r5iTi
	 j/DucCaH8hB0q/mBd6iWpwpBJRUmsjr+BpGaDh7RtPxlroyyjr8DBS+P7xXYoAfUmm
	 aja+NZxHCkKeg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 79ACF3931060;
	Mon, 28 Dec 2026 19:32:40 +0000 (UTC)
Subject: Re: [GIT PULL] USB/thunderbolt driver updates for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <azJjrTkZsC-gsciS@kroah.com>
References: <azJjrTkZsC-gsciS@kroah.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <azJjrTkZsC-gsciS@kroah.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/usb.git tags/usb-7.5-rc1
X-PR-Tracked-Commit-Id: 190437dbf86ed6ae20b8d57d45f9c559c49abfe9
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 8561eff870a7fdd00d8b29d410dcc2ec6ec08221
Message-Id: <179848635928.1943044.114134019056468718.pr-tracker-bot@kernel.org>
Date: Mon, 28 Dec 2026 19:32:39 +0000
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

The pull request you sent on Mon, 28 Dec 2026 14:27:09 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/usb.git tags/usb-7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/8561eff870a7fdd00d8b29d410dcc2ec6ec08221

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
