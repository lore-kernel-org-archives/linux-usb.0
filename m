Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797889691;
	b=5RPdMMCMMkefmhnOBxpUhIVMer4lIWlCjleWyJPySim3A2yDVnRYx/lYc9P0olxva8dt
	 rc4BskxrmGWs2RpmEYnoLgzBoS2zcFqMqvCoVvJW9Xz+Fxl7rOYWygK70XWqUDcMDtMLe
	 QKPyM/6VKgwk+0PZ+HlgZm/4ttPwnIScAD+w0jyX8Rvw5fHWfrzRHjs3hAZpDqQJDHn2J
	 swFXjYaTKLMCGBBmQizsS5+831Jg1tXtkjyqkcmxkQ8CHTdW6gS+CQ+RABNrIIukNpEzm
	 socG99t3UoAOv2g0KgqqKN9QlHBFPMwciNmY5jTqdoxMm/OusI2ey7wBfuO5uOo0CWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797889691;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PE/nSowE3Y6rFJ2axdRunDd0dBo81YVe+c86ypLDvpI=;
	b=Aa5Mwvf2zCpdBJ8ghcjHiV0d/UVml1QGHVY+Kvu32WIX4UIZTgnuDkbvqkq6CFGLPEcF
	 VqW+vmrSgMZvK33gB/F96/YEFTTEE9+IKgvl3qatlEIsqmqR0K7HICcOTSbXA7rU+wHbW
	 bOSGiYhWGQ/8HxOVr6mbHW7YiSuAixVbVhyQaf8i8kd8jA4aIvGntOvVjWaNyeojSsen3
	 +syC5UkTlJGn5wqbNhMyzu5QPTvQG6nBmDojKUajG7CAb3KxJ2188Z1zHW497nhVCzyZ9
	 JeAjmd9C/QTCLVY4vchX6AjQrfqBRRTWvEQyRSxNQmmLaus824GopkgkBzBYxtNX0MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sw7KjbY1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99568606A31A
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 21:48:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sw7KjbY1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62AD51F000D9;
	Mon, 21 Dec 2026 21:48:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797889691;
	bh=PE/nSowE3Y6rFJ2axdRunDd0dBo81YVe+c86ypLDvpI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Sw7KjbY1iE+WCuNFy+qjGaJ+V/0e7IArlFPy3gu3ax++pRi+A3uaUyShTn3RvPxvG
	 HSkYMuE33NoxurZ3w2QAdah5E1nDhcFeNPcn+mKsE+Sa2BxQXZDnslRe3MWbhNa/zN
	 PU0U03g6GCTWRjs4bVbULKrbgqjwKpnHRMr3fqoPK0a0w9BBZTiz37XXpxo4aunh+c
	 OpfwDSPlYlTVviaimBonJVvyKWL9iRwxFhInu7r+KQNJCLAYpGvmb+U18QZ0eqEiAz
	 2rn8IkHyGzdwG50MueIxgPbKYys6i0bXQDF1bFAko5UcCNDPQcLBmGN8idnU6CVA41
	 012lkd+oqrkOQ==
Message-ID: <sashiko-outbox-283363@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] USB: cdc-acm: release write_lock before unlinking URBs
 in flush_buffer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Keqin Zhang" <2024302183046@whu.edu.cn>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179788899167.243262.4803851753874749477@whu.edu.cn>
References: <179788899167.243262.4803851753874749477@whu.edu.cn>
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
Date: Mon, 21 Dec 2026 21:48:10 +0000

> acm_tty_flush_buffer() calls usb_unlink_urb(acm->wb[i].urb) while
> holding acm->write_lock.  When a host controller driver completes an
> unlinked URB synchronously, usb_unlink_urb() invokes the completion
> callback acm_write_bulk(), which calls
> spin_lock_irqsave(&acm->write_lock, flags) and self-deadlocks.
>=20
> Collect the active write URBs with usb_get_urb() while holding
> acm->write_lock, release the spinlock, and then unlink and put each URB.
> Taking a reference on each URB keeps it valid across the unlocked
> usb_unlink_urb() call.
>=20
> Fixes: 09867af36969 ("USB: cdc-acm: support flushing write buffers (TCOFL=
USH)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179788899167.243262=
.4803851753874749477@whu.edu.cn?part=3D1
