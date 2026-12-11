Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796998506;
	b=vMIYTCzE1XcYWv+49ywsYVt+fXXComK5r6kGCQ9DOpvycN/L+tUkvC1WHR00onPJxhuS
	 5fp3FrtRmKVlZY1Lehpd6uJZMmKoqC58SMwHw6Foke5amB5ZPt4siaY6RoRXa6mRFusNr
	 ohvHizY954I7Vnsn4vhKrTfvc7XL+IEku7YhnAfc/FAh6GPA9zVyKSKAL54PPn54cbcuL
	 y3VVx3b0x5sUedvAMcChSR4w7YXxAHhFLX6bG+8DTljx1dcZSytUcUMJkFA6/e6WJw5TR
	 G2FVEpXPIuA0L57IbaGfJMzCb3LgtXWmyjm/tLG/bQ6g+X3VkGKpZpgceYUuEJW0Zyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0+EdkCP/YZDcshOC7lWFiy5sfw6y2r7gH15fVMsZqKk=;
	b=VKOzhVHCvuY7/Q+ZDfUzKalaCN6hxEid5Nfx0bMnCHSnmjwHkGugJC7gPSLRN929UWIF
	 7wyyKHwB+mmLMRdBkKJ1Z6mjB7vq8otyw60uLezZBlFjSSlAYVV3tJ8va2M/+bECIABJA
	 zuulmPgujXH7PeDF3NWBLDFLGFPxIw3blKwBwBQjzg5tZaQuI4JVoEOMxS0XlAAIDPTjo
	 Zemjrh1XTpQTrV7M3ddBdiW3Mj8LsLgqI5SO0tR7092tPAu/H10Pokvw/YyQZy3bPpZqP
	 XXtqz/bhEloqvMMu4yOrwh9ljox/FUOA5PJDR1HpR3BbOYM2sMwNwzIC9FhdYFFqGOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ITexbnCX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 979B8606A331
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 14:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 979B8606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ITexbnCX
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so467168a91.0
        for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 06:15:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796998505; cv=none;
        d=google.com; s=arc-20260327;
        b=BB/LwubXhdOPZDRnr1KESqnSsuJKCtCXT2ZiGxGMmK6hxUpgXDj0+3nVWrwaZV0+P3
         N2a+sQA7ZoSyXEeDczc3uQ06UxWqi0L6KDZoYzeq5uJzdmcXdd/LfalPufg1bas9gq+y
         dU6ktqxhCuCiugQ+tazOadA9o2LVgFDMln8r5stZmMqTyw928ymWsmuT4DFwpsEUih57
         X+/hrC33KiJB7xIRpMsWsvFBRfKBysvI2lWmg9OZoT+BePzU99fNyJ1Zvv0mR35ZaDYM
         JGsTxVQsai10jQ0giRmiWiCUjTKC/Yz3PJQpHBAGxFldisG29lnR1RkcqlJ8y5wzkIwx
         T65w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0+EdkCP/YZDcshOC7lWFiy5sfw6y2r7gH15fVMsZqKk=;
        fh=8+9y99huam3WjK8jhADXf0USjxlryYM8HEhMxHCAEVs=;
        b=cIBZ8KOdWK3lyQ3tRvzoH/RRrWpB5nKr7ONOLpk3t9SvMAOSfAl9IzKSHPfsAcoLlM
         FG7N89vZDOMEnOnpMaEJbf+RmHWIUx3NfEMHYy22x7mLxtRmOwo8+SZg2WqGjEaSo3Gy
         yzjeWJD9K3niWmqft4NFSV8nWruBNihMa2xkp35F9TbKzzzd7GGXtaXLftfGzuA/PCVL
         93U+H8ONbVO0ovxNxPovZ59T/Qx4XvoJLC5hKRo12EZr0/VUeNw7qDiuFpcR84FvT9hK
         65tjIziCkrbDK+fy+19yNT8vwlK0BOaH58OI7D57hHGR+IK+/07+z2N0C7fc9v5jCFGt
         fm1w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796998505; x=1797603305; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0+EdkCP/YZDcshOC7lWFiy5sfw6y2r7gH15fVMsZqKk=;
        b=ITexbnCXJ4QG9j5tlEiFPuMIPOHxd/IFOUpDU/lSoWs7Q+7mt62VjOLNHylRQ2ifbj
         8tWkqtaYkrs7lg7NkOuNa07B9R//yiHD00WR60kidcV9jTFYewWVTyracmOT1KWNIhjP
         K01KAnBI8CyLoN1HK4A0iecgtYscV+0oGFl8U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998505; x=1797603305;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0+EdkCP/YZDcshOC7lWFiy5sfw6y2r7gH15fVMsZqKk=;
        b=hMCRDtOeNCLcAtWpzZG5lcfTHucXgd0/2GosnRB4MWZuimGo5fw/zq8kmEAN/I7Zx4
         RB8XIFBnkQTi+u6FNSZQEPFvFDZDOBU/SD1GGl/JVrWU4d1ED9owwX/0D5eO2nVBJcin
         D7BE5/VIw8hfQHLNCeVka17tZqTSXoOWJU295ObVno8XMD3+ir2wpvfpT92h8ifkQL02
         UFbiBK2Ef+jhGvFtISeVHdI+99PVOd2TRDdn4rWhFqIhose8RqdpWXHjO8i6QYDnxMXa
         Dc+Xw5E60sY9kNeLkywUKywmK4ZG/kRbefdZGfQtqXqfJj3LBzTfVDmgZKA7BeZ/bkn3
         NYMw==
X-Forwarded-Encrypted: i=1; AL+hErGReV2GAkibQKsqT+YkCTHtoUyZLkzfk5E/GbiecXhETu5KZzO/TLcWF1nHIqOO2nH9EpjAX3JxiDY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGolKNgOJvL9nsvuR3UJju6RWyn1t/4rw8UFeXhkjanMwBLJUM7
	+nk93S8xckhMUh/FeXj5LWKnyditCVz+J5cLLyRQ4N1GTlZZwg85DbkM5GYPE+PUo7bPBPTpZ3p
	h+QIV2+KD0omfy5oTxdQE17X588qLHT+wbBuRXesi
X-Gm-Gg: AZFdTZdaLnmgWHq71VTI2RnMA88azpVeU6kHv4X4p/nGAuj+rtovFkrI935pPG7uTGh
	qWXdbHFIW+rZEhIqWTrp0UG9mVpCkGtLKewxtuWWbMx6yTxzneO8C2vkFvvMLjnuSQVXdV2OQ9U
	WAHOZoSYqSXbt6E4tmudoF8RJr53/NQBy8udpGtn7hNk+7Fi2xpyO1vZzAbGQwOENNZFSgJ2H2C
	rRFEUcCMWqa9H2hhXQiHvIbku0dzJEnf/z6YP0jGEvcH9Pg6hc54wMl/SYVe4jVtBbgkks0hMlJ
	UeSSNa10SZyL6qSS9AlCHQygRdPrD1eLEz68r5I8fvN9KX9kOVy7J1aqpL6byrT+OYV2RkqaP7d
	1CrNV7i6TYzyutNxV2qTdS/BGMSRmVzWNgroWKoPo6UYW1DgrZAY9jWdmazglpyjJGYG9c+V21C
	GLz9tD7Pnl9RFB
X-Received: by 2002:a17:90b:4a03:b0:3b5:c654:bd84 with SMTP id
 98e67ed59e1d1-3b8ba803374mr2744891a91.60.1796998504843; Fri, 11 Dec 2026
 06:15:04 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209050231.387-1-luob87709@gmail.com>
In-Reply-To: <20261209050231.387-1-luob87709@gmail.com>
From: Andrei Kuchynski <akuchynski@chromium.org>
Date: Fri, 11 Dec 2026 15:14:53 +0100
X-Gm-Features: Aa3M54pOwBU6xFTNv9NU3RBaYxGqtHvkIrkBVpRxGb5gIKOkgkmXyLtr4aFRKwU
Message-ID: <CAMMMRMdam6yDOi4HOgYZwHg-zD2+De1xPnWtXTpxA2Wq-hpJgw@mail.gmail.com>
Subject: Re: [PATCH v2] platform/chrome: cros_typec_altmode: drop lock before typec_altmode_vdm()
To: luob87709@gmail.com
Cc: Benson Leung <bleung@chromium.org>, 
	Abhishek Pandit-Subedi <abhishekpandit@chromium.org>, Jameson Thies <jthies@google.com>, 
	Tzung-Bi Shih <tzungbi@kernel.org>, chrome-platform@lists.linux.dev, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 6:02=E2=80=AFAM Bin Luo via B4 Relay
<devnull+luob87709.gmail.com@kernel.org> wrote:
>
> From: Bin Luo <luob87709@gmail.com>
>
> cros_typec_altmode_work() holds &data->lock across typec_altmode_vdm(),
> which invokes the partner altmode driver's .vdm() callback (e.g.
> dp_altmode_vdm()) and acquires &dp->lock. Meanwhile, dp_altmode_work()
> holds &dp->lock when sending a VDM via dp_altmode_configure_vdm() ->
> typec_altmode_vdm() -> cros_typec_altmode_vdm(), which acquires
> &adata->lock.
>
> This creates an ABBA lock inversion between &adata->lock and &dp->lock,
> caught by lockdep in QEMU KVM KUnit testing with typec_displayport bound:
>
>   WARNING: possible circular locking dependency detected
>   kworker/3:2/60 is trying to acquire lock:
>   ffff88800a577cf8 (&adata->lock){+.+.}-{4:4}, at: cros_typec_altmode_vdm=
+0x2cb/0x650
>   but task is already holding lock:
>   ffff88800a5774b8 (&dp->lock){+.+.}-{4:4}, at: dp_altmode_work+0x96/0x7e=
0
>   -> #1 (&dp->lock):
>          dp_altmode_vdm+0x64/0x5b0
>          cros_typec_altmode_work+0xd4/0x270
>   -> #0 (&adata->lock):
>          cros_typec_altmode_vdm+0x2cb/0x650
>          dp_altmode_configure_vdm+0x144/0x1f0
>          dp_altmode_work+0x60e/0x7e0
>
> Snapshot header, vdo_size, and up to VDO_MAX_OBJECTS VDO words (when
> vdo_data is non-NULL and vdo_size > 1) into a local stack array under
> &data->lock, clear the fields, and unlock &data->lock before calling
> typec_altmode_vdm().
>
> Fixes: dbb3fc0ffa95 ("platform/chrome: cros_ec_typec: Displayport support=
")
> Cc: stable@vger.kernel.org
> Signed-off-by: Bin Luo <luob87709@gmail.com>

Tested-by: Andrei Kuchynski <akuchynski@chromium.org>
Reviewed-by: Andrei Kuchynski <akuchynski@chromium.org>

> ---
> Changes in v2:
> - Drop patches 2/3 and 3/3 as partner altmode work teardown is already
>   addressed by an existing in-review patch.
> - Copy VDO payload into a local u32 vdo_data[VDO_MAX_OBJECTS] array
>   (clamped to ARRAY_SIZE(vdo_data)) instead of a single u32, as suggested
>   by Andrei Kuchynski.
> - Drop the unrelated Fixes tag for commit 3b00be26b16a and keep only
>   the Fixes tag for commit dbb3fc0ffa95.
>
>  drivers/platform/chrome/cros_typec_altmode.c | 27 +++++++++++++++-----
>  1 file changed, 21 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/platform/chrome/cros_typec_altmode.c b/drivers/platf=
orm/chrome/cros_typec_altmode.c
> index 0d06fb2a7d0b..f94340b643f8 100644
> --- a/drivers/platform/chrome/cros_typec_altmode.c
> +++ b/drivers/platform/chrome/cros_typec_altmode.c
> @@ -41,18 +41,33 @@ static void cros_typec_altmode_work(struct work_struc=
t *work)
>  {
>         struct cros_typec_altmode_data *data =3D
>                 container_of(work, struct cros_typec_altmode_data, work);
> +       u32 header;
> +       u32 vdo_data[VDO_MAX_OBJECTS] =3D { 0 };
> +       u8 vdo_size;
> +       bool has_vdo;
>
>         mutex_lock(&data->lock);
> -
> -       if (typec_altmode_vdm(data->alt, data->header, data->vdo_data,
> -                             data->vdo_size))
> -               dev_err(&data->alt->dev, "VDM 0x%x failed\n", data->heade=
r);
> -
> +       header =3D data->header;
> +       vdo_size =3D data->vdo_size;
> +       has_vdo =3D data->vdo_data && vdo_size > 1;
> +       if (has_vdo) {
> +               size_t nr_vdos =3D min_t(size_t, vdo_size - 1,
> +                                      ARRAY_SIZE(vdo_data));
> +
> +               memcpy(vdo_data, data->vdo_data, nr_vdos * sizeof(u32));
> +               vdo_size =3D nr_vdos + 1;
> +       }
>         data->header =3D 0;
>         data->vdo_data =3D NULL;
>         data->vdo_size =3D 0;
> -
>         mutex_unlock(&data->lock);
> +
> +       if (!header)
> +               return;
> +
> +       if (typec_altmode_vdm(data->alt, header, has_vdo ? vdo_data : NUL=
L,
> +                             vdo_size))
> +               dev_err(&data->alt->dev, "VDM 0x%x failed\n", header);
>  }
>
>  static int cros_typec_altmode_enter(struct typec_altmode *alt, u32 *vdo)
> --
> 2.43.0
>
>
>
