Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245970;
	b=1mml6byMIdbRuKruP1jF7Jz08ehCbvY2x8nLIJ7/0qHDkwXWho+iMFquziXR5OIO7hzl
	 zZ8uFc/tHgY+WuAirUog0FA4f1KOyp4OzEhQIyc3fIRaerChfaKqTTDi4+d8iGZMsC4ku
	 C4j+7NhZqeyHKU8MNgg1QNTW946Algt31x5CEkXjbqT3OxfdpdS+bEet7rBB740CBAgmb
	 /3XnRfTiiy7UwHJEnz1wpGIKv74MqCZcsVHpkwosYrNamlho6sOroATWUYMxl/OS1QP/8
	 QyOl6S3uSdvE4zwBTWyL/7SYkdaYSzGM28Y1ObyRv4xBWSI4s+mGM/qKydCb3+oZRZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245970;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j9kFxOQnXqUodqHDSbvf6YO41actNIRaqSORL0nsxRU=;
	b=Ad72H6YK+iin0xolwLJSDftKdoMcQDGknbMIyNk226McVcRoRR4R/S2gabV+Y9/BSiyG
	 +9tlGZpG2hCec7ZWKXc3bE1xODBJEIIx1WhCYuHL/CQOYwTXQfqfZOUqqjFoinN9cW5B5
	 b7Hog2dB8T7oivqyGBJUBKHBtKxljnelXXVX7yOUv4zgpNVdH1Klc11dIBW1WOw1nRGYi
	 xzL1pL5/yn5tK/0hBGFOPkRMZ8CNtF97TFjQUrcrzZcSBlqvWogVod5vQQrYnSKjSySLS
	 L/ossvPzu6NDXBEZvnLYqw0fT2O/ZOPdgBrsVp7br9s/XFuPoc5x2tCyjXapOQqBZuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KSMbt/O5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1041E606A31D
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 10:59:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KSMbt/O5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFD1E1F01566;
	Mon, 14 Dec 2026 10:59:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797245969;
	bh=j9kFxOQnXqUodqHDSbvf6YO41actNIRaqSORL0nsxRU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KSMbt/O5HMwEMGAssEhZmbnHaZnZCT1egDumAXnqLWlEYTYCd/lqGSv4OeFWVHWHU
	 ZPlBggBoMr1avnHCM4vH+E1HBZK6h/S3MiCsYPCMZt/iVfzwP2D2S7kroYT3Wf+fgs
	 3Da57ymfrIbnjRr7Yxihm71j17mVfDX8NTCOIM9wD2H1xIiVtLc9yacn9k0nFjV4+0
	 jRKrdSo/q0o7F5poPBHH2C926kZYfwlF8QcWyZWq1A90Tn/1laDaRNyjBPKDPb0X30
	 peXePcC4Avhwb9vjh09mTZ40lKnu/vsHPs7m7OHc6TAhGY3iXj0uMhac5mEtIHJzYw
	 rF0hXP4K9yUaw==
Message-ID: <sashiko-outbox-268361@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] usb: gadget: udc: handle NULL request in tracepoint
Reply-To: sashiko-reviews@lists.linux.dev
To: "Liu Junyuan" <2058432396@qq.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <tencent_5CE7CA90D93A0802C13607BDEE21F4D4EF05@qq.com>
References: <tencent_5CE7CA90D93A0802C13607BDEE21F4D4EF05@qq.com>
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
Date: Mon, 14 Dec 2026 10:59:29 +0000

> usb_ep_alloc_request() passes a NULL request to
> trace_usb_ep_alloc_request() when ep->ops->alloc_request() fails.
> The udc_log_req tracepoint assumes req is non-NULL and dereferences
> req->length, causing a NULL pointer dereference.
>=20
> In the syzbot reproducer, raw_gadget binds to dummy_hcd. The dummy UDC's
> dummy_alloc_request() returns NULL when its kzalloc_obj() allocation
> fails, including under fault injection.
>=20
> Make the tracepoint handle req =3D=3D NULL so allocation failures can sti=
ll
> be recorded safely.
>=20
> Reported-by: syzbot+2a7ce560c30c4ca3bc22@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D2a7ce560c30c4ca3bc22
> Fixes: 5e42d710a108 ("usb: gadget: add tracepoints to the gadget API")
> Signed-off-by: Liu Junyuan <2058432396@qq.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_5CE7CA90D93=
A0802C13607BDEE21F4D4EF05@qq.com?part=3D1
