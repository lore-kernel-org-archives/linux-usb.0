Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348887;
	b=qhWKlDWB0Kpr9Ry7qppeuR6hWyepsh4/9dIOTW5sN3/OF/6KydHm1IEcjb+8inSUIZf9
	 VsZYi11tHByPSbBVGi1+EkYo/+72III9o6YrrfSKun7GDQw2Lmpe4vdJ3sNyqrXduORJf
	 MP4LwlpXRbKE00/yv8x5mwns+ZKCBDhFj/0QGb3jv2b0uNx+BU8eHpZMcRuqk299o60N2
	 /gQrpt9duhkRLa0TLUGnalg5CxuyWmpFY3aqpJurEvHBcVfQiemmDKspKSHOSr1pkbJPY
	 RTggQy0bdm1qTZIWxsCo6hs5tBtQKXdLGMheUMDzavyB0DZayGbDcLkFapJYowr+lUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348887;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vU2TBwH0mSvtLDMPuKbrfwoRpDXoC2vL0pyl31JziEo=;
	b=h/Pi5ia/3p3yaORck+P9gtyJTNmkho1iNHC+KL+opab5SMNk65sKQxsiQSsjmNTE8eCY
	 Ze+cdB7uJ3N0kol45zzRSXoIz1FH/GyQRNhbzSRK78z9BovNjNETEQS7Gnlv6mS8N1fsG
	 bKJlMIeIsCM28uzM4UPYtIcPcanyG1up7ANj4PrTXh7RpTPD8ZJYYtF8ETsxODJpQsFeK
	 aF184tPtvbtieD74oZ5iJH9CkV/DzGGJcXyicjlhGq8UEVbNoVOftIzHmBqNSZcYqonSa
	 nPXQnXPIozJV77KNIku4N5oEERiC99lVBdhtmHQ2kOkvFWUen2c+rr+L8sUdAZgrVCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGCOWlKD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8444E606A324
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 15:34:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGCOWlKD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32A221F01564;
	Tue, 15 Dec 2026 15:34:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348887;
	bh=vU2TBwH0mSvtLDMPuKbrfwoRpDXoC2vL0pyl31JziEo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LGCOWlKDGF2rVa3xTGJtzTwUlRUUuSmm2rVY57k2WM5fyHsm3NY06VXZY2s3GEH7j
	 Xm3bt+ujH7znplI1h3B2Yi7Kv/U6eVQyiOjhjIT5v3XBKsGhAr+6+w3QRT4DmUnuO4
	 gudRU7fLdHgqKGy1Mh1+NQTupUpJkgG4IhqJmXR9+L2q4tcsffznqW0RdC7N0BAOts
	 8IMs1pNGg1vGx1yE6nSNgogwrf7VJ9IkdMkRUCFKW8lJ93pFdet0EgipAKOjmIvb97
	 xTUXrHnW5tWzVRaWb8apDQ2FGd6FdZ+yiIRVVqrfA9PS3gtbPRs2pi3q9DlYe6A42D
	 0qkTKFryYgDWw==
Message-ID: <sashiko-outbox-270976@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] USB: cdc-acm: do not delay TTY write wakeups behind
 RX error cooldown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chinmay Singhania" <chinmay.singhania@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261215152210.31489-1-chinmay.singhania@gmail.com>
References: <20261215152210.31489-1-chinmay.singhania@gmail.com>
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
Date: Tue, 15 Dec 2026 15:34:46 +0000

> Commit 38203b8385bf ("usb: cdc-acm: fix cooldown mechanism") merged
> acm->work into the single delayed work acm->dwork so that RX stall
> recovery, RX error cooldown (HZ / 2), and TX TTY wakeups all share
> acm->dwork.
>=20
> When a bulk-IN URB completes with -EPROTO or -EOVERFLOW,
> acm_read_bulk_callback() schedules acm->dwork with a delay of HZ / 2
> (500 ms).  If a bulk-OUT URB completes while that cooldown timer is
> pending, acm_write_bulk() sets EVENT_TTY_WAKEUP and calls
> schedule_delayed_work(&acm->dwork, 0).  Because WORK_STRUCT_PENDING_BIT
> is already set on acm->dwork, queue_delayed_work_on() is a no-op and
> leaves the 500 ms timer unchanged, stalling tty_port_tty_wakeup() for up
> to 500 ms.
>=20
> Because acm_tty_chars_in_buffer() returns
> [ ... ]
>   usb_autopm_put_interface_no_suspend().
>=20
> Fixes: 38203b8385bf ("usb: cdc-acm: fix cooldown mechanism")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chinmay Singhania <chinmay.singhania@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215152210.3148=
9-1-chinmay.singhania@gmail.com?part=3D1
