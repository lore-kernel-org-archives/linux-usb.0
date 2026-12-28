Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798445396;
	b=DK7xfqrhC+fQmDDrJoZ5jo5s8U8bIQY1DE+t91tZ2Vl3pMh1X6IY65EpQgW1r88nwP3D
	 TrfhoJkNa56EOCGl3pIUI8DClfs+CJqcL+kk2QBry4pFYcjnJFKOPCDM3jtpFUmCiS/wj
	 P92QzUZ4q9vv7ZRlN6ftzMji6gTYPuRW3Xg21iJsF0w5OQ7Dxe8rj/rBmL0v0pPiKa/Lo
	 0+bPB3gcRs+B2W66n6m6j3m4Bgp20iPNugqMAsK1i/HTVtatJrRG6u5/kirkfG1m+8BXb
	 3n+WsrZXj5+CRVf96/m8Ju4JR16HhTL4ThhDIruqaCyCAHD/x1OfgDfpHKLMuEhiVMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798445396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=61OGQkEtNojK/QAAvqPDbYEDJ+xa6djj+KfJzdjL/xo=;
	b=ppUEC5gaocuM9yH2I+KCWyqsysdAsXde4JX6aK5J72M5OB0XeCE7y0eRYV4pZ9k199py
	 eBO7folEN1AsN5eZgvilYmDgeVxhb8Ap/Irq+RWnUJvJHe7bbvMUX+MbI7wDeo1scFLaZ
	 bhWh0UBbVGNNdGx0UgSQUsdjDHOV15K3YLqjFlc4ECC4B0ssytGi/jbRu+zZK0NYS1kW0
	 NIrAiEnOrL/0uuvWaSEcgH5tOqk8rWTpzWfydEjEefCwfw4VnU+Uv005jEhDolPTM9pTC
	 tEBvSSsqravI/uBvJzuRUroVEppyEkmhlb5hSj2C3D1bKpNhghMdIE6dEm+CeP/uMlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dcVHxeAW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 431FD606A68E
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 08:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 431FD606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dcVHxeAW
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38adbe81e8dso6233906eec.1
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 00:09:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798445395; cv=none;
        d=google.com; s=arc-20260327;
        b=lZWxkRSpYdqIg6edo7/ERHbiYQW+cVyZZfPlfQp1nl+/s0iEwklV0dDP2HSmD6ZW5T
         R3at0+KhjQ/YTrmASWGoR5US4FSaVEx+jqkDfarjx5XFPjYsFBdqCV728eDMcjszxsET
         hte0ULB8LPfqxd62bBwu6fxACkXuDe6X5GNbA8iEZBO/B0yQk4hqUq8EqydZpFlu3cFB
         WxdEZm0nlwCrb/NRr5x0NLagXn3AwHlEuVnBAxsbFC6pNBOmUEDNsQyT17ZC7j1PibpE
         srsM3FW6jYdq3GK18AguX/rV1hw6q6lsNc8+hjcmhd1+24FB+iFDd0OyNp63YHqH4aFx
         tTOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=61OGQkEtNojK/QAAvqPDbYEDJ+xa6djj+KfJzdjL/xo=;
        fh=YxJm6C5QUYjDHJ83gBCZthSRcN3QKR+LUA74cz830XM=;
        b=rU3Z6adJGPJyBX6fcdxJ/BSacR92PXtTFB2YtrnfFdWehK6c+OrywO4nHroBIdlEft
         DMjZUO219fZ7AzTCgMZa2xTYiSlN24nyvzMfL9iv8pq4F4/ykEzGTw+kvcw7CXg4lsxL
         3rvQvdaR0XKSQTvy492PU7ba6BcXMxDHqxSkqergmEYE+OY4SIXWPyzs6ORaEnLj25Uh
         4dvfoQrHKkWm4vGLWVnrTKsMwNSNB4VNje/JUxkZNWYacaC9OeY0MNVuL/969xe99Ihy
         xp4XhKDMsAg5NOQX8OWxJCA+e0jHStPSlbVwm6ccCVcgix+k/AnrvBqeuGGwKBp3diZ9
         ZHEQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798445395; x=1799050195; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=61OGQkEtNojK/QAAvqPDbYEDJ+xa6djj+KfJzdjL/xo=;
        b=dcVHxeAWNw0EPCw06RXZvEFZmK+mAMHRkv2N6Kd/ajLOEck2gr9FTWinovnBNbjdaZ
         /B2PSN9SOS4Ie62xwYBWibS9taAUheKPuXFcLbtLf7RH3FrS8tC5a/21ZkQHHcDpDBg7
         AkmJxQOpHrPKPl8JD4WKAqWitHGOFQUcjN5wvuhPCWmgSrCGPABehkfFgbhcZ/JuIY11
         4jRg48Qec0RIVsJFtcIBIC0/CaYxHEOgKDBf++VxeEQ5KZRXxZ+51mU8hCklo/GHY/Js
         56BVvnLSb1YKmjJYQP5EajQrKP4xlVNocekoTKdPylm/LK0Pv0T7bJOWO92y2D1AJFuR
         vF/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798445395; x=1799050195;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=61OGQkEtNojK/QAAvqPDbYEDJ+xa6djj+KfJzdjL/xo=;
        b=pv3zseM1rOHiFRufZcyqjAz4rVUu4HI9q4m/WsOk2ohv6TqqJFVC2AkKL68Gk0VBTs
         UD531okY9bULRP6Ideu+daauMUMWf9QShGuRdwizFDeKHaXkWbMVLxuSvP6+UyaCSv1h
         mF20Y0rBkAHWWggax4Az2RTLqe+VGzg1aK531UaelCyOuaG8+m1tFgNGFYHJxAsCIAzh
         POzNrF/0HDSYwC5Ky8Wt9RZeWLff0Wt21EkISnr80Cgxo7S4fOwvEM79cB+WQ89SoCGR
         QrH3qCUbzD81F9Z7WvPtg8FMbgYL04pTOPQ54aRoSD4cK0XV4esZQTaNnzgjkVYDUc5W
         X+IA==
X-Forwarded-Encrypted: i=1; AL+hErFEGSFgayzPZj5sWl25woL5WihOu0qWuntFtfoaf3hC6N/77JcVGxCjySeHzVMdWD4DBQLYtvRMlTI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFF43nVFDiW6NIVag9DcZUgJbzANKtfxB9Vp1/plIFn/XsiJjl1
	ScaIoKQoMGz7WejapKudwLMTE4XTtd0DZYKkAnwplPTWv2mn6DAWLUHWYml3UBmBfbP154T1xDh
	cr2fk2FI9d5GaoXvChHhUez0Zh8IM/ME=
X-Gm-Gg: AZFdTZfFOMS1kIYAhUpanHE5xaoHkdib9PccbPQbDtUHjKiSG1EaklrH2fSHyFlPb+S
	IR7QMoZDhgIUl/X4A2Ez/5dbGmJpOAJGM1JkV/rgUGHaaIXH1fyjRcpVs3a9VM17OpgxFUZZj7o
	g/OB/f/wgAah5f+wH2o7lPTRLDDKfAXVtoubcDRvRJpybEamwx2A0gHh3jgLz+L7MOl3+CD4kLw
	W4iuIp9oEO/nbve25ctBXBCtX+3IF72DIO5qa9DxqINQBYXFuWvKKo0gI76teGDzi+Jv3GvchFs
	BAITW35hf7MW//NDdVlaDe4L3T6ViW1tzBKSfTOVRpO+ENvHUyWIZjDm+G96ZQuN2CjdAwO+lGw
	ZcRysVVowHtb66UHFqWFekbtPhBSBCHoQeltXgZugEYUAyr8ZKPCctQ8VtVONL08uNX9qzLl858
	ZHAr+0Kw64eGstBHdBPYnkadctYZFTDiqzQ1gIK61Kdb1Q1Dg2kaPx+cICR5eHRoxJTRahOWBdf
	g==
X-Received: by 2002:a05:7300:d0e:b0:38a:4b1b:19e with SMTP id
 5a478bee46e88-38b27839b8cmr28105896eec.24.1798445395186; Mon, 28 Dec 2026
 00:09:55 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227212808.836130-1-alan241093@gmail.com> <2026122841-matador-quilt-e98b@gregkh>
In-Reply-To: <2026122841-matador-quilt-e98b@gregkh>
From: Alan Almeida <alan241093@gmail.com>
Date: Mon, 28 Dec 2026 13:39:42 +0530
X-Gm-Features: Aa3M54qpHcr-jZDhFmJgYGjB_v8Gs3zL3LlApUimUngZVzjlRCqwYeB9Lm60A1I
Message-ID: <CACfKefBt9mY5cHhx+EE0R3BDs9JCsoxy=ndzPb3YSCNbL-mfew@mail.gmail.com>
Subject: Re: [PATCH] USB: cdc-acm: send ZLP to Uno R3 clones with a fake 16U2
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> Wrong indentation :(

Sorry, fixed in v2.

> And are you sure this is the proper place in the list for this?

It works there, since it only has to be before the generic ACM entries.
But next to the other SEND_ZERO_PACKET devices (Telit) makes more
sense, so I moved it there in v2.

On Mon, Dec 28, 2026 at 12:56=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Mon, Dec 28, 2026 at 02:58:08AM +0530, Alan Almeida wrote:
> > Some Arduino Uno R3 clones have a USB chip that is marked ATmega16U2 bu=
t
> > is a different part with its own firmware. It uses the VID and PID of t=
he
> > genuine board (2341:0043).
> >
> > Its firmware passes data from the host on only after a short packet or
> > after 1024 bytes. A write whose length is a multiple of 64 bytes gets
> > stuck until a shorter one follows.
> >
> > Set SEND_ZERO_PACKET for it, so that such writes end with a zero-length
> > packet. Match on bcdDevice, which is 1.00 on the clone and 0.01 in the
> > genuine firmware. The entry has to be above the generic ACM entries,
> > because the first match is used.
> >
> > This does not help with another bug of the chip: it stops accepting dat=
a
> > when a single write is longer than 1024 bytes by a full packet or more.
> >
> > Tested with v7.0 on such a clone (marked MEGA16U2 2248 PH M3E28Q): 64 b=
yte
> > writes to the Uno bootloader get 32 of 32 replies in three runs, and no=
ne
> > without this change until a shorter write follows.
> >
> > Link: https://github.com/iwtga/uno-r3-fake-16u2
> > Assisted-by: Claude:claude-opus-5-6
> > Signed-off-by: Alan Almeida <alan241093@gmail.com>
> > ---
> >  drivers/usb/class/cdc-acm.c | 5 +++++
> >  1 file changed, 5 insertions(+)
> >
> > --- a/drivers/usb/class/cdc-acm.c
> > +++ b/drivers/usb/class/cdc-acm.c
> > @@ -2093,6 +2093,11 @@
> >       { USB_DEVICE_INTERFACE_CLASS(0x17ef, 0x6161, USB_CLASS_COMM),
> >         .driver_info =3D VENDOR_CLASS_DATA_IFACE | ALWAYS_POLL_CTRL },
> >
> > +     /* Arduino Uno R3 clones with a fake ATmega16U2 (genuine: bcdDevi=
ce 0.01) */
> > +     { USB_DEVICE_VER(0x2341, 0x0043, 0x0100, 0x0100),
> > +     .driver_info =3D SEND_ZERO_PACKET,
> > +     },
>
> Wrong indentation :(
>
> And are you sure this is the proper place in the list for this?
>
