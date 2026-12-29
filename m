Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798564124;
	b=eKc/+kl+ST2S4aAtNHCxdMjG89y3/RIx0ipJpPK74e2k4v7GHsCcKyZv8ZY81eUWDEGw
	 BblXFpIkCdVRz68yj8V+D58wA0h3cv29+DFUe8tsBjKigAxlJIWpwm4vxaMavxpJb/sXM
	 rStzFHSpoBfi6JwEhwKOnEU0aI9GGTk1oir5CS1I1TPuG/Q4Z3TnvSCcMY+iMhT6uynX5
	 7dstv4jJV/Hj+iSlJdgLOFycqyva/yttgwMeKSnehm1XRiYAz237dfF/1w+RudWQyDpDa
	 McFldwsAdHJmE7phk0FiAep0lyHkE1/8SJBW5b4V6ZMUallJ1qby9lC9qpFG0d0JvEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798564124;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UXJYG1JXOLCfCTy5t+KDu8u9kymmG1g0KdJn+7WIiHs=;
	b=46SyQ0qVCFKSTCZ7xUzn/yS5t4MYiLoKcQ5ke84iOWdWVSZdqkLOP1IhCjbCSbS3yxp8
	 CCcZ9LuQZz6IkhcW6VGypcpanoLvwqzKpiC0t+10j/qO3CBGvU3O51nT9nZtRl3GC1Hyv
	 8bJuRJMUQrQB8+EoWZiBZirQ2tXGpPMNBRTbZbTp/JzwrKx+TvJVjYl+zfHNUUPxz4eZ+
	 r0NOrlZjZ9MP/hRaZIvgA8VcaeuMcnsRsmSWSlGPYY/jc1g/gStJF2x/0DNjVpMh1cCen
	 ozpBfCO2VPR8XI0t0ZE7SwbLF4gcopDql6eqiF2EZBzEGHPQSam5q/4NqFy7CzPdAYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hnuwaP7F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EE3A606A31F
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 17:08:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hnuwaP7F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E99311F000D9;
	Tue, 29 Dec 2026 17:08:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798564124;
	bh=UXJYG1JXOLCfCTy5t+KDu8u9kymmG1g0KdJn+7WIiHs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hnuwaP7FQ2Cd7wSC6KOJmC9h/LfP7mC/qJYPkZ+KslJ6JfqDJvxSqv07fe6kzDRx9
	 QSVLZJ9hYS91VTpu0WqElRzHvPCCi3vXnEKak9S21Ez+9R9yAemQPX0UIU/gyw65KK
	 EjE2AxrA1yhvLNxNypXdxebuVDyXWOSQG+o41VK756mIfv0MpNo+V0hoUcFZ2yv0w5
	 EJPMeLgDedXy8oi5nNvEGXnD+5y1CAiAhHK6itAZbU91TbrE5QifDqgvd+5UEfCtl9
	 4SABh+cVb9aXkpelKc4HJjO/y8XAwnTcLwjW2/HJNu6mnIaCRwt59Gs9GcGcG2UTNl
	 aQN+ssVrWOHwQ==
Message-ID: <sashiko-outbox-291888@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] USB: cdc-acm: send ZLP to Uno R3 clones with a fake
 16U2
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alan Almeida" <alan241093@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261229170442.621087-1-alan241093@gmail.com>
References: <20261229170442.621087-1-alan241093@gmail.com>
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
Date: Tue, 29 Dec 2026 17:08:43 +0000

> Some Arduino Uno R3 clones have a USB chip that is marked ATmega16U2 but
> is a different part with its own firmware. It uses the VID and PID of the
> genuine board (2341:0043).
>=20
> Its firmware passes data from the host on only after a short packet or
> after 1024 bytes. A write whose length is a multiple of 64 bytes gets
> stuck until a shorter one follows.
>=20
> Set SEND_ZERO_PACKET for it, so that such writes end with a zero-length
> packet. Match on bcdDevice, which is 1.00 on the clone and 0.01 in the
> genuine firmware.
>=20
> This does not help with another bug of the chip: it stops accepting data
> when a single write is longer than 1024 bytes by a full packet or more.
>=20
> Tested with v7.0 on such a clone (marked MEGA16U2 2248 PH M3E28Q): 64 byte
> writes to the Uno bootloader get 32 of 32 replies in three runs, and none
> without this change until a shorter write follows.
>=20
> Link: https://github.com/iwtga/uno-r3-fake-16u2
> Assisted-by: Claude:claude-opus-5-6
> Signed-off-by: Alan Almeida <alan241093@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229170442.6210=
87-1-alan241093@gmail.com?part=3D1
