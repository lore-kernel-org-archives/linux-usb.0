Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797834346;
	b=4tfHVrjJa6NZggYol5frTb1JQJCRkmLd8Bfyc+8o8Dj1HOhW5ciwMjnIdRlPK/kJCYtr
	 b9wHcsgrI68104aHLoyZidczpprAckho8xJcSr/l3Q6Ac1JQbZuFAF9wBWwrFiTBNSaxC
	 X3mK4VosmReAlLAJ7UZZ6WxEuipAcHu0ZvhfMUQG34/ciidOFFsXrgK7fo1x0PbquWBYZ
	 z1gAq7cVCkjQS2+slYWk+jVrSLxZJH4VOXRuB3/Yx0npg6uoc+o4VtzXdQNCaLvNOOPT4
	 Jd3TL1E1NkP51Yj4j5c1EWXBE60zucBinjw7NAYSVU7c9hwNMtUhiZjZYKExKAD1FEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797834346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=V/xgZNrgyEm6whj1RK/A8HsWZ8G1FwH0vSbBY3xuD+s=;
	b=nTA/mz3DRO/xlNMXEfC48Vq4sQcXVyT86sKiKKjXu6iJmbS/FelODzkBsTPrQeP2UlVQ
	 ZJwHpLbbSPACUrx1xqmX8IYmhVAzbKWK4JaHLo8U6awTCFyTou+vaVhbR4oISpVQHKdmN
	 ZJ/GsjL9DnAYLz6bZnaNw3pEbCWvfFJ3M7bekF/XgZHyrDTNarAKjaIOsaUcjebsx9c3i
	 iCZvWr2vnz0OhTgCI9aUvWQrff9PFQrytRozS+N+Ob3u/CiSOdjhw81v9DAhQh5Ra/uDg
	 ryZmoyVD9Y28VgDrhFBqef31cdhZllXCDLmQ9fZY7l19clWfBJSkqPg6pI5ZnO4SAQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GKsinGB7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6DB2606A31A
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 06:25:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6DB2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GKsinGB7
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55abbe80d3so612359166b.3
        for <linux-usb@vger.kernel.org>; Sun, 20 Dec 2026 22:25:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797834344; cv=none;
        d=google.com; s=arc-20260327;
        b=FezfBbsUMlQ+YuXItEKsiND2nRRzdzw5uwaEAlIrjRk6H6c9SAoYqtybmTdc2sw0ZG
         gf11zl3DSxBt34Paov7U6K60JLAYJw96422nv+XiBx/8UNOhjLWiMUTF1lmnon7XyoR8
         Z5d506ihQeeEfIYCJ1D55sk5ZY81Dx9jczt2ORXhjawBo9U8xobNF/w12s+nhcLrtNrW
         O5XdmHAWD4nyjRzPByb09Ixd3V1DT5tL6TFEl5flGOBntAfHISEoO2qtk+zs4CEP8yt9
         Mhos2aZi6iWugVdhdedvNyTABRhLYHGqvedaZwhhjO214Q8pK8ZMGFvgxxkO+l50Qu8C
         VtMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=V/xgZNrgyEm6whj1RK/A8HsWZ8G1FwH0vSbBY3xuD+s=;
        fh=VOfnw6MY4gOMPXF4YEZKAUmWeVnxsOwAembaTCZDJkM=;
        b=cnjqHZIUw8YwS/hil9KsI/SXMdvMPUe7Vg34YPwtzrsEBywgKGLvVz6z6bAFcfL94b
         xQLEB/1FWPw/BdyAwGjXhMHwlPwRsX1l4wxfTd0wtua7qfo4PpbWfYJHHhTlWskw1T6F
         j+/3klPrCxEFGOehc+15/+CC4NCSxkrvSbnumX9OWB3fA+xfA7h+6SDHF6Oj4PbNuAJv
         lYHMPpR3TEuIvQzZTvmrXIWEA/BhlZSXePbojieEe+SpK0MX6IeUtHk6SzQfsADIM2oh
         23J3xcKKf+rGl/MzCyO+OP8A9aeQAGRY15vEe/DgTMvqe7blyd9p0+LEM04IgTzAfCwV
         6gwQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797834344; x=1798439144; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V/xgZNrgyEm6whj1RK/A8HsWZ8G1FwH0vSbBY3xuD+s=;
        b=GKsinGB7FOHFTuxGpE6BQXmdPXCXaeCutglJYd3yUKj9l82najJ20rGx1k/EE2/IEM
         BRLJHW0XkqOQV/KBlid1pIpUq9ew8KJY6khACQ12CpPYS906hza1pTQhjkN7vbMXzKdL
         Ryyvt4LMZqwS/b9ohhzz35/FxpAxX/1kZMyFIHKK/HS1NlOJVDNNNriDY34tEvS/Zeqz
         Ic1hTuZRZXR0chaHI0Yd+sr5wADuFWk2KBi5A0/GUVt6ZWGW8kHstxV2OzL/ko+Xi2l3
         UP99+jnjgtvyIf19dYEh5yPATe3gtALTiM8CqnJ/idj6Rr28CvQKpSfx+34Wu7OBWfm8
         nPRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797834344; x=1798439144;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V/xgZNrgyEm6whj1RK/A8HsWZ8G1FwH0vSbBY3xuD+s=;
        b=MUb9UmNfuiRy4TAKWayy2pN3jCrHqodE1MOcJmJN9Voync2lI64HVwoF9tgpDYcs0o
         +6jDaUCHTBBKwtOyNBfqfOuq9dSydsmR1Jv5s3K3jrd7R8ZOuMllmCCPJhMlzDSeqAdn
         AJeGaqd2gxDFqI8b4dKsnEmsCS2O2lS8lNaLVYhgkEXsME0yhORUkCOXO496UG5/Gh8V
         I+c/JNTFXfBgqso3RxzCu8tIiR99qjc14eYGuEn/ZRuJQxeYRl/qcTT2smdiiNVlWve3
         uOkC8A+dvQbIRjZcuYYLh3T7XdfkHTo5bmgkcm0pchcwxBk5qgzWnwu3uki0J/51wG6B
         pmLw==
X-Forwarded-Encrypted: i=1; AL+hErGCSFzqmZ2vSwJ9IYGqhcfAJdu1F+qp99mLSnjtPERMPs1syERB3bVWjhsysITADNsM5pMYZLommto=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzU9Q1YKup19epuA2UcdCjHy/EhWuDeXFK9+XKlBxT4YOKTb2W
	SUx2RQjPY8gwux6m9nJaG0tSmzxuZHO4HjIhaD953MmNN34ro8+7vTC4GoCy1R6UtVRcP4T9s7M
	WapSLY39dZ/FRMuxSSNyX7a534XBLpfNuTl8/6iySsTbB
X-Gm-Gg: AZFdTZf6lcPr7CyH476eMuO3vmXDVFdM0M3yBbZO/08Fej2hKAOfLsQWM0Rw376mmpB
	64ClXjfzBhZu8BIvDnlJ0UAOVHmvX9OKQIMLCAjmnvaia3iVQSkUq9cskl0I2IXaO2G02SWhJQW
	DfwM2brhoL9c6ycDYa2Dni1hOgjD7j48ABskSa4H8FtJRyqQUqea9Wo15D91tskeEOfQBDbZs69
	cCsgw2OUmWDmUYFNIw+yZktC8qAe5mw/8NHFHOg0VF72WDbz5D6z7pcLGkF3bxjM2Q/9t7bP0If
	BTp6AZjztXVtEsyeCdO0nyiHK52dH4rAng/yhla02YarGxMttHyZonB55qT7bLJQZ+9FVS/qmEH
	+5NHa9+Jq9jRwofowu2WL2gbylSdVzsaaBVdWu49304YsgBoWS1th6C1IN7S+5QT8WJ4UZI37yq
	1rXlicjhpi3nQ=
X-Received: by 2002:a17:907:94cb:b0:c56:beaf:13d3 with SMTP id
 a640c23a62f3a-c599c683656mr357357666b.22.1797834344189; Sun, 20 Dec 2026
 22:25:44 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-ps883x_probe_cleanup-v1-0-83df7f615fa8@oldschoolsolutions.biz>
 <20261213-ps883x_probe_cleanup-v1-1-83df7f615fa8@oldschoolsolutions.biz> <ayJaXPETQI6dwiUv@black.igk.intel.com>
In-Reply-To: <ayJaXPETQI6dwiUv@black.igk.intel.com>
From: =?UTF-8?B?UmFtw7NuIEplc8O6cyBNaXJhbmRhIEhlcm7DoW5kZXo=?= <ramonjesusmiranda@gmail.com>
Date: Mon, 21 Dec 2026 07:25:32 +0100
X-Gm-Features: Aa3M54o-X0Xzk__nPbbO6pnXhUocSkAB_h0tRnJVNS_sr7qP_ov5aVsSxQhTR2o
Message-ID: <CAP08=V11seSLaG6fNcVEXyCyFJzpcijuj9pz_r-SMskww4334A@mail.gmail.com>
Subject: Re: [PATCH 1/2] usb: typec: mux: ps883x: Don't reset a retimer
 configured by firmware
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: jens.glathe@oldschoolsolutions.biz, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
	linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 05:05:59PM +0100, Jens Glathe via B4 Relay wrote:
> The Type-C controller replays the
> current port state once it can acquire the retimer, so the first
> notification then either updates the configuration in place or, for a
> disconnected port, powers the retimer off as before.

On the Surface Pro 11 this does not happen for a disconnected port, and
with this patch the retimer stays powered.

The firmware leaves conn_status 21/85/00 on both retimers at boot, with
nothing plugged in. After probe the only call is ps883x_sw_set() with
TYPEC_ORIENTATION_NONE; ps883x_retimer_set() is never called, so nothing
puts the retimer in reset until something is plugged in and removed on
that port.

Measured with nothing connected (battery, screen off, idle):
- retimer left on: 3.61 W awake, 0.6-4.3 W in s2idle
- after a plug/unplug on that port (reset, supplies off): 2.02 W awake;
  0.19-0.26 W in s2idle on earlier nights where that had happened

My Tested-by only covered the boot-from-USB case; I missed this one.

Locally I now reset a firmware-configured retimer if it only sees
orientation NONE for 10 s after probe; any other notification cancels
that. Should the fix go here, or should pmic_glink/UCSI replay a mode
(SAFE) for a disconnected port?

Ramon

El mi=C3=A9, 16 dic 2026 a las 10:31, Heikki Krogerus
(<heikki.krogerus@linux.intel.com>) escribi=C3=B3:
>
> On Sun, Dec 13, 2026 at 05:05:59PM +0100, Jens Glathe via B4 Relay wrote:
> > From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> >
> > ps883x_retimer_probe() checks CONN_STATUS_0_CONNECTION_PRESENT and skip=
s
> > the reset sequence when the firmware has already configured the retimer=
,
> > for example for a USB device the system was booted from. However, since
> > commit b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer off
> > when not in use"), ps883x_reset() is called unconditionally right after
> > that check, which asserts reset and disables the supplies even for a
> > retimer that was deliberately left alone.
> >
> > If the driver is built as a module and loaded after the root filesystem
> > is mounted from a USB device on a Type-C port, this drops the link.
> >
> > Only put the retimer in reset at the end of probe when it was not
> > already configured. A configured retimer stays powered with in_reset
> > left false (it is zero-initialized). The Type-C controller replays the
> > current port state once it can acquire the retimer, so the first
> > notification then either updates the configuration in place or, for a
> > disconnected port, powers the retimer off as before.
> >
> > Fixes: b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer off wh=
en not in use")
> > Tested-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
> > Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
>
> Acked-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
>
> > ---
> >  drivers/usb/typec/mux/ps883x.c | 6 +++---
> >  1 file changed, 3 insertions(+), 3 deletions(-)
> >
> > diff --git a/drivers/usb/typec/mux/ps883x.c b/drivers/usb/typec/mux/ps8=
83x.c
> > index 66072a08d3bde..5c5ab3b26b80c 100644
> > --- a/drivers/usb/typec/mux/ps883x.c
> > +++ b/drivers/usb/typec/mux/ps883x.c
> > @@ -497,10 +497,10 @@ static int ps883x_retimer_probe(struct i2c_client=
 *client)
> >                               ret =3D -EIO;
> >                       goto err_clk_disable;
> >               }
> > -     }
> >
> > -     /* Keep the retimer in reset until a Type-C notification comes */
> > -     ps883x_reset(retimer);
> > +             /* Keep the retimer in reset until a Type-C notification =
comes */
> > +             ps883x_reset(retimer);
> > +     }
> >
> >       sw_desc.drvdata =3D retimer;
> >       sw_desc.fwnode =3D dev_fwnode(dev);
> >
> > --
> > 2.53.0
> >
>
> --
> heikki



--=20
Ram=C3=B3n Jes=C3=BAs Miranda Hern=C3=A1ndez
Nefrolog=C3=ADa
