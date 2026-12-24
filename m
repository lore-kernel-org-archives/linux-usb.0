Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798149930;
	b=MDib3OQPSMNPHnI1KPfvVx5P7XEJNatg+PEMgS1MLonxJosHN4BwqxKoCcTO7ZVvxO/6
	 oFvBBkW9OY6OMOli4afC5U7yWrW7IrgIpfhzW4x5JMix9/LXdXzcuWyB5ebRW2c0POYZw
	 XuPBs+5I8em0Q2mo6FF8xLNnao+6AaV7CRNgXmqMrTUUsGU3saGNqaHrmH9ueW3Wmlmep
	 EaXDiXdhUbycbm7BgNhhMxo1hRhbzf7wYUnZvJQ1sS+SavCYH9QnlAaAmKIQvMM6Me2kQ
	 CFvM6/6uOw4aq3p0DyTkdSpYKB9H5g8uUf9zvXvWh2YioU7tVwTlGlZYnmJ6p3fcXzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798149930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nGU7zbsKh5GytQSRVDWwDPzPgfS6KNntqG2jIe7fm/I=;
	b=nmj6vKKOU1Dj8bN5mYALX3gQxow0R5JvOOrkRNSAbLrzJoXdG6vKQgSX0aHvNw9Dnv/r
	 Tw5z+ZGC3Qyt/Sbat1K/J5qLXqbwM678XJOZeImhSG1JTsYRrsllmSdHe25k1xhSr6HpP
	 5XY8a2nvByAO/u5EeFZsAvEGnUE0DwwOVnzsYFdYi0cyjSYzev8kkLuwtv3iRpSwf20k0
	 4/oD5XtrXsLoeivUxQ74alw8UTWv4aQvlFEi9rJpuLJSsGoKaCN1H/aJY3o1QrN/iYhT5
	 vqGjVWuniLp4gbxzp7rKOSfPVyXgQozNpd0HD03+/UzjfCzdSOr9f8UmxSWUJSZTpSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FmNw0tyk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7941F606A320
	for <linux-usb@vger.kernel.org>; Thu, 24 Dec 2026 22:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7941F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FmNw0tyk
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c59a1620ef2so510132466b.1
        for <linux-usb@vger.kernel.org>; Thu, 24 Dec 2026 14:05:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798149928; cv=none;
        d=google.com; s=arc-20260327;
        b=O1T5pUIvW8y8GFGIawIt2KumQAn1oLfxSVc8rD3Y1cJM8FfxV9DkRjJEwT2OTbQ7Vq
         TExNqFYiw7B9Z2REWEcMiif+FhpLInVNOEK/KboiDF2SE4vQGEhrW3M7UMuoYoYtJ17S
         JBDKuyBTgFmgT/37MaVgpYZa8gqnZ3XVaJEqWKzuOg1xkMyXffIxXeuwUg/hLH8Pfp5Q
         /PmctMQRhqhBFEPdFJ/3Whe9zF/1RgyF6L7h8o2Fo21gmSBRZ3nHIkVRT952StSVNZvA
         8V7QSGSFbNicPuNJZSz23sOWZxiw58xlDtctRMz9zDZqxD4MvpNISWPXabAUxUe1F+sI
         zZKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nGU7zbsKh5GytQSRVDWwDPzPgfS6KNntqG2jIe7fm/I=;
        fh=H9zj4RTgLPfWEHHFwr8bbhwmte1ydljCfJHCSMZazs8=;
        b=PDnfqckapaWTE7ggVrVfvRtrN6zzo2ALVb7NaIMLs16kB3pSKmApDHE1NfbLVA+muz
         +igU/UhafmgINerMIP9Bl2mUj773uB/wp879510TreX+9XMGHHZWub5eSg+CMtkMTY21
         O01KCcfZe43qjbWfd77ff5kFN6wjZjdDe72kqJKLg6fKQlo6q44qZPHce/x1deIrbwUz
         xSm2kpzZWy1Btp26nVHAQLhgMnU3pQfyJWwdeN5cVF8eTi+JvFeP6sN4vdk6C9bGEReN
         sOL6pKHalFAqBSEIFr6c81cVC11uVXBAwyAMRShCCi3OrZ+01q2eP1syKma2NcN3KcSo
         br8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798149928; x=1798754728; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nGU7zbsKh5GytQSRVDWwDPzPgfS6KNntqG2jIe7fm/I=;
        b=FmNw0tykbF+gyHoNLjtAvzIthHUwN7p8xHd+2upOgLjOQTnUrZYakuSbfhFZONzg/G
         NHtysR1TAXt8ZNU+hoUOSymhYJQskNOw6Isau1X8L8fazhkkUIgOBU75Z+BIvbIg9CyO
         TultUbUbNXA6dqRNQs7SrBeCxz3jA6fd173lzoX9k6wx++uzvx1ndyIiSm6+RpJpZGYs
         3B6uVsaAYusUCAWBoMWybX2LvQzWzYFgEWJDU51I1sDYwgn//YMYi2ASCoP8fg/+hY6X
         A8LEaEEO8jByRYeCtHOl7ZGidEA4c+NHvBj8hldDRFAtaG5CjJWZpdEH0IwE7V5iuP+w
         RZ0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798149928; x=1798754728;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nGU7zbsKh5GytQSRVDWwDPzPgfS6KNntqG2jIe7fm/I=;
        b=0IaGsXGhQsjxrWwXMgpz4FoxW6KKGh397b73llb68UeQXKWy+kuuh+F8Df4kneAt49
         SlyyGa3MKT2P117RhuLBjaUr8qxkYCR55tS+aJG+Sta5At+0dwo7u8Km1cYFciUlYt59
         kZJH2ZBDkmNd3rtT1uu36TeO2nykZmScUPc8b7xpvrh6w4ByFWmFkzwJTgBIdYFpo0mO
         pmgfZdAwZSl4Mlh9PhuK994LbFO6pIQ1m2hsRlegD41sGsE0I/gfrxceqe8+GPN4XQZm
         UikKPMbzcKCROleOYae2UV196p/2z56eIh4hud6aSP/IVdKDBLAj/VA2GPJFbKJObQny
         cs7w==
X-Forwarded-Encrypted: i=1; AL+hErFjtPgUN9BePrvARyUR6C7wFHFJJf9CKH3QY51vjj/0mMpRzIL9e/WgtteKFXiQsoVrZTrQBFuq3x8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTtjnEZ/Az65KSB9SP3cAJjSO6h/UhDgCKxzXcASVYO1Q28Cyz
	YcxhRfCxImlN3UfUEjrQie+/mTUCT96p9wFSVTDVyx8cNFZXozG1dyUTBFTLYVJR1fl0+AeJGdu
	YWKHY3p8aj3kZN6BEJaWd6oizt2EPLno=
X-Gm-Gg: AZFdTZcmKzxE3sU7XEKJ7vfFo1BwMYT1os0DOxC1FqJnrGiH3lJdYlASYJLLHwmn6y8
	aooODSpvLsKcHDDXAnu23BSoIuMVF8+/3lknJk4r6yUsUZiELm5NxqeyGHkt8XRaza8B86NxhKD
	xpOYNOYmChPzXZX5oCtFXB0HLrbqidoeKrQQSftjT5PCaS+XFKRPofaobexwKdXfO5O6ITfmW47
	ugZz0Wu5WSyxsk0OnxVFAOI7af9xnPGnmqxVBULZBzFQzzY3bzDxrwhMW46hb5k8iViMXmA7pHk
	RQ6MZ/IF4wpWgkaZsMhGqtpfc/79iylo/D5DD+6WyWXST5COcekP3BamcGAjHiQsGArC21e9HNJ
	0ShgW3Mf5ol7CK/hXJWXz40gmAHvKRycEu2yez1whlHycmvo3kw4JPpFin1QubmKqyacI6lnArI
	DJ+4LWrfAQ4ov7jII=
X-Received: by 2002:a17:907:928b:b0:c56:2fb7:7d50 with SMTP id
 a640c23a62f3a-c59ea82731amr675918266b.45.1798149927590; Thu, 24 Dec 2026
 14:05:27 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212211059.95984-1-ramonjesusmiranda@gmail.com> <aykpKweg8E9AuAZw@black.igk.intel.com>
In-Reply-To: <aykpKweg8E9AuAZw@black.igk.intel.com>
From: =?UTF-8?B?UmFtw7NuIEplc8O6cyBNaXJhbmRhIEhlcm7DoW5kZXo=?= <ramonjesusmiranda@gmail.com>
Date: Thu, 24 Dec 2026 23:05:16 +0100
X-Gm-Features: Aa3M54qZsFO6draEiZ7K6HqP3ThssAqiSE2kf2flfRHDvQzCxqGXTmZ6Lb52u6k
Message-ID: <CAP08=V01B5fJvKK7w+OO2dF70c1-JD5Rtwu7cJstT9H7hZLmEQ@mail.gmail.com>
Subject: Re: [PATCH v2] usb: typec: mux: ps883x: Clear the connection status
 after power-up
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>, Josh Pozzolo <sweatshopking@gmail.com>, 
	linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026, Heikki Krogerus wrote:
> I can't apply this. Can you please rebase.

Greg already picked it up on Dec 14, it is in usb-next as

  640d4a56958f ("usb: typec: mux: ps883x: Clear the connection status
after power-up")

so there is nothing left to apply. Thanks for looking at it.

Ramon

El lun, 21 dic 2026 a las 14:27, Heikki Krogerus
(<heikki.krogerus@linux.intel.com>) escribi=C3=B3:
>
> On Sat, Dec 12, 2026 at 09:10:59PM +0000, Ram=C3=B3n Jes=C3=BAs Miranda w=
rote:
> > From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
> >
> > Since the retimer is powered off while nothing is connected, it gets it=
s
> > final configuration right after power-up. On a Surface Pro 11, a USB 3
> > device plugged in with the reversed orientation is then not detected at
> > all. The normal orientation works.
> >
> > Write a disconnected state and wait 10 ms before the real configuration=
.
> >
> > sweatshopking reported the problem on the same machine and proposed a
> > similar fix.
> >
> > Written with the help of an AI coding assistant (Claude).
> >
> > Link: https://github.com/dwhinham/archiso-aarch64-sp11/issues/42
> > Fixes: b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer off wh=
en not in use")
> > Tested-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> > Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
> > ---
> >
> > Notes:
> >     Applies on top of Jens' "usb: typec: mux: ps883x: add VDDIO
> >     stabilizing delay on power-up". The tests below already had his del=
ay:
> >     it does not fix the reversed case on its own.
> >
> >     Changes in v2:
> >     - Rebased on top of Jens' patch.
> >     - Put the retimer back in reset if clearing fails (sashiko).
> >     - Added Jens' Tested-by.
> >     - v1: https://lore.kernel.org/all/20261212091405.4182165-1-ramonjes=
usmiranda@gmail.com/
> >
> >     Tested on a Surface Pro 11 (X1E80100), 7.3.8 based kernel, USB 3 SS=
D
> >     at 10 Gbps, with the delay as a module parameter:
> >     - reversed, port 1: 0/3 without the change; 5/5 with 100 ms, 1/1 wi=
th
> >       10 ms, 1/1 with 1 ms
> >     - reversed, port 0: 0/1 without, 1/1 with
> >     - normal orientation: works with and without
> >
> >  drivers/usb/typec/mux/ps883x.c | 17 +++++++++++++++++
> >  1 file changed, 17 insertions(+)
>
> I can't apply this. Can you please rebase.
>
> Thanks,
>
> > diff --git a/drivers/usb/typec/mux/ps883x.c b/drivers/usb/typec/mux/ps8=
83x.c
> > index 9c0a78e19546..988c7a6b259e 100644
> > --- a/drivers/usb/typec/mux/ps883x.c
> > +++ b/drivers/usb/typec/mux/ps883x.c
> > @@ -190,6 +190,7 @@ static int ps883x_configure(struct ps883x_retimer *=
retimer, int cfg0,
> >                           int cfg1, int cfg2, bool reset)
> >  {
> >       struct device *dev =3D &retimer->client->dev;
> > +     unsigned int reg;
> >       int ret;
> >
> >       if (reset) {
> > @@ -204,6 +205,22 @@ static int ps883x_configure(struct ps883x_retimer =
*retimer, int cfg0,
> >               ps883x_release_reset(retimer);
> >
> >               retimer->in_reset =3D false;
> > +
> > +             /*
> > +              * Start from a disconnected state. Without it, a USB 3
> > +              * device plugged in with the reversed orientation is not
> > +              * detected.
> > +              */
> > +             for (reg =3D REG_USB_PORT_CONN_STATUS_0; reg <=3D REG_USB=
_PORT_CONN_STATUS_2; reg++) {
> > +                     ret =3D regmap_write(retimer->regmap, reg, 0);
> > +                     if (ret) {
> > +                             dev_err(dev, "failed to clear conn_status=
_%u: %d\n", reg, ret);
> > +                             ps883x_reset(retimer);
> > +                             return ret;
> > +                     }
> > +             }
> > +
> > +             fsleep(10000);
> >       }
> >
> >       ret =3D regmap_write(retimer->regmap, REG_USB_PORT_CONN_STATUS_0,=
 cfg0);
> > --
> > 2.43.0
>
> --
> heikki



--=20
Ram=C3=B3n Jes=C3=BAs Miranda Hern=C3=A1ndez
Nefrolog=C3=ADa
