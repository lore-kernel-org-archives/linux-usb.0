Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508736;
	b=0GtYl2yzmbtbEBEsExdi1yUtnESDJs3aRD3ygPuBd+fmcKrWxHQXBiSgnhDiR77ymG0k
	 hNNwHFayUwzPhHkGBrCqHTA/wOQbSR8+gVUb6CjYmreEKdnextLk5BQXoM7HWQ411mVuF
	 5Cc0qS7tFOVgptcz6GO42QhVJ3p2UIsJRbKzLehHUAnbv7J02QQKhARomIEwskCDl0yZ3
	 acQ+2E8kaG7dQmvKdxGUfP4sj71eC64x4k+yGrtgvWL8rN251fIMkQxe4wfUjrVs7crw8
	 qLsEzg4Obpo9VemimCFw0WEgX9s39DiFCxCgwSYan5E0BmXhNoMM4y2zKhtEN6iqxkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508736;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6pSvRlS3kArKHJ4DS6tZPiBEGOy8JBEGFbZcW/d/RNE=;
	b=mEEMkIG9vKk2IbnKz/SVS22whN/PaxCvUmz+TwziJcKTA/Wc7M7MLpuxWPLgqL/2DdJH
	 nIRurz1Hk+TB4mLCs9oeIogeGoWFLU6gzinZZaDkEFNR5Hy4P5jM4YhnEhCpyBiTkS8o4
	 MjV6hWX3ie5EHs0cSYy0zAkVjowiW9N3Pgqy8M3Zu3KdgBX2kGavsvjipdv6yCxVdxFZj
	 1AKDw/MiaYC9odoGyETYcerV+GVwqTbSM2J6rAnEQFCZ4YKE+GHGXNvMNhY6QLCJRRSSz
	 CeLrnS56bdICbnlqtnVVgfprkpyooo1DzR3m2ozKB1PALbbvfiny93zdPyn04DOc5Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YMiQ/lRa";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95960606A31D
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 11:58:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YMiQ/lRa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 099C21F00936;
	Thu, 17 Dec 2026 11:58:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797508736;
	bh=6pSvRlS3kArKHJ4DS6tZPiBEGOy8JBEGFbZcW/d/RNE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YMiQ/lRa2XaY5YPvqGcaV0lhj7OQ2bMT1hf28XxETA9/BvXAFsED2tXGRmQpXTefP
	 /176xwvW/xhXFANRVaKD+FrWL1TbFE8hnmvQyp3iLutGavICDA7T0ihschBqRwkAFn
	 t4V3H2+1vwsGn6MrSAe6fIWDRizAqZ0ULOJG8EL1m3w7PJP2lGxp39R38I2g3Xd5qD
	 ZxOQ0pFYdPNfw+qP5kMja/mrzyaIHQrfC0zoJeTkenNd96+1AiBRSz+U4SrVQ+J5uG
	 ypnZ05yK/u2aZTfMdiV5AZwQW9bS4GD1gUaxQw/OFE4HwXuGkHRbeJI1YxIq+HtCHP
	 fu3lNMRvSStRA==
Message-ID: <sashiko-outbox-275181@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] usb: xhci: Use Event Data for isochronous IN on
 ASM2142
Reply-To: sashiko-reviews@lists.linux.dev
To: hi@yasunobu.dev
Cc: linux-usb@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <179750766584.7.834255649255072033.1869204451@yasunobu.dev>
References: <179750766584.7.834255649255072033.1869204451@yasunobu.dev>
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
Date: Thu, 17 Dec 2026 11:58:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: xhci: double-inverted actual_length on stopped short Event
  Data TD
--

commit 5af679439162b74acdb087bfb615a92e76507a47
Author: hi@yasunobu.dev <hi@yasunobu.dev>

usb: xhci: Use Event Data for isochronous IN on ASM2142

This commit adds the XHCI_ISOC_IN_EVENT_DATA quirk for ASM2142/ASM3142
controllers to append an Event Data TRB to SuperSpeed isochronous IN TDs
and decode the transferred byte count from Event Data transfer events.

Link: https://lore.kernel.org/linux-usb/20261122235325.3526f7bb.michal.peci=
o@gmail.com/

> diff --git a/drivers/usb/host/xhci-ring.c b/drivers/usb/host/xhci-ring.c
> index 6c4f4bcd11493..323c8416bf5c7 100644
> --- a/drivers/usb/host/xhci-ring.c
> +++ b/drivers/usb/host/xhci-ring.c
> @@ -2479,6 +2479,9 @@ static void process_isoc_td(struct xhci_hcd *xhci, =
struct xhci_virt_ep *ep,
>  	requested =3D frame->length;
>  	remaining =3D EVENT_TRB_LEN(le32_to_cpu(event->transfer_len));
>  	ep_trb_len =3D TRB_LEN(le32_to_cpu(ep_trb->generic.field[2]));
> +	/* Event Data reports the bytes transferred by the TD, see xHCI 4.11.5.=
2 */
> +	if (le32_to_cpu(event->flags) & EVENT_DATA)
> +		remaining =3D requested - min(requested, remaining);
> =20
>  	/* handle completion code */
>  	switch (trb_comp_code) {

[Severity: Low]
Can this double-invert frame->actual_length if a COMP_STOPPED_SHORT_PACKET
event arrives with EVENT_DATA set?

Further down in process_isoc_td(), COMP_STOPPED_SHORT_PACKET already treats
remaining as the transferred byte count rather than residue:

drivers/usb/host/xhci-ring.c:process_isoc_td() {
    ...
	case COMP_STOPPED_SHORT_PACKET:
		/* field normally containing residue now contains transferred */
		frame->status =3D 0;
		requested =3D remaining;
		break;
    ...
	else
		frame->actual_length =3D requested;
    ...
}

If a non-conforming controller sets EVENT_DATA on a cancelled isochronous IN
URB, frame->actual_length becomes frame->length - min(frame->length,
transferred) instead of transferred, reporting unwritten or stale DMA buffer
bytes as received data.

Skipping the EVENT_DATA conversion when
trb_comp_code =3D=3D COMP_STOPPED_SHORT_PACKET avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179750766584.7.8342=
55649255072033.1869204451@yasunobu.dev?part=3D1
