Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797704432;
	b=wUu10CPR4OBqawK/bQEeNgWChHKh8+dN3lrLwQc5YmYqamTcffXVAgZrbmsOWY3iDYsC
	 z8WSAGsotAmvxz1ggAqJlQnU+jJNhC45Far93hXQcgOmoyTynsGMtJxukHZoFiirRgjAu
	 AbsM4jYLW6ihBEA5geFCH4FilwUHpjb3D1MMY+dBiIi5T4Ps0PGCQWcdYoNO5GuudIVaS
	 vvjHywDE0i14amMt90giV/hAvb43gC9nTQm51jex6NNrUWcgoCMNNla5NopBYxybwdfgW
	 humFGJ961nzQbACfLlAyuy8M2vC9BN+4vbGKRn4oO6aZxDUDo2XPqnyAltwgmg3MhXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704432;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Wc8WSs4fHuqefvtuaCJM0r0/93AWO33lLEFsYRh0Q44=;
	b=VREUvfX8a1/cZe20oTjkeX6me3xdT7oc9VKbdrKOS5ay6HL6u/cHT03mejGPWI7JJl2b
	 PXYOV53QNS1tyG9lA2c3D519LSDi0h+D7bCWJWha5uEMPtM3QmKKkMkvXloy0kZ4SDZna
	 LTZWaM5ZUd6zIIq7n5pUtQuKxYgZcrBjVCIWbc/Vpngjvt/ccfI1KRV6XROcXtm5EPYDM
	 CmkYEWCHNjAS3YCspeAqb+2n9S9UTCgt63ZQRqRIylHm20pN0qG4v4EoA/VHhT4QOZFTe
	 SEzMA+S2LOY3iyVGLk331iz5/G+UFwtcqIirBwZbgZEDjs2RYFuZ3tDbhHi0VH4OUXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QRnbMbgj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0970E606A32F
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 18:20:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QRnbMbgj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8352B1F000DA;
	Sat, 19 Dec 2026 18:20:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797704431;
	bh=Wc8WSs4fHuqefvtuaCJM0r0/93AWO33lLEFsYRh0Q44=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QRnbMbgj6M7PejJU8MzA8R7zzIMS97tY/lcrxgbEXjFAQh5QGwWc1PcHtR7huBUQW
	 S2kfKASoefdY0rdMVsmtPLdvRTXPhdtlkcLbOAyCLO53ZfyMujg2w4DAyu60TjFO4B
	 q0LHlz5cGtm/1WYweQbevTcWR6uPAW2cvnfG28Yed8rI7aRJ5Ug8mety84k4Jh8f23
	 nnoVTsh7Sr6KqMHASdi0CHUibhv08k8vJfKRObM+LXBsD4uDe34/oVMoYyl06kt+S7
	 tG0ATR5kS9lzpGt88f0kmX2Bv9FAuXDWDXSwNY9nVy9ArfeDA7j5kR+rXWZGzA4Jfp
	 DMn5QHX22a/Fg==
Message-ID: <sashiko-outbox-279761@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: f_eem: don't sleep from the echo-command
 allocations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vineet Thakran" <vineet789thakran@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261219181408.349083-1-vineet789thakran@gmail.com>
References: <20261219181408.349083-1-vineet789thakran@gmail.com>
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
Date: Sat, 19 Dec 2026 18:20:31 +0000

> eem_unwrap() handles an EEM echo command by allocating a request
> buffer and a completion context with GFP_KERNEL, then queuing the
> echo response. It is called from rx_complete(), which the OUT
> endpoint's completion handler calls under dev->lock taken with
> spin_lock_irqsave(), so both allocations run with IRQs disabled, and
> on dummy_hcd also from the hrtimer softirq.
>=20
> A host that sends an EEM echo command therefore reaches a GFP_KERNEL
> allocation with IRQs off. Every other allocation in this function is
> already GFP_ATOMIC: usb_ep_alloc_request() for the same req, and
> usb_ep_queue() for the same transfer. Use GFP_ATOMIC for the two that
> were missed.
>=20
> Fixes: 4249d6fbc10f ("usb: gadget: eem: fix echo command packet response =
issue")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219181408.3490=
83-1-vineet789thakran@gmail.com?part=3D1
