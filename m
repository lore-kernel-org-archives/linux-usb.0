Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811223;
	b=JWNV9FZ1Z6GP5cXkBQyfWYDHyeuL18b7xCqO7Ww4cXpjEl3hVu3ihIgFM459BrBjOgRj
	 vJdqn8+pj6yHIVUSJA/UpljgnfXHiBWSTRPEhasKPSJ4M8UcDRiXxW9YkJgJ2fID2OvpG
	 BtX9K320SMegpqs8J6tW0Cc6QKojkg6ch5NTnqVR+1CYGsTPRVP1/qsk6HN0Wr//9dRAu
	 6WVPIKYTLsYq+4sKAoTDWqL130snve86UT84ypyVjxqmJccICB5y3X2CFmR4MAJFpiBYc
	 MM5F3LdGfivepftOMIsLc15rvBhNIyIZLVM5SgCWBbUVwNF3r5qmGgPzDfAca9pKG0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811223;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CBHz8cLr8JgcUygSRTqSFgnZs0J0IPXipsL03/Js8nE=;
	b=XSCDpMq7M2vjrBHNxKVaUE74sJXMSH1eEqy+pDWBEVXFZZog2xwFka/RpAQRW/21XSHm
	 TpKE5bO+W2Ux27LX28i0TwW7FpwzJ49cgek2XJul2k8QzCAs/xpL5WskfoBowypdg1aJ2
	 Ha0hGSV5lzcIPneVAZQjXED0QHSwl6xBUJjE0ilaTEFwuH/+OmfovzqrEsC200HUB1cj7
	 PcwVoA5QA2n0N5JvHSu9OenCgJJUwj7cmAqlpjaEOosnbjSf0YjPnveZSA/s2FtjhP61h
	 4WNQmck6SPoWq8MmAAAzr0AvspDpSVm4YlxN0+bQkJ4PuODmOaCuUYlUbobkX7xOgSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fKwAD3GX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 666A8606A32D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 10:13:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fKwAD3GX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F1D21F0092B;
	Wed,  9 Dec 2026 10:13:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796811223;
	bh=CBHz8cLr8JgcUygSRTqSFgnZs0J0IPXipsL03/Js8nE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fKwAD3GXXdC5wQqtsojUZmHS0hSUS2/YzZ54V8arI77nWnBfaLId33oniNWZSK+VH
	 KLv1rtha9qU8D6YzkIF8wdbr2gEr8LV7Fy5QNHUnKXj8Q86FDyqsS2WSl+kYOl/YRC
	 MVcm4vOd6KBcUwXK6d0TG3kPbP4uwwMV2JXIVVLi5uKaabjKqWTHiT4Y5sqQEpxUqs
	 AEGZ1k0nj+zVnJ2VexlOYpH3nw75Y0BYUNJHp+T7gQXpItMa5j5WIDlJMLdQOuyWFJ
	 3zTrfwFtVLZaVUgUVUM9RoWsvQjashsP3M16orAprWelkRK9KnFu0UUtO8LhAavvrB
	 si+u/jePuZ8MQ==
Message-ID: <sashiko-outbox-258480@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2] usb: gadget: uvc: allow userspace to send status
 packets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Keisuke Tsukuda" <tkdkei@outlook.jp>
Cc: =?utf-8?b?bGludXgtdXNiQHZnZXIua2VybmVsLm9yZw==?= <linux-usb@vger.kernel.org>
In-Reply-To: <20261209095209.27395-1-tkdkei@outlook.jp>
References: <20261209095209.27395-1-tkdkei@outlook.jp>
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
Date: Wed, 09 Dec 2026 10:13:42 +0000

> The UVC gadget can expose a VideoControl interrupt endpoint, but its
> userspace application cannot send status packets through it. A change
> to a control made by the device therefore cannot be reported to the
> host.
>=20
> Add UVCIOC_SEND_STATUS to queue a raw UVC status packet on the optional
> interrupt endpoint. The application supplies the packet contents for
> the controls it implements. The ioctl accepts 1 to 16 bytes and returns
> -EBUSY while its single request is pending. A dedicated request structure
> has reserved fields and a caller-supplied cookie.
>=20
> Add UVC_EVENT_STATUS_COMPLETE to report the USB transfer status, actual
> length, and cookie. A successful ioctl only means the request was queued.
> The completion event lets userspace retry the latest control value after
> a pending request finishes; it does not mean that a host application
> processed the notification. Userspace must still answer GET_CUR with the
> current value.
>=20
> Serialize queueing with endpoint reconfiguration and teardown. Select
> the endpoint descriptor and SuperSpeed companion descriptor for the
> current speed each time the control interface is activated. During
> unbind, reject new sends, disable the endpoint to return a pending
> request, and wait for its completion callback before freeing resources.
>=20
> Signed-off-by: Keisuke Tsukuda <tkdkei@outlook.jp>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209095209.2739=
5-1-tkdkei@outlook.jp?part=3D1
