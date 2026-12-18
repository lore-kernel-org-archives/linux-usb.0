Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579359;
	b=obAVMbXfsqBE75d6YHQk+nhV69qDS0OW20lcRJV1hL+LzprRe2N9gfbd7zXeMCAtqJJL
	 NpE9/rcOLG9EtpsvWJ9YHEsCz5kygm9BjAVQKGMf3Pu56jsLcG4C7ax9X+OmPm+ix2NHh
	 3ENelhkENrowdu2QwgmgoK9ld+Q62CCaFiueEiJyLvTREs+saqDY62hmSxrUa1691CcXf
	 tkt+gvjJxFypk/sQVRm8tLekudiFyAIpD173ISUke4D0inyeLpTDVy8b1Z+OCQdAZJUQb
	 ST5hKdi+ypOQWs/zT33nxksTZfvOEM1eGHS0SelED9EuhKyXaNGPJUjMwTkuMY8i5rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579359;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=f7dL4I9YNoiv88tvEz02WQvZ0JDLMyBGNPymEL+Dyr0=;
	b=05Y7w9sf6TanIt8mpyqFPEv375pkIIHj6CAjPf0RpF77f0x6gBX4/PDhxrs6SLbqSCY4
	 FY0ZRAiS7jpg95MhKLgI1MphJkt5gkcB2ZLsTjSnXIou0DRjjjOHLSN8qBEvzBUL6PBsX
	 gvuWkecWL8TKRuj7s96ONNO9Ph5IYi4II9yuGYRiU0O2meHGxEx7VJ4kfGXd3aBEtghCr
	 eRiXxhCI+E3CvU49CjOPBh7xaJeLfpbCXqJn0ub4ZYL2xa8+nFaRdr6piCJWe3beeZVUB
	 Oqlgv6jgPWOSxVQozvRTF7hzWHPBAVuL+99VUvfxEW8OXReEH766/Ydi+YdmBBrElCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hwwjQf4W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E5B8606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 07:35:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hwwjQf4W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B5F81F000D9;
	Fri, 18 Dec 2026 07:35:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797579358;
	bh=f7dL4I9YNoiv88tvEz02WQvZ0JDLMyBGNPymEL+Dyr0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hwwjQf4WuAc9K11LFcLsebSVLK59C0VrhQ7d65pWgOH/XbvkDVx3UA4YrRiUXRjvx
	 dfxecf4Hj6xISA/iIlWPhdDpb7GvHzjPmk2NPSD0ixO5EOmaofs13+lGUgSWk53pkT
	 W+7xtshnWCQJeJaahuLwN08CRF0Te8sqg7E2CCP68FYKq2UAG/6STwAuPoY6rzlv9W
	 L4yJoGT+ofs7nwiPOUiVPSnsZkpilI/VAjnkA0liCZuVdsZrvPjhYv54PDjJkaIid5
	 AmXpCsrOMesG6c8cpYeZsOTwX42elkKyqdpAa6tenCp8Na3iVgKcs+tTkFT7cvIVHW
	 2ZqAycSIMOM2w==
Message-ID: <sashiko-outbox-276924@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: f_ncm: use hrtimer_start() to restart TX
 timer
Reply-To: sashiko-reviews@lists.linux.dev
To: "William A. Kennington III" <william@wkennington.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218072731.3477427-1-william@wkennington.com>
References: <20261218072731.3477427-1-william@wkennington.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 07:35:58 +0000

> ncm_tx_timeout() invokes ndo_start_xmit(NULL, netdev) without holding
> u_ether's locks. eth_start_xmit() checks list_empty(&dev->tx_reqs) under
> dev->req_lock and returns NETDEV_TX_BUSY when the freelist is empty. Befo=
re
> ncm_tx_timeout() reaches hrtimer_forward_now(), a request can complete and
> another CPU can enter dev->wrap() (ncm_wrap_ntb()) under dev->lock and arm
> ncm->task_timer via hrtimer_start().
>=20
> Calling hrtimer_forward_now() on an already-queued timer triggers
> WARN_ON(timer->is_queued) in hrtimer_forward().
>=20
> Rearm ncm->task_timer with hrtimer_start(data, TX_TIMEOUT_NSECS,
> HRTIMER_MODE_REL_SOFT), matching hrtimer_setup() and ncm_wrap_ntb(), and
> return HRTIMER_NORESTART instead. __run_hrtimer() drops cpu_base->lock
> before calling the callback and permits concurrent hrtimer_start(), which
> serializes on cpu_base->lock and safely updates an already-queued timer.
>=20
> Fixes: 78585f90feb3 ("usb: gadget: f_ncm: restart the TX timer if the TX =
freelist is empty")
> Signed-off-by: William A. Kennington III <william@wkennington.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218072731.3477=
427-1-william@wkennington.com?part=3D1
