Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047487;
	b=0xzfc6wl8qTSgQE7z9bY1V5XDmAC4F/rafJZ+8m1Qo4B+TuDn57RfLo98ycZqae/vRf1
	 C5x/qbLQF+DUO9bZik0TCXa/9wFrYwb7+4nlCCzGgLHRTnuLgdE2HBEyDC3bIJlLjkjHN
	 V3hfEqoCkiFwUpgVfTeilaxXpF0goUS5vtiWtK31xY1xw8bcjHBHn7sfA75aT+xaKWnKf
	 3ty0JnS5z5oDlqcCCSLWjRtgzK9k87HaOWHbPZ0Pinp4jqXnoq8R0JHIyRWy8VbayGd2A
	 THuI9pD/mKd8z8qrztYkCdD1AIxrft4+r9G8TH877b18Jh46cslMa8uQa2YABnXZ8vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047487;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=1jTuzAISl9aioL733sTXnoD3MAM4qBVVjHrP/RbXPOQ=;
	b=RpRZu4dxag0itdv7ROqJPrHEu3dqvSn9fDVLYP1KIZWRtzbzu/5zUzDQgk7LYmv6r3C4
	 Y3g1UUvXsY2LOsH8TI+mnrWVdizTLNsg+SuQPF0GoPOBJ8Pm/nKtSsUeUx8Aor3GjhkX8
	 9FwPkGZ0091vJEsTHNaRRKCh7nfLlz6WJHA7/rmi1EDOjzLmg50IyYGMKen4pIeLGg2AB
	 1LG16VoM1A2m0gWx20l8F0zQUiflIH/Gxzt458Y3HCuabPahE0Ug44D4gU8t4gU88Iyyu
	 WUyHCy9rYoJrin+1IzpabPoxcuVN+07vnXTMAN9Reb0cT+eOkOxu0PdaFa5ORqe5hfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=orWd3Fko;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9255606A32D
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 14:04:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=orWd3Fko
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85CFB1F00919;
	Mon, 30 Nov 2026 14:04:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796047487;
	bh=1jTuzAISl9aioL733sTXnoD3MAM4qBVVjHrP/RbXPOQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=orWd3FkoQA2gc2CHEU3pDF14gS5U+ZPukNdwxpjFVTXvFOQhX/7ffI0jN+bcbTjcC
	 GeuLoVRsq2rZnSymv7idSMKl0f8h3aGvrMRKRzLTwChSyQR124V/whik21v1kFgDNE
	 EmGfvZJ3NM5tPOq+YpKFCW/MupfuWD9YiYe9UWrKxW0wIrZOMVtyqTvHa9zxS7MKla
	 wqvvf6CyloM09YonVBVvBa9yjQNDBovzUJFABGqKSGTVISJIgWVvCvQeViHIjGptuo
	 S4fc+9vhsiFjXUg+fLBjxSq4zUPqFHS8bP3SLF3FG01zxo0mRM4Xn2eI+4SuVoYynL
	 Mu4b0A1Vkg7Xg==
Message-ID: <sashiko-outbox-241351@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 00/12] Add initial support for Qualcomm Halliday and
 Samsung Galaxy XR
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stanislav Aleksandrov" <lightofmysoul@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 14:04:47 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 12-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-halliday-d=
ts-v4-0-8bd36ef89b74@gmail.com
