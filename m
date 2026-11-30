Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035230;
	b=AHIRqBfT+E9S2p6q2ruOl6y+xcocGCBL4dzfE840ihVXwYee7SjLJN/wlCEHKHw7jcCZ
	 rBjF3cM1ohMwgi39oqfigErTq3jgDWJk2J+8vijJUlXdLzKOYbd8Zo5/bCFnwn/LDsGps
	 rasnBhaohfq7oHxPEQyuGiTmvmg7/5bCXSeIabQcz5pG0/lh8gQ6hyoHl641+y5z0/TWp
	 IPc+Bc/BrCo9hSn7iVLj7GqbEVCTn/PL0J7m4FhS4XK2MoZDF6acJFhznRX9F786BZNIZ
	 ychcB/Jl27deYdSjitXXnJTXs78SgyYxRRv73Hw51CrJ159aWC60+uIbFQMSRIbZaVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035230;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=fEQtl9l2+bWOj1ibLn8udo6A0pvsjLGXOaQoX5/D5xs=;
	b=zSj67cFrjiXpTZV2nQPCtvSMAk0arPMOJjvf95BTzhLqSPGh+f6ACtw/uxV1tYr5ukcO
	 ExeiI0a1PSjfCANbq6xw59VsV9DQkEOGsg56xDmE3CMUCVjHfPQuCb3QCSy/QDoKXomjz
	 xve4QRn8tuC23aMcUfhV44TxqPlsqmqPQkTOUgMzWAqwosLODV5LuERgN2WP2c63gBngT
	 26CBM7KyjSi61JURDZB288HKh3sElvJBsSi+fe+QDPFd96ZNk/Itqf3ID5Z+0R/kbM/Bs
	 0e5r4sNrXYEpsb16N8GTfc/IfyXBVB8+jmOZCH6/mbJYEP68aU3+nc2SGPShMOIBKgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BK0OxLFY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D418B606A31C
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 10:40:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BK0OxLFY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26B341F0089B;
	Mon, 30 Nov 2026 10:40:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796035230;
	bh=fEQtl9l2+bWOj1ibLn8udo6A0pvsjLGXOaQoX5/D5xs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BK0OxLFY7J3aq828ROua8n7QWFd4sV69FYk3NyN6diJKxzwj/2J6TlVvXFIRY8Y0q
	 CuvC486fxF5GAzeZweNxKuawZ9WmvjBXIjRtREo0vuL4CMOjTpClUTn/Or2npJp1sy
	 Ss6gX0HRpP4uUI/0QRfojTZnDcn116Cj8UtcQBLcZ/iGPe31n8fqrrAAWPvDc6PsRx
	 5r3w7FSVLIsIJJDfgirkE2C7KGFVMwX89dREeG9vWprE09TUfEIunPleXjuJfpRt1J
	 XxAOWHFyTikhdttU9VGD/zYxHR1q3KBFDwV8+FVcuiwlB3dsjXtow+ztVeLxbLBy7g
	 JgAoVOlg4Rlzg==
Message-ID: <sashiko-outbox-240874@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: xhci: drop xhci->lock around pm_runtime calls in
 test mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ziheng Wei" <zihengw03@163.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261130103455.1384163-1-zihengw03@163.com>
References: <20261130103455.1384163-1-zihengw03@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 10:40:29 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

> xhci_enter_test_mode() calls pm_runtime_forbid() and xhci_exit_test_mode()
> calls pm_runtime_allow() while holding the IRQ-safe spinlock xhci->lock.
> Both runtime PM helpers take dev->power.lock with spin_lock_irq() and
> unconditionally re-enable hard IRQs (and may sleep if the controller is
> not irq-safe), triggering lockdep HARDIRQ-ON-W warnings and potential
> deadlock.
>=20
> Drop and reacquire xhci->lock around pm_runtime_forbid() and
> pm_runtime_allow(), matching the existing lock-drop pattern in
> xhci_enter_test_mode().
>=20
> Found by LLM-assisted static analysis; the xhci_enter_test_mode()
> HARDIRQ-ON-W lockdep warning was reproduced in QEMU with PROVE_LOCKING
> and the fix was compile-tested on x86_64.
>=20
> Fixes: 0f1d832ed1fb ("usb: xhci: Add port test modes support for usb2.")
> Signed-off-by: Ziheng Wei <zihengw03@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130103455.1384=
163-1-zihengw03@163.com?part=3D1
