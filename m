Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798046912;
	b=Iw/ASP593cQmCkp0c4mlCe95K78oJ4VXDmM9ja8FO8LN07TuFL0UKVVzBkvkhnWdlNaB
	 NUZv0mLm+vIY+JMB8slpgHN1SS1HSDPgkfI8iWL588M8vs7Ncjq5ol5D88ohMNqoT3dxS
	 t8Eh9XyNQ3w9rqepCaxTAbWBTp/Y7BjjrUmnBokhcgcQzjOKJaOMr9DUVXDeK/CKZ4XSX
	 oeNpniheo9zdWLHSlnEuiSa3at0h5Gq0R+YbQeEjpsig9wT5TNJBry+3gEWItK+Wt6njO
	 uFsbotqmQnXqNHDg2suk2WUQr/BS18qmjQsDDlw6QRUIoK8Q9K9PbCH7EemvC7j917w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ESM4b1UTsIpTl10I8XvOMnt1RT27wLfEHtPQHKZhX1A=;
	b=jhVtEQ6kFG9Wuj/NHJuw7MghnRezeIcYfQ6yp9LQLp3DHiJhBSRX5LIF1Isrb57kyM7y
	 SrY3e5qEHK3xOeQoikE3XI9E+GJH9WwQGRxoElmEfxISk/bLYeZlgCXa4MFb4hXwl/ts5
	 MweCz3/7WgE/PNK6U1ANf+lFmtebmavlmyES5+5YcVg3iR5pF8BEzC8k7R30i4K6JfIgB
	 ijLFuYct1/srXAqqB7aoabieQ0WdX6XbEPC3yIA0zF0vJxUTKc3ydXP0IPxcekTuIoXwJ
	 dCwmciJWHPoT87e0IbtY8Q3gcwHZb37+lv2BTQMeUTWoCfgipkwb1ndvAKI5pmaskVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=siGYJA62;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B654606A31A
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 17:28:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B654606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=siGYJA62
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c56ac34384bso347226266b.0
        for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 09:28:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798046911; cv=none;
        d=google.com; s=arc-20260327;
        b=Akhh4s0CLlrHuTv39sZW/F24Uo9g/EmvYSJRXI5o1CpVHXJWZiuPPpk5H4yWpYc2hX
         B6/JlZ8Y9YGRCK+KYb269ky3CgfcLRcuz6LfBdvIxZLyoReB3LZAnD+MFIZ/ymAWol78
         Hang+PWgnngwo131NHj6nya0t37T94msT8q9KwtWy0aNLWyov7zLRU2og+4zFEc+At1B
         aBRC37IxKvTZfDXAU32PEVyklhBTD4rk8D85rIE7Rj54csvwTwvAzEx4nmu2ox0+hB3u
         QjBObPCZtyJmb5mvwIPpOKnG4dHOjWSJ4nC3YTIszB29os2dnivMn1P/KxTdnAh0bPkr
         PSRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ESM4b1UTsIpTl10I8XvOMnt1RT27wLfEHtPQHKZhX1A=;
        fh=UrFUhOSbDdpptazkUHVCB8mH6/KtAhOQ9nrh/u5t2WE=;
        b=ZUENvHn1smYPATKgf6GAi1x7OK8TJXf10zNVsHWzM5zdz+nnpaQJQ7fzpv6D79tM+h
         CH3Ksyg6awVysITBhvzK9Ry9eW7kE8np/IwWs1GO7+qdplbBDztQf3I1t5Fg2+w5KQdE
         wgXCSiThba4E9cOogylY8wDL/ikdHe4uLW3lLatYNbx3mAF1qQBuBiHG6/Gga5Y1fI+e
         C2Bgp+7GEbCuBHkwAaRgc2uPVOdQneTr2CeZnu/AoTS4pUIV2yGjYZmi4P/ujUmy5HTJ
         uBWv22KPw5pEYHJ/dTcza1p4ys+ie/peNpYJdvxuBgxaUpeZR20RPT+YII58KFNjUP5F
         +OYQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798046911; x=1798651711; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ESM4b1UTsIpTl10I8XvOMnt1RT27wLfEHtPQHKZhX1A=;
        b=siGYJA62yfpaRFHAv6XDzk1b+MXuztn1AhWgtjXp5yoFcqWG3yE/ulYhQathlkNK7u
         rFlXYvY4G54624UlJ3zHUxfHLvVp1orV2zQuvXOFipH5/FYC9lE8z3LhoZpUb9snod5K
         rfUAP0ZAJD7MKv+37Z5Ht1h3TV3DJJRUBZPltDpsBaTdMQSOaLHzkqUU4DBBhTiavQdZ
         i/z1iPG/GKvOM9a2W3CZObEA1jN+ZKddP76m1M3gZ5kBASDEM1niiPqwsTWcNejdkaw8
         9aRbOvLGBR8bPjDlLBOExyW0jXmaAAc7x48mlZPB/MKdb5e+uKCIhLlR1BSQAasqHKsg
         Ltlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798046911; x=1798651711;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ESM4b1UTsIpTl10I8XvOMnt1RT27wLfEHtPQHKZhX1A=;
        b=eRw8m/BpiSrK+l4G2rHOGEWKZ3vRSm3Rzakw9yWmQ9B611CL61v79GncSmHDNcLvJT
         zS+8DOVg8fjvAHoO1kqxjcyS8TRZZ85u+I1GqCtS+zz8qHkovqkcomPIfsWVxT9xqSnt
         273CzJSUV8hSgWHumFoeoXFbJ3oolpFn3mKdYLBcp0Hc0ZlC8KiueDtgAlrirapGvQex
         qP9UDvvRXOE0VS0etwwy7d/gEFLryoQRJWmgCLP0/UeQvBCqGYbQ854/mo1waHJhWCFb
         9eniV3c60pZrOAJhmNPxJdwOwFLHLGLaH1Ga5om0uiK46rbhu37P4YeoMJMsY6PXRGVM
         LM6g==
X-Forwarded-Encrypted: i=1; AL+hErEHIYDSffMDqCQNLfaG1vR/oJWfNvdXwrS+PSUJoxoc9PqkTYpxXA/vm3VFfuPcCoEltfBuuzL2lFo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFb5+v4OZm/VOWP35V21ZOckGgbRLDDYehTbmegE7aZWJ1QQRkS
	p3q2MMTRka3GpHmrOH5+VlIYB/mxLriE7cmVucvel+ODPQFoD9KHp5F9ZPoJSfs0d83LySPWd9x
	TsPVjN4NJr0wgEX16pXZ/2mQS41XRjzexulhM7o2oHEgm
X-Gm-Gg: AZFdTZckvV5O5ZBZQ9wVk1eEeioS6LByzzCXWY2xhDdSh6rGg9kwaP4oR5hCOjCMRhq
	niU1iZcTiSZ6kWiBJKCBJLKMvkHtCilzxOZcMRe6EWrTbjNncMY6RaZDDClHvsYBfLREzJxtPMw
	J6D9IG2ZQsnDPfGsIl2v9UI9tlTbBqppnZW0B9FP5rKuTxJFXJPCDY8zcY0UBLUxX62vZ3uMhJm
	TVgxuwHYGssg40DRCtjxN5ypscKI0zR3cUfV51RvqwEYNa0SqsQgus9HNjN3xScc7uC4MkpEpa1
	tjCCb1imEBDka7YuickV/sDaSJQNojMi3VDt+rQ9mhKLx6sYO+pn921aNS/BXPNRjzglCosO8wS
	/UfsY/GIx+Y7TcvyEdQbNcNM3tLOxWfaeCafv/1LUhw8TQFzB+dPZtFqMPg7t/mXAu4QJcQOhAG
	JLcmR8ws5zqIwXVA==
X-Received: by 2002:a17:907:ea8:b0:c55:a19e:e2b9 with SMTP id
 a640c23a62f3a-c59ea80cd38mr440276866b.24.1798046910633; Wed, 23 Dec 2026
 09:28:30 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-ps883x_probe_cleanup-v2-0-170db63202e2@oldschoolsolutions.biz>
 <20261222-ps883x_probe_cleanup-v2-1-170db63202e2@oldschoolsolutions.biz>
In-Reply-To: <20261222-ps883x_probe_cleanup-v2-1-170db63202e2@oldschoolsolutions.biz>
From: =?UTF-8?B?UmFtw7NuIEplc8O6cyBNaXJhbmRhIEhlcm7DoW5kZXo=?= <ramonjesusmiranda@gmail.com>
Date: Wed, 23 Dec 2026 18:28:19 +0100
X-Gm-Features: Aa3M54qlJZZ9t_2dBTtFGnE4TDu83dgxeRg2uq7o0_PuYKD8AAhVDUX15sxGImw
Message-ID: <CAP08=V1FH6vQA1ofeAHUrjGFbp6DztAw9Nw9hruj9eCx1CH+9w@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] usb: typec: mux: ps883x: Don't reset a retimer
 configured by firmware
To: jens.glathe@oldschoolsolutions.biz
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
	linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jens,

Thanks for v2. I have not run it yet, but my logs say the reset on NONE
will also hit ports with something attached.

With v1 plus a print in ps883x_sw_set() and ps883x_configure(), over my
last 19 boots there were 28 probes with a partner attached. In 27 of them
the first notification was NONE, and the real orientation came 16 ms to
1 s later. For example, booting with a USB disk:

  7.039 3-0008: probe, conn_status 23/85/00, left on
  9.090 3-0008: orientation 0 -> 0
  9.106 3-0008: orientation 0 -> 2
  9.107 3-0008: configure 23/00/00

That NONE has no mode after it, so it should be UCSI: the altmode worker
always calls typec_retimer_set(). My guess is that UCSI reads the
connector before the restarted ADSP has seen the partner. With v2 it
would power off a retimer in use, and a boot from USB would lose the link.

In the other one the altmode notification came first:

  9.964 3-0008: orientation 0 -> 2
  9.966 3-0008: configure 23/00/00
  9.997 3-0008: orientation 2 -> 0
 10.008 3-0008: orientation 0 -> 2

No configure follows, so v2 would leave the retimer off with the partner
attached.

This is a Surface Pro 11 booted at EL2, where the ADSP is restarted
during boot. I don't know if other machines show the same order.

Delaying the reset should cover both: only reset if the orientation is
still NONE after a while. Locally I do that for firmware-configured
retimers with 10 s, and it powers off the empty ports. I can test a v3.

Ramon

El mar, 22 dic 2026 a las 20:05, Jens Glathe via B4 Relay
(<devnull+jens.glathe.oldschoolsolutions.biz@kernel.org>) escribi=C3=B3:
>
> From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
>
> ps883x_retimer_probe() checks CONN_STATUS_0_CONNECTION_PRESENT and skips
> the reset sequence when the firmware has already configured the retimer,
> for example for a USB device the system was booted from. However, since
> commit b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer off
> when not in use"), ps883x_reset() is called unconditionally right after
> that check, which asserts reset and disables the supplies even for a
> retimer that was deliberately left alone.
>
> If the driver is built as a module and loaded after the root filesystem
> is mounted from a USB device on a Type-C port, this drops the link.
>
> Only put the retimer in reset at the end of probe when it was not
> already configured. A configured retimer stays powered with in_reset
> left false, and its orientation is initialized from CONN_STATUS_0.
>
> Some firmware leaves CONN_STATUS_0_CONNECTION_PRESENT set on ports with
> nothing attached. For such a port, the Type-C controller only reports
> TYPEC_ORIENTATION_NONE and no mode switch event follows, so the retimer
> would stay powered until something is plugged in. Put the retimer in
> reset when the orientation changes to TYPEC_ORIENTATION_NONE.
>
> Fixes: b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer off when=
 not in use")
> Reported-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
> Closes: https://lore.kernel.org/all/CAP08=3DV11seSLaG6fNcVEXyCyFJzpcijuj9=
pz_r-SMskww4334A@mail.gmail.com/
> Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> ---
>  drivers/usb/typec/mux/ps883x.c | 23 ++++++++++++++++++++---
>  1 file changed, 20 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/usb/typec/mux/ps883x.c b/drivers/usb/typec/mux/ps883=
x.c
> index 988c7a6b259ef..7557905de7fa6 100644
> --- a/drivers/usb/typec/mux/ps883x.c
> +++ b/drivers/usb/typec/mux/ps883x.c
> @@ -359,6 +359,16 @@ static int ps883x_sw_set(struct typec_switch_dev *sw=
,
>                 if (retimer->in_reset)
>                         return 0;
>
> +               /*
> +                * Nothing is connected. This also powers off a retimer t=
he
> +                * firmware left configured for an empty port, as no mode
> +                * switch event follows in that case.
> +                */
> +               if (orientation =3D=3D TYPEC_ORIENTATION_NONE) {
> +                       ps883x_reset(retimer);
> +                       return 0;
> +               }
> +
>                 ret =3D regmap_assign_bits(retimer->regmap, REG_USB_PORT_=
CONN_STATUS_0,
>                                          CONN_STATUS_0_ORIENTATION_REVERS=
ED,
>                                          orientation =3D=3D TYPEC_ORIENTA=
TION_REVERSE);
> @@ -503,6 +513,13 @@ static int ps883x_retimer_probe(struct i2c_client *c=
lient)
>         if (regmap_test_bits(retimer->regmap, REG_USB_PORT_CONN_STATUS_0,
>                              CONN_STATUS_0_CONNECTION_PRESENT) =3D=3D 1) =
{
>                 gpiod_direction_output(retimer->reset_gpio, 0);
> +
> +               /* Track the orientation the firmware configured */
> +               if (regmap_test_bits(retimer->regmap, REG_USB_PORT_CONN_S=
TATUS_0,
> +                                    CONN_STATUS_0_ORIENTATION_REVERSED) =
=3D=3D 1)
> +                       retimer->orientation =3D TYPEC_ORIENTATION_REVERS=
E;
> +               else
> +                       retimer->orientation =3D TYPEC_ORIENTATION_NORMAL=
;
>         } else {
>                 gpiod_direction_output(retimer->reset_gpio, 1);
>
> @@ -517,10 +534,10 @@ static int ps883x_retimer_probe(struct i2c_client *=
client)
>                                 ret =3D -EIO;
>                         goto err_clk_disable;
>                 }
> -       }
>
> -       /* Keep the retimer in reset until a Type-C notification comes */
> -       ps883x_reset(retimer);
> +               /* Keep the retimer in reset until a Type-C notification =
comes */
> +               ps883x_reset(retimer);
> +       }
>
>         sw_desc.drvdata =3D retimer;
>         sw_desc.fwnode =3D dev_fwnode(dev);
>
> --
> 2.53.0
>
>


--=20
Ram=C3=B3n Jes=C3=BAs Miranda Hern=C3=A1ndez
Nefrolog=C3=ADa
