Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.130
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797864995;
	b=XcGfWNMxtbyLF4MRd/xvtskUXRMKojaQPltzwWn1rTgD9z5p8cmM91Bu4GEAfIBY7vAa
	 F72uDweCykvMvwU7jn6sEo0MU5nZAnpQtb92BbMNZTeZUa/S72SW42ORYnFG/KE5M+m4U
	 aAl4V8FpgnUP5YMq+NacBlzvNr+432+ffYwuHNBK664sxbw9j30zoNCJ+eqUrycWL3y3A
	 BTq5xSH8c9rZ9Wdrx/QYvT0ExU4fklNTqVSZaV0qdv/wAUsqo+A/KSi8fXVbqZjsqRVEr
	 jyK+7dGvDvP7LOu0FlK3lIw455MeUgE6u95ekXzxykBfAtxi4TE2EsFvdRdg1uspi0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VnveNRfA4cdJ2PJT6aq2vCvaMUHRoWtJ3yhLd1Z5kac=;
	b=Azk2rTAaUndau3w5xaUA8MbVyzjBd+3bLDWklhqXlGs/hkuLshShcF+r/1puB5QHPnoB
	 UMzKoANeEKSy4NtFVnlBFcNYpywee8wi4hbJGylEweVTGW8jf3AQCSzhClNWQnlZYG9Az
	 Is9ghFTnWQSvbIzWwLC+LOzl12b8i1ibELH8b7LKPd5hLrQQQNeKS4EaJSEz4GY5XestG
	 Wl5lABko8AHpEm/y4JegUl3c2a5e3PkaAvAyWpsWBF1crF8rbOyEQSOVfL0oMFc7xdAlH
	 1e0b3hZTqB+A1a9E2NNLiid6JbV1L1BRoJ2U7DJo+hzIUsUMQSGUDu6JWrNoEDunDMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vY6jaRzo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.130
Received: from mail-ej2-f2.google.com (mail-ej2-f2.google.com [74.125.228.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26B72606A31A
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 14:56:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26B72606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vY6jaRzo
Received: by mail-ej2-f2.google.com with SMTP id a640c23a62f3a-c56ff147f02so148663766b.1
        for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 06:56:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797864993; cv=none;
        d=google.com; s=arc-20260327;
        b=UDaPD92Uc4M8H90ZAbn9VVgc3IckXs4sfP6u146QR6WxzfJ77nrtObjOj666CAuuhA
         HxKOOcYwYijIWFoCrUkUvayAMHWkesfDp4whuKGjDrvN37EQ9UoZFJwNgbnAyJE8mxkM
         xUq/vdwBUN4q+Y1r6uuHnWUMjyaZOlizlwqC60HToqBOpufgwOIAmJE3rP0AOVYMzSQU
         EBhYbR2oAyIv68jE8bonUwjbU2/lwPylORFdWjC8Z8E1g3GWTZt1g88rxx+XTRkQU12h
         Ys6m6I33jF4X6ltBkHywmpWXWiR7nq//iWUWjepSqp1DuzBnuCan25KBMQrsCla0Pd+4
         tbiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VnveNRfA4cdJ2PJT6aq2vCvaMUHRoWtJ3yhLd1Z5kac=;
        fh=iTz2wOuY9QMUJ0SruuDr5K0Hcsm7luMsBeXhfnSsnNk=;
        b=IdptOKupc0iFKyeNne4hPPvF8HCEL0N6EzU5dU+YCyVIN+qOMLDOYCP4Jk2VnjDmQE
         5pMHjFWgkjGz6cVh6XTnz89i7Ppuu44y3a59hP+kc/wipYVAUjrmevdob9PN+ESW/4or
         iUKdN+dqBWwUkNR9kao91o2sHKsOlJJVGCZw9mE3sKgyfE7GjqKzGDZkDv67bV9WajNf
         frj56zmx64ENilYsop7kWflTd0hqPZQh/sJLsLoyitWsYAsIxqMlNXggdy6WVfOe10Zp
         IgX1ZVAxTQmrMKPU94+d5m31NhrqZjrswebqzsIgqP5I28W7uvXqLbBPx3dnOJW5/RSp
         PgcQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797864993; x=1798469793; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VnveNRfA4cdJ2PJT6aq2vCvaMUHRoWtJ3yhLd1Z5kac=;
        b=vY6jaRzohjkGaXyPijoeg+G80HBUoG26qCv9E054vgtM9CBAWaoTaEx0GlVNmQgN2F
         rjLt6wLpHlVUtooSxUff85NT5YEQin0U1UQjxa1ZAQIRbyRVGia7MTDvJnFEqSCnxRsd
         051Oe+n41eOqrKvbsBtn9dERQ30CJ+16sGDVLcq2GnNHKj3lTSqY3wXpBbVtT9uupE8j
         FdoBYgkwH0sq78+xPM/+1TLl1JqwhKlsF4w3fXvxgUC0jHrHMhzgj6VvHnHI5wDI5B5Q
         E05Bu1eyOyscSjk7Pn+WR/PxMhFKwObjMWWHSMDoC2A4dY0fKQMMc213i/izYp4h+18o
         6ygQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864993; x=1798469793;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VnveNRfA4cdJ2PJT6aq2vCvaMUHRoWtJ3yhLd1Z5kac=;
        b=IRS1Z0a+0uEDZORNlluY7viXxHzEB+Xls+Wbq6KUh/2aaCfVgES0JgarRDI9ntUio9
         E5c158N+Y4PFreU2vSfPH0kq530Won61kPVD9/nD/COM5AtyudCrrQjK1k3SE8RIfJln
         h2pbt8aKYMWoM60lgr+LNjZ1q8QvwrZjnCWdCnycsUQAI8nhfcFw60W+PQ7tVNAt5qHj
         Wg7Kp/vWOa8YZ6ddj9xaUGE4AZ3i5m6qZfJ+2FMslBa/GVAsOW0pSdxjuAlKrtcn9U7y
         ZZkuHZCdUKpnIKOV8fySNg+CS2T1oMwb/w4zl/F4MAFpSvbiyARfMuY7ryNq3qqrK7vs
         Jz9w==
X-Forwarded-Encrypted: i=1; AL+hErGzPO9FyiMXzavLLVSKC28MFRfdVYAi4tAtKHsV5X2meutgt1R78rvG6tq0dmk4aAKCUbp2AWpX6E0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrEinHaGM4rYrMPs+80sXT0+wR9ie50T5SXDkbKx0khzd47usO
	gv6z/47kTWOEcd/o9vDM/dNCoqNecfDix8OxjxgSYA9VkSaL+ZXUn9DKFDNAGUtw6+xvdXT27yd
	LjxAQCyR4XoB1gHCZmv+25lohG8ZWDow/SzRgZw8=
X-Gm-Gg: AZFdTZcz9uSxNLT5Zd9QmjlLTzZHf5lHCMK703wv9ARvn0S5ViD2G/fOGWZrXYKOG6x
	OdkGKGTEqYlifKAodgtlQtRK1uECghA5giG83J2b5aF+n6jgCFn0B8Ohw5je3+Y572AkXypEQdZ
	WbW0D1iZLdKMt4iiO5UIdmtvM4Fy1iVsoY+B0og5PR2nzCwJ/OgSLM1cYkx3yeRk9w+7IcsvuP3
	re2g0hGg8JfadQs7M9AZlCQRT164OJURfxqQf48uExrMDaDuB5KRC+RCWow8RtNdMipxJfGKI3P
	SZaG4fWD79e9FboAY13kB3QRhqAIc1OVEpvkBrec8G1lI59+yGBUrpV0oSPjQQFO8/0YUHFmmq7
	/ITGFzkU9QhKFhaVM+LWyrP9qgho6EeMv7cDPzAH8Zkx9BOC0gEvtbEH4XGN3Y2rbJq4k8aLryy
	+RHG3m1afVTnJg9QO8
X-Received: by 2002:a17:907:d405:b0:c59:8999:e7b1 with SMTP id
 a640c23a62f3a-c599c20de5amr465967666b.5.1797864993306; Mon, 21 Dec 2026
 06:56:33 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217112803.GN210128@black.igk.intel.com> <CAKj1K6Fsn--4qyT6R_1P9_bdPwcF=ER-roq-S6KAL02EKOW8sg@mail.gmail.com>
 <20261217135535.GA2780@qnap.lan> <CAKj1K6FtPeB9SZyBhAE0y-rsjizNUC5pZ3OVhCCRMTHW2m3M5g@mail.gmail.com>
 <20261218082336.GA167635@black.igk.intel.com> <CAKj1K6FVVjDhfLTjR==R1O-EEt6FKjDjYS_gdYcrXko__jWQeg@mail.gmail.com>
 <20261218132643.GB167635@black.igk.intel.com> <CAKj1K6EiFkP6pu_=Fpzvd1fLNhZsu2uJMuP5xdcLyNnrtcPdug@mail.gmail.com>
 <20261221091547.GC167635@black.igk.intel.com> <CAKj1K6FV=EPGMfzpTozmQ1WXDkinLVtpfHE=MH3H8CH-K8hPrw@mail.gmail.com>
 <20261221132843.GD167635@black.igk.intel.com>
In-Reply-To: <20261221132843.GD167635@black.igk.intel.com>
From: =?UTF-8?B?5YWo6ZaL44K544Ot44OD44OI44Or?= <zenkaithrottle@gmail.com>
Date: Mon, 21 Dec 2026 23:56:19 +0900
X-Gm-Features: Aa3M54o70pMDiLpcO8cR9K5hEmU11J_ZQ0c1Px2BRYPHAkr9dbRUSjLtNVkife8
Message-ID: <CAKj1K6HqWQEDTWqQE8YxcfOSVymoUtpvN36bQzu4ra1ViK4tsA@mail.gmail.com>
Subject: Re: [WARNING: UNSCANNABLE EXTRACTION FAILED]Re: thunderbolt:
 host-to-host link does not come back after replug on JHL9580; delaying the
 retimer scan avoids it
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Mika Westerberg <westeri@kernel.org>, andreas.noever@gmail.com, YehezkelShB@gmail.com, 
	linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mika,

> Do you have TB/USB4 device that you could connect instead of host? If yes
> could you try with that and see if there is similar unplug and take the
> logs and traces?

Yes, a USB4 SSD enclosure (ASMedia, 174c:2463). Same machine, rear port 0:1=
,
v7.4, booted with nothing connected.

We did not see a similar unplug, neither on the first plug nor on a replug
(one run each). The retimer reads completed in about 0.2 s and nothing got
stuck. The link to this device is 20 Gb/s x 2.

- First plug, device not authorized: it was unplugged 10 s after the plug a=
nd
  came back as USB 2.0.
- Replug, authorized right away: it stayed up and the NVMe drive appeared.
  About 19 s after the plug the host router runtime suspended, and on resum=
e
  there was one "0:1: is unplugged (state: 7), retrying..." which recovered
  by itself.

Logs and tbtrace dumps (device UUID, UID and serial redacted):
https://github.com/zenkai-throttle/ms-s1-max-usb4-hotplug/tree/main/logs/us=
b4-device-20261221

One more data point between the two machines, with two crossed cables and
the test patch from before (1000 ms wait before the retimer scan in the
XDomain path): booted with nothing connected and plugged both cables, both
links came up. Then 4 replugs, all 4 came back. The drop still happens
83-123 ms after the first plug, but a new plug event follows about 160 ms
later, while the driver is still waiting, and the link comes up (one boot).

Logs:
https://github.com/zenkai-throttle/ms-s1-max-usb4-hotplug/tree/main/logs/de=
lay-cross-20261221

Thanks,

2026=E5=B9=B412=E6=9C=8821=E6=97=A5(=E6=9C=88) 22:28 Mika Westerberg <mika.=
westerberg@linux.intel.com>:
>
> Hi,
>
> On Mon, Dec 21, 2026 at 09:11:39PM +0900, =E5=85=A8=E9=96=8B=E3=82=B9=E3=
=83=AD=E3=83=83=E3=83=88=E3=83=AB wrote:
> > Hi Mika,
> >
> > Thank you for reproducing the stuck sideband and for reporting it to th=
e
> > hardware folks.
> >
> > > I suggest the just released v7.4.
> >
> > We tried it today (kernel.ubuntu.com mainline build of v7.4, both machi=
nes,
> > two crossed cables, one run each). It behaves the same:
> >
> > - Booted with both cables plugged: both links up. Pulling one cable and
> >   plugging it again left that link dead: unplug event 164 ms after the =
plug,
> >   "no switch found", PORT_CS_1 =3D 0x81220408 (Pending) on both ends.
> > - Booted with nothing connected, then plugged both: both failed, unplug
> >   121-147 ms after the plug. PORT_CS_1 =3D 0x81220408 on one machine an=
d
> >   0x03220408 on the other.
> >
> > Logs:
> > https://github.com/zenkai-throttle/ms-s1-max-usb4-hotplug/tree/main/log=
s/mainline-v7.4-20261221
>
> Okay thanks! That was kind of expected result since thare are no SB chang=
es
> in the kernel.
>
> > About the unexplained unplug itself, some data that may help. With the
> > retimer scan skipped, the drop still came 40-128 ms after the plug, so =
the
> > scan does not seem to cause it. We also connected two machines with two
> > crossed cables (rear upper <-> rear lower, both ways, 80 Gb/s cables, s=
tock
> > 7.3.0-1004):
> >
> > - Booted with nothing connected, then plugged both cables: both failed =
the
> >   usual way (1 boot).
> > - Booted with both cables plugged: both links came up in 5 of 5 boots. =
One
> >   machine saw both hosts unplugged and found again a few seconds into b=
oot.
> > - Then we pulled one cable and plugged it again: that link stayed dead.=
 The
> >   other link, which we did not touch, also dropped about 1.2 s before t=
he
> >   pulled one and came back by itself (1 run; the pull may have disturbe=
d it
> >   mechanically).
>
> Do you have TB/USB4 device that you could connect instead of host? If yes
> could you try with that and see if there is similar unplug and take the
> logs and traces?
