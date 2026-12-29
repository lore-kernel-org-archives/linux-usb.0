Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572677;
	b=CNwXrVxpOGpeT7Se7Ow14hfMmljlruo0UoKK56f6ktmIBx0CaUaEFBc0LkONBZBzKCq5
	 hbIMN8jcc1LeLrhmkZf479sM+F6lpFZdKhe3EQZWx2dTt9w72dr1wyBc/fjRrzEKuN2kb
	 DRPDM3cHlF0aCS1q+Pics4xFmlO/75FKMSawRH+f1tUOKoodHvClJrUuxKL/fcnQqQsqo
	 wOm52NjS4kYykZuS1wNOEAOkaIsiA2r5h6wTbXYjTHG15AJVDT5K4o5ZZDTxrqBJ5bhXk
	 l2Rmu8UPATSkP8Q0BACRyOaZDhYcZ1ZJAsRABaaXaGWU1WPNoWRbdddnCyuVS2Qw86w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572677;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A9IOxab30lfREejTxuw1Viz1j+Em9nvulqAqjkMIj8c=;
	b=E0LMP7pq3p+pzOFaqCYGBQSFy3eG/7c4JAVmD0gPN28XrIutFLzQB/zoQTAYLWgA0mye
	 8QGqLebYFC4JbMfnUZjBJBL5lB9jiqYuKtyYEqlDOTHHngtbGI5BTKsbO8N2AdDrnZxbp
	 4mQr/x8uG2g+1/JRxs6H5yh5afWtQjp4gBofPwIXbqsmSRaZ9KEvOz7WYulLP/4vNe5SZ
	 HDRs9WvYBRz4mXISyJ+HGzjPLAoRYHam9fTLZydYmGQdRRM230XQtNXXqffY5nsvDEhC0
	 /rf+8spk1lCTDfyJvcRYS11zkgX1sCH3IIhTFprp2XpoGPa3iU/4a8KrofzyI8zma9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FICXXT8P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C668606A335
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 19:31:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FICXXT8P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E84FF1F000D9;
	Tue, 29 Dec 2026 19:31:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798572677;
	bh=A9IOxab30lfREejTxuw1Viz1j+Em9nvulqAqjkMIj8c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FICXXT8PKmDBi0L1YfcnhSjRlRzLqMQHgD6+NLSsc0iBsWzTNGpW/9vuYNCPwUZ2w
	 rM+QlS6wmMEgv6z/1u0K4ZwwkOpihZf3ZFGOSTgPcUG+4qL9wyo0KO1TV95UsXkZ1J
	 mNXYUqmaLwMVhHN4kS4JFB98eGM0MxBfCgRYyw1S+xr3pqgisY92lGMFGWolNutSdp
	 BSUqJdMAKbpfK4/2LZclsXpARSxBNgpE7jQMRS5HF7njdsI5KAmmp6+7fqFZ7zP+sw
	 19GluyrhDnhL4vFzQNOGvva8B9PXoP/Vi4MEh9seQCLrvFUsa6gp1XTIpNI0Hz+keW
	 DJbFrO0iha0gA==
Message-ID: <sashiko-outbox-292009@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: gadget: uvc: fix ConfigFS frame interval
 allocation size
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0ZXVzeiBQxYJlY2hh?= <mateusz.plecha.pl@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261229192413.711-1-mateusz.plecha.pl@gmail.com>
References: <20261229192413.711-1-mateusz.plecha.pl@gmail.com>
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
Date: Tue, 29 Dec 2026 19:31:16 +0000

> __uvcg_cnt_strm() uses sizeof(frm->dw_frame_interval) (the pointer
> size) instead of sizeof(*frm->dw_frame_interval) (the u32 element
> size) when sizing the backing buffer for ConfigFS streaming
> descriptors. On 64-bit kernels this requests four extra bytes per
> interval in each linked class backing buffer; on 32-bit kernels both
> sizes are four bytes.
>=20
> Use sizeof(*frm->dw_frame_interval), matching __uvcg_fill_strm()
> when copying the intervals. This avoids unused tail space in the
> backing allocation without changing descriptor bytes or lengths.
>=20
> Validation: x86-64, ARM64, and ARMv7 UVC builds passed. Isolated
> userspace A/B tests on extracted count/fill logic (not a live gadget
> run) produced identical descriptor bytes and lengths; ARM tests ran
> under QEMU. The code diff passes checkpatch.pl.
>=20
> Fixes: 46919a23ee87 ("usb: gadget: uvc: configfs support in uvc function")
> Signed-off-by: Mateusz P=C5=82echa <mateusz.plecha.pl@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229192413.711-=
1-mateusz.plecha.pl@gmail.com?part=3D1
