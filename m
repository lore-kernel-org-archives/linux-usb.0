Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798409676;
	b=nATBTor+I+9z/2dT6o1xN9SAtt+dxdKjFHb9WgvKMGIjjRtSUKbPJz4NS+ibHfptDS9g
	 dpDoLsEWaZfptkEUuBXrYw21VC7YStYrJU6S1jEUlPq0LP+QsxCwWmDzxdWe0lgcRRcst
	 Vcnr4mQt4J7QeOgsnLo567ARDma08Ssi0VTLQ7gwkhNFWiDqBUtzct7QFVE299ooqOHCI
	 xErWftdYn3Nvm+S3m6tcxcZEUZ/EhaKniJcOVYnl9qzMMdHMPiG5gch8SPDU8cQAa+2Na
	 INX+D58yFfddQvcS78xoIPQlsuD0GHZUuDh57EMY5UggcuDonfdRCOXoofNxW89PeCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798409676;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Op/WOY73ODwxbCv+mQIwqDo4LZwGKEEXrteaSRm1ov4=;
	b=mjhtNNToIL6bsEprNmyL7hDfrPU4YLbjjDbJqEdCWSufR5PMa6KLZkh8U0aSSnGKTay+
	 Qco4EAn4Qvbs3Ov0446idL1YOO9q8WQKQvrMvOFNUdHuWGJOYkNTcjop0xmivoSv9sG1x
	 Mt2XnOMRJfaEvTCBKVIch83nsSj+P9jTZDpnuN2B7Xio50PhZF0aPzm+ypcWGDcPgV5Id
	 yuLomftYQtciDdEbzIkj4lcZ3AEKNograrba1pBUWe9MnAQbPxhg+lLLYmMeUgkMXw4hb
	 UX817E3lCrzDYyFfIX8cPE0ObmU8nTHnTe4y8rlyd/MziqL7rMFe3V79PYupaLo1mug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oqe9wbKV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D691E606A31F
	for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 22:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oqe9wbKV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 530241F000D9;
	Sun, 27 Dec 2026 22:14:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798409676;
	bh=Op/WOY73ODwxbCv+mQIwqDo4LZwGKEEXrteaSRm1ov4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Oqe9wbKVnj1k8TCW0B88GrecE8or8mpJEvm72Kzp36aFDMpzqQeCl9C1PuUK9gq38
	 9/RpGf0599sj1w4yp/fiem/2+5ioAYZbU5NEI8rfok5yOtG8VYCD6yuYPw/N+ENSOC
	 ATLH/el5jAIjc+wDBw+8a6UVgSyIC5ukXtE5JvkRXFoRz9BR1/GH2ztJGMrnQSNC0s
	 LAr6E1fG+HT+KgCZklOQ72saINHwSjsZ7Jq3fK849yIa68EOigkCrInApYFizvUFLb
	 7I5IV7LHQyzx79lOrd0Muo+I3ck/DtUhHjLyRcev55HSvUFNDfKNaNc5v0dC5Pf7m2
	 pmRfX0R2ea8og==
Message-ID: <sashiko-outbox-289827@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] usb: storage: alauda: bound media-ready polling in
 alauda_init_media()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daniel Owens" <dowens@arescorporation.com>
Cc: =?utf-8?b?bGludXgtdXNiQHZnZXIua2VybmVsLm9yZw==?= <linux-usb@vger.kernel.org>
In-Reply-To: <PH1P110MB136312EB9CBDB910770A8EABDA23A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
References: <PH1P110MB136312EB9CBDB910770A8EABDA23A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM>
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
Date: Sun, 27 Dec 2026 22:14:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: storage: alauda: alauda_check_media() swallows init
  timeout error
--

commit dcc193e2f9b9eb269cc18f5d1af8489ba603ae70
Author: Daniel Owens <dowens@arescorporation.com>

usb: storage: alauda: bound media-ready polling in alauda_init_media()

This patch adds a 5-second jiffies timeout to the media-ready polling loop
in alauda_init_media(), returning USB_STOR_TRANSPORT_ERROR if the device
never sets the ready bit.

> diff --git a/drivers/usb/storage/alauda.c b/drivers/usb/storage/alauda.c
> index 5493f25a70d67..7dd9dd007ccfa 100644
> --- a/drivers/usb/storage/alauda.c
> +++ b/drivers/usb/storage/alauda.c
> @@ -376,17 +376,32 @@ static int alauda_reset_media(struct us_data *us)
>  		command, 9, NULL);
>  }
> =20
> +/*
> + * Wall-clock budget for waiting on the media-ready bit. Reporting ready=
 is
> + * a short hardware operation, so this is generous for a working reader =
and
> + * stops one that never reports ready from polling for the lifetime of t=
he
> + * command.
> + */
> +#define ALAUDA_READY_TIMEOUT_MS		5000
> +
>  /*
>   * Examines the media and deduces capacity, etc.
>   */
>  static int alauda_init_media(struct us_data *us)
>  {
> +	unsigned long deadline =3D jiffies +
> +			msecs_to_jiffies(ALAUDA_READY_TIMEOUT_MS);
>  	unsigned char *data =3D us->iobuf;
>  	int ready =3D 0;
>  	const struct alauda_card_info *media_info;
>  	unsigned int num_zones;
> =20
>  	while (ready =3D=3D 0) {
> +		if (time_after(jiffies, deadline)) {
> +			usb_stor_dbg(us, "Media never became ready\n");
> +			return USB_STOR_TRANSPORT_ERROR;
> +		}

[Severity: Medium]
Does alauda_check_media() swallow this USB_STOR_TRANSPORT_ERROR return?

drivers/usb/storage/alauda.c:alauda_check_media() {
    ...
		rc =3D alauda_init_media(us);
		if (rc =3D=3D USB_STOR_TRANSPORT_GOOD)
			MEDIA_INFO(us).media_initialized =3D true;
		info->sense_key =3D UNIT_ATTENTION;
		info->sense_asc =3D 0x28;
		info->sense_ascq =3D 0x00;
		return USB_STOR_TRANSPORT_FAILED;
    ...
}

Because alauda_check_media() converts the timeout into
USB_STOR_TRANSPORT_FAILED with UNIT_ATTENTION (0x28/0x00) while leaving
media_initialized false, usb_stor_invoke_transport() never fails the
command with DID_ERROR or resets the transport.

Upper SCSI callers such as scsi_test_unit_ready() and sd_check_events()
then retry on UNIT_ATTENTION, re-entering the 5-second polling loop on
each attempt and even reporting media present with
DISK_EVENT_MEDIA_CHANGE.  Propagating USB_STOR_TRANSPORT_ERROR from
alauda_check_media() when alauda_init_media() fails would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/PH1P110MB136312EB9C=
BDB910770A8EABDA23A@PH1P110MB1363.NAMP110.PROD.OUTLOOK.COM?part=3D1
