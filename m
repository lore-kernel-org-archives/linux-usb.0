Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159659;
	b=smOZtmvoUN7eBMitkzC0U+Zret+ya8Baguomgtwc/g9PXmFvX5uZMlQECHTax6pKDuCD
	 FjxgKGf+0wysFgaLEqyP+58mgA3kgQlWO+Fc/+vqlv821lRFAFqqsrVj7FomQQfgZ9AI6
	 uKFIXj687V3HZwX41jilvUEgKWCCCZL06EGUfzK0r/H318+dhNZVForqAW3rRqwC1Jrew
	 n3Xr1nsv1NwPmHofR1vRQ6ZLz9sDVHZtJdPULK0+TLJ7oU5UOmA7hlSpyZ2dkCzyZ8HK8
	 seyjZMBy5uXH7YKo4tenQXNN1OOWqqOLtBdSYAZG/oLdUxhFHC+XsKwQzKCQHxVjppg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159659;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lrV6qiZ2k2NB2Zo+M4y84/6yAvWBUAkZXwBRjCk5ENw=;
	b=cYMCwQfdO9xTnoKCzIKkYXjU8Yzj08VZb0tD40071RxMpHYqdif8R0m1mWl6Hjd4m9v2
	 D/7IN2YwPrTu7CDGgGpV2oeOcj+oGOEgCd6OilvisDnFXVt8N4AMjInEIxH3ylZMqVq25
	 cDypO4iky86DLsJqmqgrNpmqrbslw3D5ca1q0aXy3gBPe5oyz4xKkEh9EpEvZcD5Dpmwb
	 c7mfUsKTZ+JjRvRAIT6AWwus6mmt3Mq1erN+fdpIr4Stqbk28AV+lfF0MAlWYTIwpZuA7
	 PiYXTFuRJOWZ1bGcZmhwvmjpsK1SD/vZPlNHD7DsNVFHF8rqzyPAKjETmyGDF8LseEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aSQ+aA3B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE04C606A32E
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 11:00:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aSQ+aA3B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66ECE1F01562;
	Sun, 13 Dec 2026 11:00:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797159659;
	bh=lrV6qiZ2k2NB2Zo+M4y84/6yAvWBUAkZXwBRjCk5ENw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aSQ+aA3BXMv/U0fozeeebsLLPvAKSiIDrEIY7oEmBbUcyNTfL6owtiSoEHyw69H/p
	 IjGR/tVnzhZiaahNL/+lD/XaMW+W9zx7QZpDIdhih6EfNpZnad2xrbqJURyiqaflUz
	 0sX2JzftFxTV6CT+gy4nXgDuTDSwesh3HMSzyws5+sN4xbHsoCuFA7l4x9ZcFVVzlM
	 O6skT31T8TT97nSSmk/FQ3i7VZox5n4cMEckOI+uPKWGu4Z0VmGwEdqbFQNvWSw68O
	 OC1i9uMuXYZDTYEtK5AKhz2PMGBno3mUO8umXmZVyBaPBpFMJI+GRC3SKk1mriiGGJ
	 83vi0h7J5uFAA==
Message-ID: <sashiko-outbox-266654@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: misc: cytherm: check the length of replies before
 using them
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vineet Thakran" <vineet789thakran@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261213105451.241517-1-vineet789thakran@gmail.com>
References: <20261213105451.241517-1-vineet789thakran@gmail.com>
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
Date: Sun, 13 Dec 2026 11:00:59 +0000

> The temp, button, port0 and port1 sysfs attributes read a byte from the
> device with a vendor control request into an 8-byte kmalloc() buffer and
> print buffer[1]. The result of the request is only checked with
> "if (retval)", which is also true on success, and only to emit a debug
> message, so buffer[1] is used even if the request failed or the device
> sent a reply shorter than two bytes. The value printed to user space is
> then uninitialized heap memory.
>=20
> Add a helper that does the request and returns buffer[1] only if the
> reply contains it, and an error otherwise, and use it in the four show
> functions so that they return the error. This also makes them return
> -ENOMEM instead of an empty attribute when the buffer cannot be
> allocated.
>=20
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213105451.2415=
17-1-vineet789thakran@gmail.com?part=3D1
