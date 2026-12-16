Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.82.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797446486;
	b=aJ/pdIDxp1buj4GoNd0Q2fn/kOkSaWkHRUtoLHFLWfyAts+xtp8YT1uIpREm07S9/rqJ
	 ocxLMXe8ydQBfAZEJQHntPqovwiyNUp7efKkgYKufKPs1+64VlFGYAutT2UayBrgOMLUc
	 GCsLfKvTad2/5Y1MMSIvwXrON1hDAsAdewFZDWVE93uRXkiOhCDLQ6Hf3EJG9xQlsWgAM
	 8SudO31azyr4lOxTNMzEwRFoA5qckuK5SVeZY6eOzqNkmI9j/AmT5jgYjAdrzGbpPtpJ7
	 wlGbQ6jPv0GXJvCFgUwuJbh2UN6+9OMslykbVAx8i60MXkYlgtMr0RsKXAjdgONSaQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qJ9lTRM30g9iisSi5upzIHH/vxw6UvlEPowfW9xZArw=;
	b=aV/GxUilb9oMyhzL2LXBf5N7ZDLVes59pYci1aJpB9nVJcwn2paUJZ9JQ+jiPTRTR59V
	 R2o+Ly0tCLWW7qZEPs4dWcjwKYqzDQ80fsc1dWC9DZXEWW8kaCwcUbX9Eeiq9N5b5vGJl
	 abGtTLBGm0JG4m59W/e4VHpuz6aribtw3zOl8O01JMKgo748she6I1kJlEwaWmHj82r/5
	 AG7HcUtCdd6ROA0ZxEAmvuNzYY8f2qLi+qXo93El39fRvxN2R7Uz1PaX3iplc2eoN/kXu
	 nFP+h6B2O1x8jiuUb8ZH/Mu0EhKf6BJU6SuV3VvEtSRkATIEp8+e3ahRK9Hwzi5N3bg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cVj+C0wK;
	arc=fail smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4510606A31D
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 18:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4510606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cVj+C0wK
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a2af4c8d00so4242477c88.0
        for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 10:41:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797446485; cv=none;
        d=google.com; s=arc-20260327;
        b=cxx9GJjYVNYzl1QkV1ECiaiSXYRd8XzB4/Pou9Op5NY1aJY1ksIuWX1lQ/tzDjqxvZ
         TSHhcaQXrO7LdQO1/HXfNyDgywlB9JJbP2IzG8wkA6GOWdpqj0K6pHZhQc+wmtX3YP12
         6ikn3tAFuV1IC/Gwcrp+91vj9RomCRLWlkdrKSVzZcOuf99SJLuvXVOwLuOMFdi5/zhW
         M5gcB6fdITbDYbagejYjF3hGh3nJ0bMm6Ood3CpxPqQX+rISMPhzsTkE8g2jsqCdXC2+
         R4a78XmRZCtrjfKsL4tOecBH3ortxyA3oJAmFAorkHvD/G3c+2t8W57GGzCkYen9NS2r
         bCwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qJ9lTRM30g9iisSi5upzIHH/vxw6UvlEPowfW9xZArw=;
        fh=9roBLMrySAGYTLjGNYl5FDDDZ5i5nqzhkJR9pbzgnKU=;
        b=NkP0itrhh9JA/dbRa7Msk2V2kj74SLgB6AEHAK0/E+WzNzXzlo0tsgSrysLjAXuxIH
         9tR1paSzmel2kVXKMAT9h/njiNxJw1JtYlSCaY5xqzEXj9WtpTNdO81ePbLPO/etx3hs
         YEVW1s8iaSXsUg9YvYSUW+4g1QrU1QoQp9Iv6zI0/Pne54630e/BpFaMrRR4JqR006ww
         3MPVt02EYKMQ78urku618fvyyHAd1P66/1OrKLZD6Qk02VrJqM7FQnbVseKT4l1Cm/rj
         dBEhjHaKA1WaAAwbpG+oZH4UZb20j0mKIwJEpAxt0ApzEag3Fd11TSNgr5n1jVxEqwBL
         +YTg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797446485; x=1798051285; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qJ9lTRM30g9iisSi5upzIHH/vxw6UvlEPowfW9xZArw=;
        b=cVj+C0wKt0NASVbFzJT8pHyt+qugqppnryEpoPqBO84JBd+tCDd5JDsojd2fgL3+Mg
         OZ8mJllCgfBE80P4iF0Yhxe7MLreznfjjVDo4uVbAsj0YNRShY6WNtO2RZKhJuQkFbHn
         T0YdqRCrMU4oh3ormyEgMnPoHqeL4kVtsNGOiAr71qLoXDRtvd/+C0taSZ7BsdE9K+ZZ
         MeVbtmHod9xEPVSx1TxafaarEeLnTGwr2Z9cOrN53+6qS/7BDgY6N035jgZHdFsDZIxf
         S5hmE0ziPGYPmh+wSTKSh0S/hR6vjnAbjuTa6upxOzbyF7n8IP/nr1ePrUAl7wyoSqVX
         96GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446485; x=1798051285;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qJ9lTRM30g9iisSi5upzIHH/vxw6UvlEPowfW9xZArw=;
        b=xT9/BIWtMsSHrnvTX1x8/EXwjf6YdT5NHRNT9UQoFq6aNZeAuwr24hXPKVh+cEhU2W
         N9r7TSm99NnrRF65b9fetp/XPOSFFcURcJW1n24h8td+SVpOPGNWw76sEemLfqBeRfmS
         ZtlvJfCgHi6Y9ekEUmTHvDCeu8GvuVPopRivq/gfKrz+c8vE86Bnz5KsqQZv92UsKOVk
         OmVhAyDyFAkVJ+iE9q7L6h3QHsJHJd4PJ0jrmqQosVZiYaczGK2heBoSZyDYUhUqo2uB
         ibQfxDt8jA+3EcMwB3we2Pt6lHd/JcN1+O/T+zmDJPh6mQzXVqZ/j5QoU8Klv8qH/Xu9
         Nu+g==
X-Forwarded-Encrypted: i=1; AL+hErHLAM+BNUKlWTcIjwQ2auz282/MjKAm7vcgPbVtRReFeF1D/rPIixBj0K8jr/M0fuzaM2MW1NaQsJA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVBC9H0TOHW1ORSPdFFQWxwp9bD5kBFEQMU9eUWBtHdIO+wA4B
	tHlGpbPEfkPih8Whiv3MyIUWVUI7/HKwCQbkFQTsXhLKWmC690Is9qgQglFp1TOqAhdOd3It//U
	VDqddNMHlt5JNu87z7Key40idqbOsRLE=
X-Gm-Gg: AZFdTZf8UcqsbAZSL8KYGmGQb+Hi06DAQ0epGI8FUVCpdOPKlqw6EwteU/nHl9Zgv1z
	s6SA4dymZPvxATXoRODVUQZ815gq8pKFR+E0T8XLKjrccdnDLhzZITxcENUUFaaNX/GxSnK/p4L
	EgHljpI13BEfa1ipYhte9bT7vEmT5++tge5tR4CBtXcKPkD94b+l4HhnEdT5lAf88m4k5VSgShU
	NoubirCDGkbSBXDRjSBrIcROohqWsAhWb0ZUCPSYgq4JX8zm2xerjye53nghOa7JAo892hBZ4Iy
	ONAD8svgAmpTR8DUHWtTwvxqRuXQ3jiz647bWXxM40rBTzMSZphKXxR8ljrDabF8EWXXm9yP3LL
	trJHBctqzUUIhI3CuGY8e4sZ3KmCvQpzNQ/LFEetZ7JmsqRS2FtY3tetcPApk9V/iFOgC9N9GkH
	+KO7/u90dchEPgNOQ=
X-Received: by 2002:a05:7022:282:10b0:1b6:2f95:597c with SMTP id
 a92af1059eb24-1b8ec2c5beemr3032670c88.21.1797446484597; Wed, 16 Dec 2026
 10:41:24 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAC0=j05ND84d_Fe_FoFcKGVSK=oE07rBr7nQPnLSQWpb0bPmKQ@mail.gmail.com>
 <CAJZ5v0jjfPcZX18rU=kqQZFAHqa7GFQBJpjn6w3T5UOyBYY4Ew@mail.gmail.com>
 <CAC0=j07nyMQudxDCwgZMMNrwaOUHsx+DMbPqSprACTY8zcTK+g@mail.gmail.com> <CAJZ5v0iZKeRPogmZZs=JHEF1kzneDmp25Wd92Q-30ML+aGSnFQ@mail.gmail.com>
In-Reply-To: <CAJZ5v0iZKeRPogmZZs=JHEF1kzneDmp25Wd92Q-30ML+aGSnFQ@mail.gmail.com>
From: R H <rhaag71@gmail.com>
Date: Wed, 16 Dec 2026 13:41:13 -0500
X-Gm-Features: Aa3M54pn-AGwj7oR4BaMveWSG116KGELR4I4YMMlCHNjuhbqlBSF7bn2vwaohDg
Message-ID: <CAC0=j0663XA=giCNK96icZsK82G4g+xKN50qfWKZSOs-FuQMow@mail.gmail.com>
Subject: Re: [REGRESSION] 6.f12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Cc: christian.poetzsch@kernkonzept.com, linux-acpi@vger.kernel.org, 
	linux-usb@vger.kernel.org, regressions@lists.linux.dev, 
	stable@vger.kernel.org, Sasha Levin <sashal@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

 Hi Rafael,

I can confirm that the USB power regression is resolved on my ThinkPad
T470p with the Debian 6.12.122-1 kernel (6.12.122+deb13-amd64).

Physical acceptance testing included:

Booting on AC and battery power.
USB flash drive and external hard drive enumeration.
USB hot-plug following AC disconnection and reconnection.
Suspend and resume on both AC and battery power.
Lid-open wakeup.
Hibernation and restoration on both AC and battery power.

All passed. External USB power and enumeration are functioning normal
now, and no related kernel errors were observed.

Thanks to all of you for resolving the issue. I appreciate the time
and the hard work that goes into it.

Rob
DIM8 Labs

On Tue, Dec 8, 2026 at 2:25=E2=80=AFPM Rafael J. Wysocki (Intel)
<rafael@kernel.org> wrote:
>
> On Tue, Dec 8, 2026 at 6:23=E2=80=AFPM R H <rhaag71@gmail.com> wrote:
> >
> > Hi Rafael,
> >
> > I collected the requested diagnostic log on the ThinkPad T470p running
> > 6.12.121+deb13-amd64 with the following kernel parameters:
> >
> > dyndbg=3D"file device_pm.c +p; file glue.c +p" log_buf_len=3D16M
> >
> > I verified that dynamic debugging was enabled for both source files
> > through /proc/dynamic_debug/control.
> >
> > Additional testing produced the following results:
> >
> > - Boot on AC power: external USB nonfunctional.
> > - Disconnect AC power: no change.
> > - Warm reboot on battery power: external USB nonfunctional.
> > - Connect AC adapter with USB flash drive inserted: no change.
> > - Disconnect AC adapter again: no change.
> >
> > Both USB root hubs and the internal USB devices remain visible
> > throughout testing. External devices fail to enumerate, and an
> > external LaCie drive shows no indication of receiving power.
> >
> > Unlike the reported T480 behavior, the failure is present immediately
> > following a battery-powered warm reboot on this T470p. I have not yet
> > tested a completely cold boot on battery power.
> >
> > The attached compressed dmesg log contains the complete boot log with
> > the requested debugging enabled, along with test markers identifying
> > the AC power transitions and USB tests.
> >
> > External USB functionality is restored when booting kernel 6.12.118.
> >
> > Please let me know if additional diagnostics or patch testing would be =
helpful.
>
> Thanks for the information!
>
> I think I understand the problem, please see:
>
> https://lore.kernel.org/linux-acpi/CAJZ5v0jWJev99c7XEZfJ9owsLdaPAfKGsqfCa=
Rw7ptF=3De1zyFQ@mail.gmail.com/
>
> and my recommendation is to drop the problematic commits from 6.12.y
> because they turn out to depend on other changes not present there.
>
> Thanks!
