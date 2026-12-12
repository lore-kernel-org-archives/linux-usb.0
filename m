Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797055422;
	b=adIRgR0SKyZI0EIqDo3h5r6QTE082LfHWvdu/P3OszoUTkcmaH7LQ/E4HGVXlGpDcStR
	 DcVPGKvi4yrED3TlxB8+atmxHZJzWvDZC6GQ5f/pPG66UcVKqz6qwiIhACWVOsn1iWVfN
	 yaJTXt61r5QKT/Ru++3+/DA2PDMv+Aw+Ew0n9LfsUcM+Bbq82EkpUZx6IuGGvvsXShlaz
	 36JuIoj71tZF6ZrCrW8RUeexmJpFAUGzsk+niLGyTNqIL38iyh0WOTp4nSmTtfzykm3eM
	 6GQjIyI8e0xg8xPNjxPVL9KzGlkvhJOQ4uxeutF2LZ8lbdQKXxuFcfp4W2wOffAsGxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797055422;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JfJ3Rjwn7xLnvZ4JUnTqFFPWE8ein8YNTMgXPMALmzM=;
	b=ZigvrSApahmS/jTf06iBuX4QJ+ETJrEpkM3xTc+a7UlrOSvdApgW2R4WAPD3/yYiF760
	 uLiQrAERwIcnq9n3V9PfkfjT7OZW9VHXJslBNjWWkHrINfGc6nZTkj4jbcTo4iiO7osZa
	 3ASw7OIR6oXrr2ft77EAY0GoPBWO2gUkIunswleRm8TCBcJysxZ7oiziMdqYTvjTg2cpp
	 fquEAu/4fogJzjMbtvQj2n4Qcj/PTrWgXH6Qon7D77DiXH6ydR7khEj3biPtPPa4bI2yE
	 g4x7+EYE3BifBiyBfaYPQFASOvrgnNUQMXXDL+TrVVTwoyYpMHAKcU83TUKtNMUgbjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tb+IjhNQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 534F3606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 06:03:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tb+IjhNQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDEEB1F00936;
	Sat, 12 Dec 2026 06:03:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797055421;
	bh=JfJ3Rjwn7xLnvZ4JUnTqFFPWE8ein8YNTMgXPMALmzM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Tb+IjhNQyo2T2Bx1CnZZdszYeGNDsRYeMdc99wF1TfKqpqP4irR5SMYbZWycE+Q89
	 9VF9g4wY5IvA5XcD6ie3pwmVbY9ggnzBsiFpR2/IBJkHjSE1TBqKuu/KCZezt0XYT9
	 D4g0dVwHGkouAgmER959aA+65s1aDJZtJ2K0WkbIMTvLnhkvbkaIeHAhNPWbcMLW2y
	 O7xCQ8c5LnasOiJjSyEdD81TePkm+Uo7u43PyJa28C6i+pUWKnHfd57ySFPXQUIhlM
	 gGOSuL/p4E3pR9IZWv4Zn1Ue/m3u8XwUQijcTkwSz4bztohhphB0zfMZyGEgtG4MyP
	 EFZ7CXueNlQjA==
Message-ID: <sashiko-outbox-265111@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: net2280: remove sysfs file before
 unmapping registers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lingfei Cheng" <chenglingfei@foxmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <tencent_C40A515AEC1E1EA1B8B81F3EC80D307E9D07@qq.com>
References: <tencent_C40A515AEC1E1EA1B8B81F3EC80D307E9D07@qq.com>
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
Date: Sat, 12 Dec 2026 06:03:41 +0000

> With CONFIG_USB_GADGET_DEBUG_FILES enabled, net2280_remove() unmaps
> the controller registers before removing the registers sysfs file.
> A concurrent registers_show() can therefore read from unmapped MMIO.
> The callback takes dev->lock, but net2280_remove() does not hold
> that lock across iounmap().
>=20
> This can cause a page fault in registers_show(), as observed on x86.
> The same cleanup path runs if usb_add_gadget() fails.
>=20
> Remove the sysfs file before calling iounmap() so that active reads
> finish while the registers are still mapped.
>=20
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_C40A515AEC1=
E1EA1B8B81F3EC80D307E9D07@qq.com?part=3D1
