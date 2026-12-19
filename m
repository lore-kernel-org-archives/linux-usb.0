Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797691141;
	b=Oc3euL2abqGp61T2DbP3fMeDc5bukGVONzyMtOAe3bFso+4eJXuIAaPgZ3/Hpx6CSMOO
	 2MtU890Y0TAnk+U2ibnYQljlHEG0hcbIQ/3pf+VAvveVVREnygtYvpG2zJ+n1FcXCFZ9g
	 Y10jYU7whJhtwTUVgfjfAM8ykC3dnuwgFKFp5s6Xow5Iv+scet89L4rD0SXKoSzoq4e89
	 Vq+0WTkGjMQzwqfGkFbLh52e8hlmWNLU3VME2mPcRsuQpsugTlnilm6Yhtsik2Hg9XDrV
	 JimtmuwZpI9ok3gfyOlmWBquPw2SOUJMvnwjRtz6PLzlp+jQHCGnjfPtZklTmMVHGMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691141;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aXntgoAl+RQshsngI2Ze+p55sHL11yc/cfKT7UG5/xI=;
	b=XgXe2eL+chYmujW7/BN8Y9znPuEjFk6qFBk+cpe3wE3U3P1VsaYtM0FExcaSYwHrs5Bn
	 p5vF7rfzlQoMSzhJIuYXSNE2JvtYotBEwVkwwIHiuUOXRl6LER/GABBPoSnmqUOdhlUn8
	 xVTJP9I8DSD+h3IJtR68EAxKZNB4ONibADXCj0mutqF+yDBbsVKaJDNqwa3MpgT9i0YtR
	 LslXS3pvjw/vTX37PcY9rjgHOg5SYJRRN6Ct2ry3dwQvFms558HhFJYIUZytVIBLAyc9f
	 aQPRyLtxvtsq0p5pa/0N2BhBGs79lx0nHd5Jv3C6oHOIhf4/GVHH0cLmXLJKIvO6NeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V3Y3PF1H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47B98606A32F
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 14:39:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V3Y3PF1H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 064661F000D9;
	Sat, 19 Dec 2026 14:39:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797691141;
	bh=aXntgoAl+RQshsngI2Ze+p55sHL11yc/cfKT7UG5/xI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V3Y3PF1HtzTmWFBtvSpfKsw6qq8+HZucHxC890ykuyZjNeJ7CiUYFewJp4zcMBJhs
	 ukGRMuExO2D3wucp68WhwXS7mGysg0xFSvoR0M73MrLCaiYz3tRTmpw+Re6/WdZQ41
	 0BZXvuqj07VMS3fa0dQFhvQqVVVg2SwlSHMR4vaI/w4nQPmf3a+QAky6D0AiFqEPsL
	 VGE6VRSpBEv+FDANgHpWM6hZNjtKXmH7nmyFSuPuCi0jfLjuoC/CfjcDKQ1qVSmNy+
	 npF7QXXKZgMK/ni8yEAM5zjMiLY94fjnKEmtgZt6MJGzafwXn59/+Fq1VKIVppvKHX
	 Hmo2TiFd7A+3A==
Message-ID: <sashiko-outbox-279532@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: storage: Ignore UAS for Initio INIC-3639
 (13fd:3961)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hafidh Musyafa" <j5musyaf@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261219143046.8405-1-j5musyaf@gmail.com>
References: <20261219143046.8405-1-j5musyaf@gmail.com>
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
Date: Sat, 19 Dec 2026 14:39:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: storage: overbroad US_FL_IGNORE_UAS for Initio INIC-3639
  (13fd:3961)
--

commit 8b43018bfb4a5957810fb6b5aa117bdb06886b70
Author: Hafidh Musyafa <j5musyaf@gmail.com>

usb: storage: Ignore UAS for Initio INIC-3639 (13fd:3961)

This commit adds an unusual_uas.h entry with US_FL_IGNORE_UAS for the
Initio INIC-3639 USB 3.0 to SATA bridge (13fd:3961) across bcdDevice
0x0000..0x9999.

> diff --git a/drivers/usb/storage/unusual_uas.h b/drivers/usb/storage/unus=
ual_uas.h
> index d6f86d5db3bf2..4f02bc63c53c3 100644
> --- a/drivers/usb/storage/unusual_uas.h
> +++ b/drivers/usb/storage/unusual_uas.h
> @@ -104,6 +104,13 @@ UNUSUAL_DEV(0x13fd, 0x3940, 0x0000, 0x0309,
>  		USB_SC_DEVICE, USB_PR_DEVICE, NULL,
>  		US_FL_NO_ATA_1X | US_FL_IGNORE_RESIDUE),
> =20
> +/* Reported-by: Hafidh Musyafa <j5musyaf@gmail.com> */
> +UNUSUAL_DEV(0x13fd, 0x3961, 0x0000, 0x9999,
> +		"Initio Corporation",
> +		"INIC-3639",
> +		USB_SC_DEVICE, USB_PR_DEVICE, NULL,
> +		US_FL_IGNORE_UAS),

[Severity: Medium]
Is an unconditional US_FL_IGNORE_UAS entry across 0x0000..0x9999 too broad
for the generic 13fd:3961 bridge?  The failure was only seen on bcdDevice
2.00 with an ADATA SU900 SSD, while another SSD worked under UAS in the
same enclosure.

Because uas_use_uas_driver() rejects UAS whenever US_FL_IGNORE_UAS is set,
every working INIC-3639 enclosure and future firmware revision falls back
to usb-storage with .can_queue =3D 1, losing concurrent command queueing and
SATA NCQ.

Only US_FL_NO_ATA_1X was tested before disabling UAS completely.
uas_log_cmd_state() logs the timed-out CDB via scsi_print_command() right
after the uas_eh_abort_handler line, which could show whether a narrower
UAS-preserving quirk suffices.

If US_FL_IGNORE_UAS is still required, bounding bcdDeviceMax to the
observed revision (like the adjacent 13fd:3940 entry) or scoping it by
enclosure descriptors in uas_use_uas_driver() would avoid regressing
working devices.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219143046.8405=
-1-j5musyaf@gmail.com?part=3D1
