Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797687484;
	b=QB4vKwNaw1n2tdiBrd78V5MuzmX1pLk70tz9g3NcA5f1c0ZAjgbelV/9vyCwt1lONMOE
	 54myge7BeLmMFmDbbn6Lb8dDAlFI1NQrbM/gbl24HYIojk6sIjYsQWmKsWIKoWLLKuBWK
	 cglATRixeSC3g1uNY4EOZnmz24OoSVDLqpleCacDEzVbMKXPo8pQYE8n4DsrpAab9Gxx8
	 cQyLepLo58BXSez/lEdzkY/hGo7OJf0EiOrfi9A8w8TVuQUTdv5/7x7mLirufr3JhdhHZ
	 p1wCKdxjdSrFYmX3rxMyjiw+mcWrsaiTlq8CcBBWV5bIQdiN+/oftxNbhNWksbVowNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PfSAm/uQf2lHf57eIdKHrr3i7lrAqcF8NrsqctJgvQM=;
	b=o4tqYQDztbARcK+d0igVJ7JG+h+YxeyzrZR4Ku74FNlWRQ5H1o0OoblP9LQG1xDZCobd
	 hSOrI+jK4YTeGDz14Tw61ZlDNLTjyEmbi4++NiOy5aacR/4IAf0yTMCVL+c0TBufBPAyC
	 ZGgLeljmWSa8pkECZAg5ATNLQjNwO1+E9/uhuI/6btv/HDP/5pTRZ02tp8NtTrwqslN1i
	 Isy7uYknjJFBzAA/T2c27uXg3r/lFXQ85EpCMSgNZ1xCWFUHLDkH9nekSuk2wB22o6hQS
	 PP2I48xxGh2gERktbuPMlXypnf/XENp69mzc8/E3K+R95oC/nV9XCmX/9ju+ODEWoZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=k1Xyx4st;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.178
Received: from mail-vk1-f178.google.com (mail-vk1-f178.google.com [209.85.221.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C14D5606A332
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 13:38:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C14D5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=k1Xyx4st
Received: by mail-vk1-f178.google.com with SMTP id 71dfb90a1353d-5f1c5dd24fcso740694e0c.3
        for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 05:38:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797687483; cv=none;
        d=google.com; s=arc-20260327;
        b=YjfdeEfCz5eIVQFLYeCMRrY1QqxydLfPslejgf/qaAzjxIwcRPQXBWKfmS5nb/9Zd8
         Y7KQUy/sUwX6fOJOcW9J/Zx5mPN9NCrQpAlS8jHf4T7AMqSUaWGEWuVyYh6rsOyCEsYN
         YMePxIYG6zYy082G1ZTHMKqlFDHTaNZb4pY0Clk9Bn6nlbSL+0Toe/bRhYKnb1gs1Vl3
         Axum57AbZku1D7XpUpHToqkqfdtFfoDXMB2hhgmpTAjRqIsBN1UWTyv32Mm5L6wTwstq
         eQX9zpPTQCKa7INa6bL9CcHEP7b3XaXiX4Kdji0aeTnLeF5d7prn+yeJeHCXTph+UnR/
         SYuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PfSAm/uQf2lHf57eIdKHrr3i7lrAqcF8NrsqctJgvQM=;
        fh=bNPLmbXrugeBddxXJB8DJIyj+aMl01frmPDlGHFfUa4=;
        b=enj1MxQirCeIkbYWbalGnBFhOf9vx2/Ug3RkR/A7haT78Q5aWXunccJp1MAJpN2hIQ
         9y/NRzwHmrHfvMsgQv+sEU1auTnMo/xiF9MMWbIQNhkCWyS+06bFn5qJrd5+d3CsmSdQ
         F3jcdtX5KQFHGsGNOv2UOCy7wvOw4xcVfaeUDOb1f/9QtnzWlOy7GlO+CkSOTRe6QCBN
         RxEMKSc1NZB9TTpXqlDi5eHfTeg/dEoiQbDF5iVPlS6KFoKR3JVU7YaqDegIPpmjzymd
         qZVfPKJKAJVRusAenGocC4Jrw/mrw2rJtbBS6NNrsfeLyLzihq19KhQdiL3/2lkuR6et
         pmcA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797687483; x=1798292283; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PfSAm/uQf2lHf57eIdKHrr3i7lrAqcF8NrsqctJgvQM=;
        b=k1Xyx4stmoRSGFf/bTzFi9fuvbDGMQwSCv8JAHt1JeNd03qh6fHC4MUhVVHyjozIDt
         4MbGxeAq798XAEz3TbZVG653zia3LMVozKNq410Tc/Dim6QSVzeGDlsN1WDmfM8oEJNX
         VFf77jL60xRm7/1yaqhyH5xMIbeHMjJynddDs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687483; x=1798292283;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PfSAm/uQf2lHf57eIdKHrr3i7lrAqcF8NrsqctJgvQM=;
        b=D01QC/V65BKcOKjIQpvhASMUvmqnOiNhNcX9DfysrjEthD3quKfxuglDk2dOSJdkUB
         mCqvkh3AjL9Lik1JcIkkL/FudnRqbG4lA8gvRfkXqKDyn68N+pj0a5cquh2SFbfkFoQl
         zj9eh0PTv4RDu019ihcGS07yaZVbrdotvaXb6NrlUUVFkmH0xC1cGbZKQB4GBNC7xPGE
         3u9MoTEOctOpCGVfXqF2+Te5w4txQhQ8zgnatP4A7wIsY2q9g44KxCSRRN9RD3Ij3Vdq
         TTPpjy5nRF3958rrXfwUExgGkFxXtW8UE8El9NGUAeUafIj4Wtw5SvQYmC9jZkZofmQx
         WH+g==
X-Forwarded-Encrypted: i=1; AL+hErEIPk5qCAhQkWZ3lxegpsFoxGcKhdrHPRarVghNPUxs5KS8Ywq5Z7wq4bIrBJzp+/8J42ltJX32cAE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8aHMSQgDrDc5J8Ur3g+/ObUxZgmGDVuB/zpwWxqClVneiuRVa
	98L8sSS90FCTFQWH8ONko1pu/iFTYPCySVZjR6O1NaGrMyBRM9XWPZQ2Jd7m9MV42XP8fS+juM5
	0bRzY1FO/BmYbJD3W18LNs5FuqzoUIYkxEKqrwnN4
X-Gm-Gg: AZFdTZdkCqadDJJtcvHL6zlLWLxViNpOx6fLDCNJgzzf3dUcr/NW7tScRmeI7SACpAS
	FvR5+LuTzy+tmz00DYNHKVLItWgxF9C1c7zoPeRqp9/rvcInh6xFrHAvrUBH1H5E5xAzWtnXw4F
	1cy78S9mhXyX8IOGFMB9HPzDkfhpdETddEpZNEiYvZyGI7MpX+OVYpeFlqm90lCBV8boyS/p8jO
	jSSDzr9QiYKnNev+BTvOcKTVKKNm7sNJ7bnUTCeDNj7bGI8u5qcVDQS73NDbELdsUKYOAwiV0uW
	KLMeX3Re6qiamBsbEqzgb7LkiJBczxL7Udcohgur2CV1dgrIQB+YJFsooty0eqekPygATd8Yl4F
	f0F+0TptzRxRBMh9EOaivuS1n1pCUql/wvxJ4eSqEOEB2LWSzFtR3Kj1w2gBTACYO83NJzCIl/5
	igqNUBdmSWXO22TMM=
X-Received: by 2002:a05:6102:3ca6:b0:7db:2e75:9da2 with SMTP id
 ada2fe7eead31-7dd908eac94mr396995137.26.1797687482709; Sat, 19 Dec 2026
 05:38:02 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218110615.3324913-1-shivakumarmar@chromium.org> <2026121817-scooter-unworn-7e06@gregkh>
In-Reply-To: <2026121817-scooter-unworn-7e06@gregkh>
From: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
Date: Sat, 19 Dec 2026 19:07:50 +0530
X-Gm-Features: Aa3M54oIWvn13zGTsLZ709-kePY1y39kgMPMjsKer38Uz960piQiLg9HxTXG4cA
Message-ID: <CAJnA-v4PmK0PqDYXjpjgmntNHpdhR9EPod5sMAcUXnLFhT2_6w@mail.gmail.com>
Subject: Re: [PATCH v1 1/1] usb: core: sysfs: return -ERESTARTSYS when device
 lock is interrupted
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alan Stern <stern@rowland.harvard.edu>, Griffin Kroah-Hartman <griffin@kroah.com>, 
	Oliver Neukum <oneukum@suse.com>, linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Greg,

> This change doesn't actually do anything, are you sure you tested it?

Sorry for the noise -- v1 accidentally exported only a follow-up formatting
commit. The full diff is in v2, and I build/boot-tested it on a ChromeOS
6.6 device.

Best regards,
Shiva

On Fri, Dec 18, 2026 at 5:02=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Fri, Dec 18, 2026 at 11:06:15AM +0000, Shiva kumar Martalu Gachanti wr=
ote:
> > USB sysfs attribute callbacks that acquire the device lock via
> > usb_lock_device_interruptible() or device_lock_interruptible()
> > currently return -EINTR when interrupted.
> >
> > When a userspace process (such as usbguard-daemon) is blocked waiting
> > for the device lock while another thread (such as hub_event()) holds
> > it, entering suspend freezes userspace and interrupts
> > mutex_lock_interruptible(). Returning -EINTR prevents the kernel from
> > restarting the syscall after resume, causing userspace to fail with
> > EINTR instead of transparently retrying on thaw.
> >
> > Return -ERESTARTSYS so interrupted sysfs reads and writes can be
> > restarted automatically on resume (or converted to -EINTR on syscall
> > exit if an un-restarted user signal is pending).
> >
> > Fixes: 7dd9cba5bb90f ("usb: sysfs: make locking interruptible")
> > Fixes: 4e0197fbb0ee ("usb: core: sysfs: add lock to bos_descriptors_rea=
d()")
> > Cc: stable@vger.kernel.org
> >
> > Signed-off-by: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org=
>
>
> Again no blank line please.
>
> > ---
> >  drivers/usb/core/sysfs.c | 4 ++--
> >  1 file changed, 2 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/usb/core/sysfs.c b/drivers/usb/core/sysfs.c
> > index cf4ef7fccbe18..9afea42726fe0 100644
> > --- a/drivers/usb/core/sysfs.c
> > +++ b/drivers/usb/core/sysfs.c
> > @@ -33,7 +33,7 @@ static ssize_t field##_show(struct device *dev,      =
                       \
> >       udev =3D to_usb_device(dev);                                     =
 \
> >       rc =3D usb_lock_device_interruptible(udev);                      =
 \
> >       if (rc < 0)                                                     \
> > -             return -ERESTARTSYS;                                     =
       \
> > +             return -ERESTARTSYS;                                    \
> >       actconfig =3D udev->actconfig;                                   =
 \
> >       if (actconfig)                                                  \
> >               rc =3D sysfs_emit(buf, format_string,                    =
 \
> > @@ -131,7 +131,7 @@ static ssize_t  name##_show(struct device *dev,    =
                       \
> >       udev =3D to_usb_device(dev);                                     =
 \
> >       retval =3D usb_lock_device_interruptible(udev);                  =
 \
> >       if (retval < 0)                                                 \
> > -             return -ERESTARTSYS;                                     =
       \
> > +             return -ERESTARTSYS;                                    \
>
> This change doesn't actually do anything, are you sure you tested it?
>
> thanks,
>
> greg k-h
