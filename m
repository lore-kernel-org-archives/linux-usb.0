Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854485;
	b=bM73eLDS2n2KV7Fr+d2i8P2q/kVHbZ2TUNdZ+U0qgVGN6rDG3LRLHaVvwqnH6oFYuqH9
	 QoxImnK/OF5fOFNvt9dd+6nDZneq8BVmDGtTQRUmNZ6pCRYRFs18efwRXqISBYnaoz41J
	 2E2n4lLorixzKarlOh1YNEtwS//hTeUFyEqAQzHfFr22epPWjTjH6OjZvXGWCTlbr09xR
	 5tnk3M2hacaRutZI6eCNC+4YtWDjG07fvfPEKtkVUHLE/qz+SYnIV1SJ+OEpbu5zxr97b
	 DxCd+YeR/4/knap15XPuAS+oZRekU+O86T9VG5C+4dgnpc51zy/uu7TQNF85LMetfHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854485;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QbfBxV+lQcweMYKRfpWG3r7YqsqcLsYrm660KmWhq0Q=;
	b=Q1EscvbSuXqvTqte9FXrXF8gUQCzFzIfD/mrebRL8WLWgUmKFUwppCc6R8wzJefjrj/e
	 g1UvSXmvkOzmnjMR1KtxPjmfEsRqjBywKZ3sye91qGt5xrVHnoswWeQW5PHso4hNEKxf7
	 gM833K+WPZZ21H43FSIUXQvPa1doFNuJu/CjkeRQ0NzqCExrDp4Ddzlim4ykHqDD0OkHu
	 3JGNizPaJTO9VF6LncJGsGVTkrTHJPH2llUhaAvsr2JEs+lrnAPd4A6EGq73Pn4MNnbd3
	 igdm91sKA+yPJySG5UouXkRZIlZhvMlCFuvcZFiOWiW3wKc6NCZWklTGoTxpOt7B6wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Upzl6oK8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED0C606A31A
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 22:14:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Upzl6oK8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E97B1F0092B;
	Wed,  9 Dec 2026 22:14:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796854485;
	bh=QbfBxV+lQcweMYKRfpWG3r7YqsqcLsYrm660KmWhq0Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Upzl6oK8YGS+EEcjcWpLe6K1QQgAwt8dy6DDkHeFMg6Rwlun4+Kwu9vj8xHRk6D9h
	 SuT8Nx4/7TiQN3MK/lMIyAOuyhY6I3PEqBwuKT+yvxGCNbjhGkZ1ZOrvWbvxFaEsh4
	 uoZN6ok4JuT+nEWZWwNBITnHtsJGIXPmTneazsgI2OvxVyLQF0PpSMh4PkcqN/kC5a
	 ljeuVzwsJR3VRo1u1UclyYmsvf0cXZrq1+bsNbCbyleXwLYzFA5JJz05FsWNbEocUR
	 16kNmwNmeA/zUJUyPP+KZQE4sJVhwByMZpTquXia2YmzIadAmTUei9P+D4jl45Rcye
	 VvHDlxAeZtl3w==
Message-ID: <sashiko-outbox-259777@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] USB: cdc-acm: do not delay TTY write wakeups behind RX
 error cooldown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chinmay Singhania" <chinmay.singhania@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261209220405.68881-1-chinmay.singhania@gmail.com>
References: <20261209220405.68881-1-chinmay.singhania@gmail.com>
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
Date: Wed, 09 Dec 2026 22:14:44 +0000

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
> atomically, the EVENT_TTY_WAKEUP flag is no longer needed.
>=20
> Fixes: 38203b8385bf ("usb: cdc-acm: fix cooldown mechanism")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chinmay Singhania <chinmay.singhania@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209220405.6888=
1-1-chinmay.singhania@gmail.com?part=3D1
