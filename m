Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599418;
	b=wa0ZzY6A4EEZGNygr1OcsxNxQmaW3gQRH7fDAecbXSGI2gWHQ0D9EEotGZObLIH1kgIo
	 QHS2iIaH5gogg4Pxus9xjA0gFDawmZDzkptWrsB6FHcI9QWaTnvoNU3Bqot5HUuBcMfQk
	 BwopEDKocEHgu6FYwpGzMiFoSKbNLpdL2XtmErC+B6i/xspsL5M8wCwvuD/tXX6esmMTk
	 gb4Et06MPUeurp7CPPJ59x9GzJwJMPMYBHzRBC52A/oOTpYKxYBpZ9Rf/mufR4IAwy4kW
	 Ws8moSxhpq+n//H4vWaQog8mRZ2UweBur5CcQwz/SW5EaLkSRvKI8tWp41xQ86imyqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599418;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=r6D0iX4A+85n0c0jdCasanPJ2/eVRO8ELsxE3pcJYzA=;
	b=Z3DZjpBClnIqVzTIchPEdhauE5Ai3a6wXU2uzP39qiYboS+N6mAxICZw1PL5UjbrIw7n
	 RXBdXE5ppIF/OsFCqv3yksxUUSrntd3yGCWv1c00Cu0Bg8qsZVjE+MMQ/lJbMgKKgVNb5
	 M3wVhy99DMXRYEjsmvpvfFAnFaFe4QnwrmrTnP1ujS3iudqScRELW1cYKepExSKqxHFu2
	 5lk5EoKG/LAXRolSPR5OdDYNq+LwcgQajcEzTD5NnhA4uSiLWxoIH77IdFsnwR+1O2dqH
	 XHhgPyoUnbCbESYEZ748Th5MP3XcpCBf6I/Te/TwtR6TKyZiUnW8jN6vKgr7XMwvbQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VSMC7NCL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8763606A685
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 13:10:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VSMC7NCL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50A291F000DD;
	Fri, 18 Dec 2026 13:10:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599418;
	bh=r6D0iX4A+85n0c0jdCasanPJ2/eVRO8ELsxE3pcJYzA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VSMC7NCL2V5k0NtXuSRvrxoOvQSA7QhIQhOL3PCX2p62Q2oWxZYrkj6uKz6ef3dTi
	 NUG2lxSuB0xA45xHguPyRCHM3n+DALpQzHKU2elesKyFPXQ3VlYj7DM8BGk7tL/KWv
	 7hyB74C8NdrNXlJH7zfjAY3i8wqtNBpyrBm+LAuwaqWNmZCTVvsU+xFquq1vJwYA03
	 xVcXVOMMlGktrJpukfHvwNcdPGGpVX2InjrOxwUq7fz3DezMhTyo5BUBb+LyWb0mmV
	 umvKMQsi9F4H/jduyiUAFPkkCpt6Y1TrxkNK3NhrdMKkSlOYs6jSrP76cCcBL2676b
	 /jHAt9qWyunrw==
Message-ID: <sashiko-outbox-277717@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: chipidea: host: Do not bounce pre-mapped URBs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Hamamdjian" <azkali.limited@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218-chipidea-premapped-urb-v1-1-cfc615372085@gmail.com>
References: <20261218-chipidea-premapped-urb-v1-1-cfc615372085@gmail.com>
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
Date: Fri, 18 Dec 2026 13:10:17 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb: chipidea: host: skipping URB_NO_TRANSFER_DMA_MAP misses
  unaligned URBs
- [Low] usb: chipidea: host: Fixes tag cites 7ab8716713c9 instead of
  fc53d5279094
--

commit 5d33ea7cd0786deb745a59e919fe4b59b27fcc13
Author: Alexandre Hamamdjian <azkali.limited@gmail.com>

> usb: chipidea: host: Do not bounce pre-mapped URBs
>
> With URB_NO_TRANSFER_DMA_MAP the controller writes to urb->transfer_dma,
> not to the bounce buffer, which is then copied over the received data.
>
> This breaks the SHIELD Portable (Tegra114) gamepad: its 14-byte HID
> reports never change.
>
> Pre-mapped buffers are aligned and at least 32 bytes long, so skip them.
>
> Fixes: 7ab8716713c9 ("usb: chipidea: Fix DMA overwrite for Tegra")
> Cc: stable@vger.kernel.org
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>

[Severity: Low]
Should the Fixes tag point to fc53d5279094 ("usb: chipidea: tegra: Support
host mode") instead?

That commit introduced ci_hdrc_alloc_dma_aligned_buffer() without checking
URB_NO_TRANSFER_DMA_MAP, so pre-mapped URBs not 32-byte aligned (such as
sync URBs in sound/usb/endpoint.c) already hit this overwrite before
7ab8716713c9 ("usb: chipidea: Fix DMA overwrite for Tegra").

With Cc: stable@vger.kernel.org, citing the later commit excludes older
LTS branches like 6.1 that already carry the bug:

  Fixes: fc53d5279094 ("usb: chipidea: tegra: Support host mode")

> diff --git a/drivers/usb/chipidea/host.c b/drivers/usb/chipidea/host.c
> index 3862aebccb231..597ea1283a052 100644
> --- a/drivers/usb/chipidea/host.c
> +++ b/drivers/usb/chipidea/host.c
> @@ -416,7 +416,8 @@ static int ci_hdrc_alloc_dma_aligned_buffer(struct ur=
b *urb, gfp_t mem_flags)
>  {
>  	struct ci_hdrc_dma_aligned_buffer *temp;
> =20
> -	if (urb->num_sgs || urb->sg || urb->transfer_buffer_length =3D=3D 0)
> +	if (urb->num_sgs || urb->sg || urb->transfer_buffer_length =3D=3D 0
> +	    || (urb->transfer_flags & URB_NO_TRANSFER_DMA_MAP))
>  		return 0;
>  	if (IS_ALIGNED((uintptr_t)urb->transfer_buffer, 4)
>  	    && IS_ALIGNED(urb->transfer_buffer_length, 4))

[Severity: Medium]
Can unconditionally skipping URB_NO_TRANSFER_DMA_MAP leave unaligned or
unpadded pre-mapped URBs unbounced on CI_HDRC_REQUIRES_ALIGNED_DMA hosts?

In drivers/usb/core/devio.c, proc_do_submiturb() sets
URB_NO_TRANSFER_DMA_MAP with transfer_dma offset by the user buffer
address inside the mmap'd region, while find_memory_area() checks only
byte-granularity bounds.

On Tegra, where DMA writes full 32-bit words, an unaligned offset or
non-4-byte-multiple length at the end of a sub-buffer or page can fail DMA
or overwrite adjacent memory.

The commit message claim that pre-mapped buffers are aligned and at least
32 bytes long also does not hold in general; for example,
sync_ep_set_params() in sound/usb/endpoint.c submits 4-byte pre-mapped
URBs.

Checking urb->transfer_dma alignment and either bouncing unaligned
pre-mapped URBs (saving/restoring urb->transfer_dma and temporarily
clearing URB_NO_TRANSFER_DMA_MAP when urb->transfer_buffer is valid) or
rejecting them would avoid bypassing the hardware alignment requirement.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-chipidea-p=
remapped-urb-v1-1-cfc615372085@gmail.com?part=3D1
