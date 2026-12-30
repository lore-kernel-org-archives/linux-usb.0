Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798614203;
	b=Q1R/KRRGnRBvfA8tcMCFKldgdNrTjZi8udT+jJ87fGqzDCLaUfps+dNgEr+3P23+mxWF
	 vAXqbCVqHdPdljSEQGKrd5G8IzRD57xagzQ41c4X7CiJlAwvy1KUcQ+BoDJ9k6OAjTMUe
	 PsBmPFbNIsBKQ097HuYzf4rXJFm+fxAp12krJNunbkgNjCxOKt/n9Ouk1kZMrTi6msEgc
	 6hPBq0SuTgSL/FIQgXqrS5Z1oioc+U+CZARktzQUeCWXJOekdaFGUntJ8NO4wIZTVnYaf
	 qbD5eEKE+UflkVTU3vHXjsL/1xGx6csUhy6dSYOkIb/2H0zrFNj+zyb3/7j5Mk9y2LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798614203;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zEBAcPKIIjn58+hoe+ZJC9DSSvLexsp4QnS5Z4hYdOY=;
	b=U1B4NmIQgUq21infJeqOBFvaL74OIaopbr8ygbO5Rxx7HF8AmR5a+qoDEYRZCpDuhVcI
	 DyA0uv24R/5B725pZ/qRbJGaox1OBGzGdnW7QFEQiXy25L9r7sxS3I6SJY4blcBm0MM3K
	 +2XOh3r83VOwVjAxe6qpgJVgs1v5AqL10V4jQy3o++s7MpOGXvXC07XT7V0anXzGhQ3Sq
	 wyl0nzGwwuYb+0bPUyMJcejSNwkZfrhAm1UcCE0bkpxYI0KhroFoVyUVxH/h8ZVzb+WZu
	 LaZnxexRldlaXveHwEZa25d0zW8TTRx9pBx2jZCCBd5yRiF2kndf9Cv7RxeYfzEnjcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RyYgE1PD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A634606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 07:03:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RyYgE1PD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10A551F000D9;
	Wed, 30 Dec 2026 07:03:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798614203;
	bh=zEBAcPKIIjn58+hoe+ZJC9DSSvLexsp4QnS5Z4hYdOY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RyYgE1PD4OHouXey5KGTvBOrLKSCtjwdPEczCE0/2HqREh2GguPpB8gorrb2qjeBU
	 EXIHczKXu/okonvcRQ7kmI+oYO90n/PS/7ecJobr5xCe4XQVXCnhC7t9W8KP0VZy5j
	 Rp10NoVPhyvyYG703JjApzNJ5U/u/07Fk18JWr4SAfod4yRVVjhIpZ/ha1LM/Dj2b1
	 Sr43l9QGbGk9P3G040IMx9u7pk1oLkmuQhvtrjxnIQEKsWPKZql1x+RZVGA+xcEZLU
	 cZHtyowAJJ4ovzUrTpqnRKniDh6e6ngFSsUmNp2LW5AwUbdoqsGNksjAMv+Nf2Wkpm
	 pwh1A9i8DhyHg==
Message-ID: <sashiko-outbox-292405@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: typec: ucsi: acpi: Add quirk for ASUS Zenbook S 16
 UM5606WA
Reply-To: sashiko-reviews@lists.linux.dev
To: exioz <l1ax@pm.me>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261230-ucsi-um5606wa-quirk-v1-1-e7c076e38e94@pm.me>
References: <20261230-ucsi-um5606wa-quirk-v1-1-e7c076e38e94@pm.me>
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
Date: Wed, 30 Dec 2026 07:03:22 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ucsi: acpi: 3-PDO cap in ucsi_zenbook_s16_sync_control()
  drops PDOs 4..7
- [Medium] ucsi: acpi: stack OOB read in ucsi_zenbook_s16_sync_control()
  when len > 16
- [Low] usb: typec: ucsi: unconditional PDO byte shift breaks fixed
  UM5606WA BIOS
--

commit 378468f8058173b82a3025ce52d89bb69a604921
Author: exioz <l1ax@pm.me>

usb: typec: ucsi: acpi: Add quirk for ASUS Zenbook S 16 UM5606WA

This commit adds a DMI quirk and sync_control wrapper for the ASUS Zenbook
S 16 UM5606WA to advertise PDO details, fix the reported PD revision, and
strip the leading byte count from GET_PDOS responses.

> diff --git a/drivers/usb/typec/ucsi/ucsi_acpi.c b/drivers/usb/typec/ucsi/=
ucsi_acpi.c
> index e685b65d06abd..547d2f39b3d21 100644
> --- a/drivers/usb/typec/ucsi/ucsi_acpi.c
> +++ b/drivers/usb/typec/ucsi/ucsi_acpi.c
> @@ -249,6 +249,69 @@ static const struct ucsi_operations ucsi_dell_ops =
=3D {
>  	.async_control =3D ucsi_acpi_async_control
>  };
> =20
> +/*
> + * ASUS Zenbook S 16 UM5606WA (UCSI 1.1): GET_CAPABILITY reports no opti=
onal
> + * features and PD revision 0x0030, but GET_PDOS works. CCI always repor=
ts 16
> + * bytes of data. MESSAGE_IN starts with the byte count of the PDOs that=
 follow,
> + * except for partner Source Capabilities, which start at byte 0.
> + */
> +static int ucsi_zenbook_s16_sync_control(struct ucsi *ucsi, u64 command,
> +					 u32 *cci, void *val, size_t len,
> +					 void *msg_out, size_t msg_out_size)
> +{
> +	struct ucsi_capability *cap =3D val;
> +	u8 buf[16];
> +	u8 *pdos =3D buf;
> +	size_t n;
> +	int ret;

[ ... ]

> +	if ((command & UCSI_GET_PDOS_PARTNER_PDO(1)) &&
> +	    (command & UCSI_GET_PDOS_SRC_PDOS)) {
> +		for (n =3D 0; n + 4 <=3D len && get_unaligned_le32(buf + n); n +=3D 4)
> +			;

[Severity: Medium]
Can this loop read past the 16-byte stack buffer buf when len exceeds 16?

Unlike the else branch, the loop checks len without bounding against
sizeof(buf).  If a UM5606WA BIOS update reports UCSI 2.0 or newer,
ucsi_cmd() in drivers/usb/typec/ucsi/debugfs.c passes len =3D 24 for
UCSI_GET_PDOS.

With four non-zero PDOs, get_unaligned_le32(buf + 16) and the later
memcpy() read up to 8 bytes past buf, triggering a FORTIFY_SOURCE panic
or KASAN stack-out-of-bounds error.  Clamping the loop bound to
min(len, sizeof(buf)) would prevent the over-read.

> +	} else {
> +		pdos =3D buf + 1;
> +		n =3D round_down(min3((size_t)buf[0], sizeof(buf) - 1, len), 4);
> +	}
> +
> +	memcpy(val, pdos, n);
> +	memset((u8 *)val + n, 0, len - n);
> +	*cci =3D (*cci & ~GENMASK(15, 8)) | ((u32)n << 8);

[Severity: Medium]
Does capping n at round_down(sizeof(buf) - 1, 4) silently truncate
capability lists with four or more PDOs?

With a 16-byte buf, sizeof(buf) - 1 is 15, so n is capped at 12 bytes
(3 PDOs).  In drivers/usb/typec/ucsi/ucsi.c, ucsi_get_pdos() requests
UCSI_MAX_PDOS (4) first and returns early when fewer than 4 PDOs come
back, skipping the follow-up request for PDOs 4 through 7.

Any port or partner sink advertising four or more PDOs will have PDOs 4
through 7 dropped from sysfs.

[ ... ]

> @@ -264,6 +327,13 @@ static const struct dmi_system_id ucsi_acpi_quirks[]=
 =3D {
>  		},
>  		.driver_data =3D (void *)&ucsi_acer_ops,
>  	},
> +	{
> +		.matches =3D {
> +			DMI_MATCH(DMI_SYS_VENDOR, "ASUSTeK COMPUTER INC."),
> +			DMI_MATCH(DMI_BOARD_NAME, "UM5606WA"),
> +		},
> +		.driver_data =3D (void *)&ucsi_zenbook_s16_ops,
> +	},

[Severity: Low]
Will matching all BIOS versions of UM5606WA break PD capability
reporting if a newer BIOS fixes the GET_PDOS layout?

Unlike the pd_version =3D=3D 0x0030 check in the GET_CAPABILITY path, the
GET_PDOS else branch unconditionally skips byte 0 and treats buf[0] as
a byte count.  On a spec-compliant BIOS, byte 0 is the low byte of the
mandatory vSafe5V PDO, so shifting by one byte corrupts the PDOs.

ucsi_get_pd_caps() then discards the port and partner sink capability
lists.  Gating the shift on the buggy firmware signature (such as
missing UCSI_CAP_PDO_DETAILS or pd_version =3D=3D 0x0030) would avoid
breaking fixed firmware.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-ucsi-um560=
6wa-quirk-v1-1-e7c076e38e94@pm.me?part=3D1
