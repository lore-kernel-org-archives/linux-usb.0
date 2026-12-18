Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586475;
	b=utbWsExm8S395u939hrgm9TXkingJdBjwtawiVaVJ2nW5a+9A/qE2SD0exKzNGknUvOL
	 37HV4iDNBQE1jZDSqkRtp1DjAZUDUd7iE2mS8ddAt/r2kOoaHlMdLRH+lOcO47KQGDNAm
	 O/9mpIT8z+oxGMdwpnB4Kdxh10mwy+BEb0hNyJcztsiqBrsq9Rp1FVjavteBN667+klAa
	 CGri1VcWQiAW8zRy5TbVb+yX5zKCBX3/yD2VEe0ZbtHVPNPUQml6rSjwkSHkdpTLEdHGH
	 V35MoVXUj09uZ9JfOxq8lNKohl8kPR1o5iU7ZKB31Qh04wCoxFuCn0QpzVtA6wMTI/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586475;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0lIdmDc04t2X1wNrw0oH0gXdtmusFtzJpG0onkt2Ncg=;
	b=qHkwS5l5fd1ajLMux5SbMW3kyKjVyJ9lAaXQDD8nEBajgFLUagHvEQ0PQHM9cUR1F+hu
	 75TI76jZxc8uFrpjTXYwLVyCkTqAk/N/jZoIBo+2Je4BDTKtBm2ry3JFYVtx4FCo4Whd0
	 jxh2Pzor9BKPRvxkz3tXy8re8Edg/UnujUIa1plfzThyR+jfmGUqduyy/TUns3xWdcFNY
	 k0hpYxrUvDEC6I6E8E7MWyrHadmtw5S2slnO2JiNJBuzJH9QGyzsJ2K4ipdg/hTtdqq/S
	 netqFG7GqW8/a+0S0xmEIJ6o2EnXScQwXzVePglk7z8fN08jqxCmiRjwwRw4kB0YnSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LjuP1DrZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ABEC606A33E
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 09:34:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LjuP1DrZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B37E11F000DB;
	Fri, 18 Dec 2026 09:34:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797586474;
	bh=0lIdmDc04t2X1wNrw0oH0gXdtmusFtzJpG0onkt2Ncg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LjuP1DrZT6XL4Gf7WmKVu329zCxJVUvdVac2ttcQl06AUTslTFPvk6/xr2aPSHNOj
	 g/3pnM3XrZ49BKkg2WTdcT/TTXGtrKdgh0bSy+wp3DrWGnRtYhqEQUGnQSRigXLMiI
	 SDHzSSkj94Q0cJUZ19rRs/pHenaK7yjqTRrgbdfGrdZhTI3Vy+qFuXaUm5wArc4NSb
	 9FAxcCQ2kg6s0q02T2WyDkMYljkM2izErb/ijZnS46zl7dy1uBpyliYhMvxsFE0afn
	 CzhCfN3GR2jD0JfS7AuutIoUdKyo0KwCjcyQ1zgNl+6586aqDPKxlak6hhA2NZtvUH
	 jWoXqV5sMHnLQ==
Message-ID: <sashiko-outbox-277186@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] usb-storage: Fix MODE SENSE response truncation on
 TEAC UF000x
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kassie Frisk" <kassie@queercoded.lgbt>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218092512.13167-1-kassie@queercoded.lgbt>
References: <20261218092512.13167-1-kassie@queercoded.lgbt>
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
Date: Fri, 18 Dec 2026 09:34:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] usb-storage: 192-byte MODE_SENSE_10 page 0x3F exposed to
  firmware bug
- [Low] usb-storage: hardcoded VID/PID check in usb_stor_ufi_command()
--

commit 1da5a5add3f826e0bf42fe1aa1c9be2675ba0d0f
Author: Kassie Frisk <kassie@queercoded.lgbt>

usb-storage: Fix MODE SENSE response truncation on TEAC UF000x

This patch updates usb_stor_ufi_command() to stop clamping MODE_SENSE_10
allocation lengths to 8 bytes for the TEAC UF000x floppy drive
(0644:0000, revision 0200), clamping only lengths above 255 bytes to
0xff instead.

> diff --git a/drivers/usb/storage/protocol.c b/drivers/usb/storage/protoco=
l.c
> index 0cff54ad90faf..b9182d50fd87c 100644
> --- a/drivers/usb/storage/protocol.c
> +++ b/drivers/usb/storage/protocol.c

[ ... ]

> @@ -85,10 +87,24 @@ void usb_stor_ufi_command(struct scsi_cmnd *srb, stru=
ct us_data *us)
>  		srb->cmnd[4] =3D 36;
>  		break;
> =20
> -		/* again, for MODE_SENSE_10, we get the minimum (8) */
> +		/* Handle MODE SENSE allocation length compatibility. */
>  	case MODE_SENSE_10:
> -		srb->cmnd[7] =3D 0;
> -		srb->cmnd[8] =3D 8;
> +		if (le16_to_cpu(us->pusb_dev->descriptor.idVendor) =3D=3D 0x0644 &&
> +		    le16_to_cpu(us->pusb_dev->descriptor.idProduct) =3D=3D 0x0000 &&
> +		    le16_to_cpu(us->pusb_dev->descriptor.bcdDevice) =3D=3D 0x0200) {

[Severity: Low]
Should this device match live in unusual_devs.h rather than being
hardcoded in usb_stor_ufi_command()?

drivers/usb/storage/protocol.c is a generic protocol translation layer,
and per-device quirks in usb-storage are matched at probe time through
unusual_devs.h (for example via an initFunction that installs a custom
us->proto_handler) rather than checking USB descriptors on every command.

Matching only bcdDevice 0x0200 also leaves other revisions of this TEAC
0644:0000 drive, such as the 0x0100 entry already in unusual_devs.h,
still truncating MODE_SENSE_10 responses to 8 bytes.

> +			/*
> +			 * TEAC UF000x ignores the upper byte of
> +			 * the MODE SENSE allocation length.
> +			 */
> +			if (srb->cmnd[7]) {
> +				srb->cmnd[7] =3D 0;
> +				srb->cmnd[8] =3D 0xff;
> +			}

[Severity: Medium]
Can letting 192-byte MODE_SENSE_10 requests for page 0x3f through break
write-protect detection during sd_revalidate_disk()?

slave_configure() sets use_192_bytes_for_3f for UFI disks and leaves
skip_ms_page_3f unset without US_FL_NO_WP_DETECT.  sd_revalidate_disk()
then calls sd_read_write_protect_flag() and sd_read_cache_type() with
192-byte page 0x3f requests (cmnd[7] =3D=3D 0, cmnd[8] =3D=3D 192).

Previously those were clamped to the 8-byte header, so the page 0x3f
body was never requested.  Now the full request hits the drive's
unaddressed page 0x3f firmware anomaly, which can make
sd_read_write_protect_flag() treat a write-protected floppy as writable.

Keeping page 0x3f clamped to 8 bytes would avoid that regression unless
write-protect detection is verified with write-protected media.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218092512.1316=
7-1-kassie@queercoded.lgbt?part=3D1
