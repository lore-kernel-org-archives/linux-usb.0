Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798819000;
	b=tqiGpQiJ4QsUck2sY6ygDGsqkQamXFcIvZu5u/lY4sqAn4vLf9FF+dGQdHDOLHDf9u8B
	 lVB+NZLQjfxweZeYRxYgroNQU3/iG4GX8jvbPWvKwYT9J07JzL7s8YDAtf/pNG6VaHUYa
	 s2g7QP+dWe9kuWETFKasxKDXO5LfHZWZcXz1U09IAM0UoKg4psu7aIq1/jMhtRFkmhAgR
	 2/FNfTdEqISu9iuA7hos+cwx066rR3o6Lykk+EnNoPjkIeXKJgBEvxPI76z042Pslf5ZP
	 I05yUw73AbzdV+hGsdDdASCdVSb7GAyHwhbNYmbzIEqu1+lWwskToq/ZbDpUNNaztYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798819000;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2WXkMP4hPAeiheZX3CeqSmCs2ZkObN77rnl2fsQvTvE=;
	b=cKlvhwS5ovRcnKOcQ7UfaT8KiVq128jKZ1dLHBXoLIgaICOhH0JZbsws3jyFn3le2mls
	 U+hpvC93+jOdFQpvMXe5veJo2syGHt1n2bC7x66Bb+pmLk9fqD2pFKFcoJVAUs5wsYPrS
	 gJxO836vpyXmAcBIoipb6vdunBj1fCYveHbE5M11Mt21LmmiwM2mse22YsCPvh5WJQFLP
	 u2UgNWxnx0xebd/kzp8g+tKhiLeYeoZInmELGfdtGaJmhNC751Br1+9cDTwBgWVPnaCxK
	 6YHvBIf1062hhMRCSkbLjHS+GLL7q40oa7cu2DG/sohihyMyHXLlYfLDI0/CX+pbseA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iYjsRxCb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6A5A606A31F
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 15:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iYjsRxCb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BB5A1F000CA;
	Fri,  1 Jan 2027 15:56:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798818999;
	bh=2WXkMP4hPAeiheZX3CeqSmCs2ZkObN77rnl2fsQvTvE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iYjsRxCbK9azr8xlNEJfWkdk+WNU4i6T89GrsJ9+L1ZrXbDHLdCG6vBqhkj9M7PLj
	 hf/+uQcu/pUtHKzY/gvNQ7T1BagIsic22nMUnJ1SSC1Pwxp9cQ3T26fm0bbudNxrmb
	 nTbqf4RywCiKAdEZQMohPRq3SRV40uI5pXPM7CDZGh5jdmbocD4dDLx8amwlfBuq43
	 oB1pbdwNaxPbIeb4YQIc6iCQrwECLM92fevWKrUrG3NwNlYaFLpsbfu5rqcA7gUE+N
	 ukl6SmXFuIyJ3BKKagqrXD/23UPi7I1Yh8JPXbQe/el4+vcS/m0Q444NhIjkMkDqWI
	 EILriu8C3pMEA==
Message-ID: <sashiko-outbox-294835@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] USB: core: add smp_mb__after_atomic() in
 usb_hcd_submit_urb()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yang Wang" <wangyang25@otcaix.iscas.ac.cn>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179881814723.715276.8723031187317976496@otcaix.iscas.ac.cn>
References: <179881814723.715276.8723031187317976496@otcaix.iscas.ac.cn>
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
Date: Fri, 01 Jan 2027 15:56:39 +0000

> usb_hcd_submit_urb() increments urb->use_count with a relaxed
> atomic_inc() and omits smp_mb__after_atomic() before
> usb_hcd_link_urb_to_ep() checks atomic_read(&urb->reject) under
> spin_lock(&hcd_urb_list_lock). On ARM64 and RISC-V with queued
> spinlocks, spin_lock() is acquire-only, so the increment of
> urb->use_count can reorder past the load of urb->reject. Root-hub
> submissions and zero-length/PIO transfers also skip map_urb_for_dma().
>=20
> usb_poison_urb() and usb_kill_urb() both execute
> atomic_inc(&urb->reject); smp_mb__after_atomic();, unlink under the
> separate hcd_urb_unlink_lock, and check atomic_read(&urb->use_count) =3D=
=3D
> 0 on wait_event()'s fast path. Without the matching barrier after
> atomic_inc(&urb->use_count), either call can observe use_count =3D=3D 0 a=
nd
> return while the URB is still linked and active, breaking its
> idle-on-return contract and risking UAF.
>=20
> Add smp_mb__after_atomic() immediately after atomic_inc(&urb->use_count)
> in usb_hcd_submit_urb(), matching the existing barriers on the submit
> error path, __usb_hcd_giveback_urb(), usb_kill_urb(), and
> usb_poison_urb().
>=20
> Fixes: 9a9bf406df3c ("USB: separate out endpoint queue management and DMA=
 mapping routines")
> Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179881814723.715276=
.8723031187317976496@otcaix.iscas.ac.cn?part=3D1
