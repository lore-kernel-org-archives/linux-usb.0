Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922846;
	b=Knz9vfHgwZd17Nojqen8nXHSCgCjzUH4HDHLnYIinerxjZ50BLK+WqTXk7hOGUenmBQw
	 HWu2SHlDJtuASDN00xUOgTph4vxE/RGGvJ4CgZPViTzoY1J43aL9A6V1217Cy3TPKs17c
	 B4ERdTgyGLGHWDimxtXLfa0b1/Y1NXRjEqevpr4858DD0wnKIFXg2IupjqeZYh0scJibv
	 PLGhf3/mTfHm4MvHdiQmGMyLolnG+4Vf64vio+ARmSdjErhji3LU4gHf5Xfnu7laYMlUt
	 uzARAZdrZtSXI9ArneR9gqmjRJjihFDpuE6vsaIZ+6M+Q8VivsDOAyY1/xsn7wD6pOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922846;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Y6oZD9WSRWWNc8wEg0ALh/bj1J8Rl28jjxi8CGfXcHQ=;
	b=cakjlU5LlieVMmzFGWYQl2mrKXTC34G3a1oHZPsSdmuET/YVMbLDAlkoOv9F1zA4mtN4
	 JJBKRt8tOPrQeCHoODeURJTNLWp9YV+O/8KuwmasuXgRUxC2MnmOY2PxqwldNbes81Vv+
	 NzULqJk8HWiAX9b+ep7Y2ABkMDAwg9xzbyeHRgeTDoTO5q2cNC8xk5bN1CftsoYUulevo
	 p2gvXcB11/mAjpKO0+uJ5bTvfrCqvMKSe1txMVMWKqLQDHc66Iq8fGzw1GFbX8F3SP4hV
	 HfJyDA8ZwNxjxVAlGQ79TvkkruUG3y02/TQkRNupENoYi4hLvDaBzfCCZmo2TFYopog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="S/dTio0x";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E20EF606A31A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 07:00:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S/dTio0x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61A061F000D9;
	Tue, 22 Dec 2026 07:00:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797922845;
	bh=Y6oZD9WSRWWNc8wEg0ALh/bj1J8Rl28jjxi8CGfXcHQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S/dTio0xGbfdg10bO7FXvkzZTQvBtjg7K0ltjjGH8niVvfJ3+6SubQQkQgY90/Tfr
	 X6BpO2wwOpc4XO5uG1lmjfe3xrQY1NX+8b87fx7lx8UtX2bGwAjeenzAwK064yfggl
	 AZi5qzwnUMM25L1c0DxLikJWsHy2R4NWsdH8pyCSWImwiUG83hpgO4s6sKxhsS+hqh
	 YCo6iHmkI9zL60tSRGuQeM3kVV0MddemdWZEmww/8dMZncCfY/ov2vRBJOz1Sx3sbn
	 mXjNZq9PcIxfAW/zrCDJFySlbxJVLkePnB3u58fGfAK7mJCt/5B1u9s9yQ5qWaRL7A
	 qtMygSZW4XgVQ==
Message-ID: <sashiko-outbox-283905@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: dwc2: take hsotg->lock around
 dwc2_gadget_exit_clock_gating()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Keqin Zhang" <2024302183046@whu.edu.cn>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179792201517.243262.12138865342699440840@whu.edu.cn>
References: <179792201517.243262.12138865342699440840@whu.edu.cn>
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
Date: Tue, 22 Dec 2026 07:00:45 +0000

> dwc2_gadget_exit_clock_gating() invokes call_gadget(hsotg, resume),
> which expects hsotg->lock to be held and performs spin_unlock(&hsotg->loc=
k)
> followed by spin_lock(&hsotg->lock).  Unlike dwc2_hsotg_udc_stop() and
> the interrupt/DRD callers, dwc2_driver_remove() and
> _dwc2_hcd_urb_enqueue() call dwc2_gadget_exit_clock_gating() without
> holding hsotg->lock.
>=20
> When a gadget driver with a ->resume callback is bound, calling
> dwc2_gadget_exit_clock_gating() unlocked corrupts the spinlock state and
> returns with hsotg->lock held.  In dwc2_driver_remove(), the subsequent
> call to dwc2_hcd_remove() -> dwc2_hcd_release() -> dwc2_hcd_free() ->
> cancel_work_sync(&hsotg->wf_otg) then deadlocks against
> dwc2_conn_id_status_change(), which acquires hsotg->lock.  In
> _dwc2_hcd_urb_enqueue(), subsequent acquisition of hsotg->lock
> self-deadlocks.
>=20
> Acquire and release hsotg->lock with spin_lock_irqsave/restore() around
> dwc2_gadget_exit_clock_gating() in both dwc2_driver_remove() and
> _dwc2_hcd_urb_enqueue(), matching dwc2_hsotg_udc_stop().
>=20
> Fixes: 16c729f90bdf ("usb: dwc2: Allow exit clock gating in urb enqueue")
> Fixes: 401411bbc4e6 ("usb: dwc2: Add exit clock gating before removing dr=
iver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179792201517.243262=
.12138865342699440840@whu.edu.cn?part=3D1
