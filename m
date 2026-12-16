Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398367;
	b=SkEdGw9nO8jmrwhl8rOmhXJvApaRcxYwtmgx0pLPEb2Gr8MUvBCEuEygdzd2hyikWNra
	 Ui3nubDr50Vq5A7GO9DyQGiB+F+irdqZ7fjwmYw60nyNyVq13qYNl14wuSIFv7KMKBZmN
	 FYgTVZdh1J7oALk6uoai0tlYDzuxxlbmQJCsyYulIwHYSa0LBB+BxkR4uCks89XCcYAaF
	 vOMuo9zJy/Rtnq/U8ttcbwYo5Qk/5Pwhb6Q2mbCNo5oXcHmRT0zO1dW9KicfrIUriH4EV
	 S7pW53Fl/d8AXn3uNyhgVQzstPz21WJfG4FqSY5ZvfWclx37NbWY2W0NfVu2t9oq1wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398367;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oVNkCGyNCaMeew2zTIcICMgdgH9pXVngCn5r6sm7sRI=;
	b=GHw7dxZuYHD5JP6FdbcWHTtEU//yJk/LXZus9IJTobnsl/wq9rvnZczUNn7CySy7dcaJ
	 NGm6wi88QHRUGtk5Mh1mQnDWBjEkglNPTmlSc5etz5PkfvoqL+VQIUOyP4BBSJKOJ4IQr
	 kRGs4hvQSQfeiTT/dk88yM4oUhHqLTFAFL8/hwGhJ/IcjlkosH6eTZyyN1B1LgQBRuBOG
	 IfAVkDzLhRTkET6n5nKJ6PXQ+0HwEUN4PvsYfZO8AXLEG4y/Yc8w9GD6UTy4pNQWzX9kP
	 Gfv2PhtaN6PvY4EedhBu2r2rOEGjr2+7bkPtxb7dt97tvhkTyO5s2ncX67hdcK+oCzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TzW+WtCs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 620EC606A327
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 05:19:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TzW+WtCs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E10591F01569;
	Wed, 16 Dec 2026 05:19:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797398367;
	bh=oVNkCGyNCaMeew2zTIcICMgdgH9pXVngCn5r6sm7sRI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TzW+WtCs4HjZaztrtx3Nzru/P946jZ56lcAWJJ5aLBmSnQE0DM0qIvqPqMHdvYCp7
	 vUS23XyQpZ6AsbQfydRLLRw/XvWxYUV9QepuY5CubapLhBPc/4oQtPj+r3Mavn4MHi
	 8aaY4jIwxVyEmIhsFfw1Ns2sCASNpEU6pmaHWx4QMxBP0LQ7juCSsvPA1GPHA7cUN7
	 HDJwI2xMnqmMz3bSstmbTUYjJ28kGjPX86adw9vFFUNv3Qb/BPojoynRFLsNGdTdDK
	 0Z5Sb5LqAfACiXO2nMVj04598Q7ZmygenXPeB6Eqq2gmNDGUH9X1QXRw1O8GTqN3tG
	 AxvPizjJB6YLA==
Message-ID: <sashiko-outbox-272151@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: gadget: uvc: handle scatterlist allocation
 failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Keisuke Tsukuda" <tkdkei@outlook.jp>
Cc: =?utf-8?b?bGludXgtdXNiQHZnZXIua2VybmVsLm9yZw==?= <linux-usb@vger.kernel.org>
In-Reply-To: <20261216050831.94847-1-tkdkei@outlook.jp>
References: <20261216050831.94847-1-tkdkei@outlook.jp>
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
Date: Wed, 16 Dec 2026 05:19:26 +0000

> uvc_video_alloc_requests() ignores sg_alloc_table() failures. If the
> allocation fails, ureq->sgt.sgl is NULL and ureq->sgt.nents is zero.
> uvc_video_encode_isoc_sg() then calls sg_init_table() on the empty
> table, causing a kernel fault.
>=20
> Allocate the table only for the isochronous SG encoder and propagate
> allocation failures. Allocate requests before starting the vb2 queue
> so that a failed VIDIOC_STREAMON leaves queued buffers intact. Reject
> STREAMON without allocated buffers before allocating requests. This
> keeps vb2's -EINVAL even if request allocation would fail. Free
> requests if starting the queue fails, and clear is_enabled on both
> error paths.
>=20
> Fixes: e81e7f9a0eb9 ("usb: gadget: uvc: add scatter gather support")
> Link: https://lore.kernel.org/r/sashiko-outbox-167587@kernel.org
> Signed-off-by: Keisuke Tsukuda <tkdkei@outlook.jp>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216050831.9484=
7-1-tkdkei@outlook.jp?part=3D1
