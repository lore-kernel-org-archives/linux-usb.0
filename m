Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797568173;
	b=i53Q+NWwO1L9gy4NQKuMVN0uqkmYZtSG33x3bpZLJ4qvddCGxyWQ/EsewCmAlGfy3NED
	 2ALLvFTwRVa+jIgSDmmDfZMOWji17e0HZ8mCBrAjHSsYCC3UarB/Zc+wul6GkFlZRL7zO
	 HzrUsVwo1YM5WEZ2a+/Qa5vVvFo2DzzM3Y/PxdVVEC1Fj1C9PG8k1GbempS/jO5KCqx3N
	 7ZaLQNLeK/vYZN8yF3Tcc/bz94vzvW/J/NLG4srSIEt0C82YqQZKbgewuaQ7niksMwmyM
	 +8uogP1pxgJjZk1HdSNriNnTvqAfg2E9MkKNOUQfZKHkL7P+f/O+wTH2VYsOUyfTWDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5hueIba+j9DrNvXBulKYeJayCZW1DWqVNZc8Rs/30UA=;
	b=3EOYj60pYvzNokt/kpe3jIE2iT+E71Ex/F+uqisMLVH/ZWkFEKFkZiC6le5XkfDpDoVS
	 St3VrLSZzvgpUnPEE+hmcBSsHt5bgMZFT9i6sLkblwVe+mVCyvV2U2eMXIfF09ZM6sn/v
	 b1YYhp11sLmE2bDaDfumnIYnZhnJ4c9g3gUhJt/vHpRcd4qHX1f6LivKeg0gMbMPFNl60
	 9syAmNJDuy0o0pC1SBslKQpexLw7voPNdgax67H3XXv+7mx25rYJzH87etfPy0mgJ9xjd
	 CRvkLoWC/l9iykqJoJP047aB06dApSefWIOSUh6DYuNQGrL7hEodzw3LpULANXOsL/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PvpyTL0S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF2F606A32F
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 04:29:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EF2F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PvpyTL0S
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so953942f8f.3
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 20:29:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797568171; cv=none;
        d=google.com; s=arc-20260327;
        b=sBKX0FrIfasN/Ry1mhTWdOsykava6WO6V4dmFnJAd7dZUj+zTF7VPK6u/B22HHDyRo
         nbYfh18VvtZvr4tNa1gCGLJXJkoPYoE1hhf1CO2kjDXnvi5s3QGRYiB6JQVle1CsakMq
         m6VdfZ11QNkw/ZhwZfjllY4ik2Q3/qmhl1dUlktpl7s8/+wxAITZKOaAfHxVfgOydNcp
         mQKpqCZb7QZ1dEmCo1VD/j5LH93RH8l6s0T3Nh2oePNRQolkWjkj27rEoqxS59nRHMpt
         6xPzcIfAZfYypQ/O/RDbHf0NiVBZDe31ZKrR5P558HJNRTVJuAVfKZRJeSL2+O33U4iL
         W1/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5hueIba+j9DrNvXBulKYeJayCZW1DWqVNZc8Rs/30UA=;
        fh=8//+ILj9rCqrexlVKScB0uIbNIDCjlQjUomfqc6sFXY=;
        b=NY9m+HrFkG+eyttlbdWWj0YRKaLzUFovtJeZIz81EryREZnTzvKp2rQZGFpz3xlFDP
         WGPpTf7Cy85+CZ+SnKQKcPgQ5sI32w8qG21/szTgpX87cN5PAqtB8S46P4brQULxrWO2
         kWAK22H7tz7laADTzcu4ZUguLfneM2VQELmcQ0HdmyEfXSQn4MwSJeyTPwlS1baelBYg
         EmoD+aPBivdulPLbZGxXLhO8tkFYwsCKhX7LbXrtWfm2lcqxGPzH+lLW8+7FM8o74m67
         7GI668PCjXIAplNXdyQ6SGbpswMdnh0XnY/u8o2Bee27PRgoRvwlRTCFEgzKMyVsKi0w
         n+Hg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797568171; x=1798172971; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5hueIba+j9DrNvXBulKYeJayCZW1DWqVNZc8Rs/30UA=;
        b=PvpyTL0SF1pE9wqvSktCoBj5Et7VOwVGiUczTI1/TMb1A6KKhoIzZ7UxZYn8J3o4wr
         hRBSEdLzU0Pi9tC24q360sMo7pd7t/xfGnfIxAPLsjRQEbHTyxg0EvD08Cm6AFpRm+iR
         bplUwo5G6XTx7hIRWnBurjZUoi6yKjuYJuINCZwz0tvIOwU80DV63GuPanPL05A705Xu
         pEmUX0p2mBlQneVxkPAV/nIfSP2oAytMsQJj3jAOXmrkfzYt9HRpMO5V86bXloIa67T3
         SxsuMuQqrA+S10ZIc7uWQd2CI4+LFrpWaJF91xOi/RhEXG3lJXEstLcRakF31YMj7zbs
         2wZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797568171; x=1798172971;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5hueIba+j9DrNvXBulKYeJayCZW1DWqVNZc8Rs/30UA=;
        b=IV3q1YzfEY+YKRPuef7ZQN4kwO1pWJ/Kqr+l7cgBKTir/pShu6eCoVLvuKBAB4Mhwv
         iDfoSPxmtfM8k4Cuy7FmTo+NWFOtI93ynNg/NTl5rXXvVBTRCQ82BVVWswKL3HDTcTUP
         WZmeWjpba9NLHTJZe6u+A1e0LjV7rqpkIP8liFuaRfGH5Kcwep7sE5yRqcO5JAMFIk2X
         MKsI/uF+hoef/yEjFtrjhwOfL9b9zaKac56xBEpEDDjKMe1lHOXl+AIh8eQ9E24HYzah
         PQT5X5nb9M6U8B6sxOs0kHLy2RkhN9VXhKrD0wiUtCCIVT3QsYD/v/w/QtnpD82lvIvt
         AjyA==
X-Forwarded-Encrypted: i=1; AL+hErFDyDeyc/oixtzzfO1ARisJefGE/xN0ksujSvW2M4NZqSHJVrit/J7DP5Lj7qgKfPfSNuBbW+2Igpg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGH4ugUYb0wk/5p+2N4h9e+51+G5woOAxTNKnWJ9oHleD8CgH/7
	VzxEDf4p44agRZj4MXDHd6TpWAOBlLH7aznUn8Iu2Bo7mxKTw+gsRJ5vPvD1u8nkePtII6kKPaM
	mY5sfnQf98BtFh/nnbqsubej65LZ3q5U=
X-Gm-Gg: AZFdTZcN9gs+83sBxjTkhVOk5xx96HIKSJG22y1LmplpgPPXp5FIdmRu4MRo22fJ/BF
	s9oTixWQEZuZ5FpbYu//FtS1/r62z0AQWaFN6RSygiFJLHCRMiYdnwLB86HDCD5rgOj+mNGiAFl
	gQGgDjPM0s1+AaMxMpu827+f9mXMv9SOTEqF2V+6iKY2vyFgtgDgmsR950mbzMMBdbR00bHrJ+3
	yFqU9+ofnx/6iORFlGeH08Zv7ytM1otdGtwb6a4vjhadbn+SjwN79yGIByipvt4M94JKTGfX3Kf
	X5RhEq5M4nF5nzSG4rgy+KfzIG3AT/kx8/KQyp/an+eSY8M1mFNP0S2E4GnJ1TXmPGTViWRV3UB
	0GolpVRTzkVoIpy3BjXO46V0gLsaof3pkFJhQW4SGoemVDYCmyxBCtKl7u9s=
X-Received: by 2002:a05:6000:2311:b0:4a7:518f:bea6 with SMTP id
 ffacd0b85a97d-4ec1edcba8bmr6632739f8f.28.1797568170817; Thu, 17 Dec 2026
 20:29:30 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207115609.384-1-charlesyeh522@gmail.com> <sashiko-outbox-253985@kernel.org>
 <CAAZvQQ7iUa7bWGfxcFJ2OuBw3O1xRWOtOq2-NfFgfKHVabF72g@mail.gmail.com> <20261217002821.6c89442a.michal.pecio@gmail.com>
In-Reply-To: <20261217002821.6c89442a.michal.pecio@gmail.com>
From: Charles Yeh <charlesyeh522@gmail.com>
Date: Fri, 18 Dec 2026 12:29:17 +0800
X-Gm-Features: Aa3M54oaTm9RyFLOziwGpTKqrLjaAfPuOO2U0f3oep99opgiwS0Q74wCUZ9s0SM
Message-ID: <CAAZvQQ66WtQJb2OMaq+B1VOnvZU8eq7mpeXSPtkN_kJQBSL2Ww@mail.gmail.com>
Subject: Re: [PATCH] USB: serial: pl2303: limit HXN bulk-out transfers at 1.5 Mbps
To: Michal Pecio <michal.pecio@gmail.com>, 
	=?UTF-8?B?WWVoLkNoYXJsZXMgW+iRieamrumRq10=?= <charles-yeh@prolific.com.tw>
Cc: sashiko-reviews@lists.linux.dev, linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thank you for your questions.

First, I would like to clarify that I am an R&D engineer at Prolific
Technology.

Both of the following email addresses belong to me:

    charles-yeh@prolific.com.tw
    charlesyeh522@gmail.com

Due to our corporate email firewall restrictions, I submit all patches
using Gmail rather than my Prolific email account.
My Prolific email address is also included in this patch.

Reproducing this issue requires a specific MCU, a specific USB hub
(VID: 05E3, PID: 0610), and a specific firmware update application
running at 1500000 baud. The issue is only observed after 2-3 days
of continuous stress testing.

The stress test procedure is as follows:

1. Open the serial port and set the baud rate to 1500000.
2. Update the MCU with a test firmware image of approximately 2 MB.
3. Wait for the firmware update to complete.
4. Close the serial port.
5. Wait for 60 seconds.
6. Repeat steps 1 through 5.

During step 2, a USB protocol analyzer is placed between the USB hub
and the HXN device.

The following USB bulk-out (host -> device) DATA packet payload sizes
are normally observed:

    64, 64, 64, 64, 64, 64, ...

When the issue occurs, the USB protocol analyzer shows an abnormal
bulk-out (host -> device) DATA packet with a payload of 65 bytes
among the normal 64-byte DATA packets, for example:

    64, 64, 64, 64, 65, 64, 64, 64, 64, 64, ...

The HXN endpoint descriptor is as follows:

    bLength                  : 0x07 (7 bytes)
    bDescriptorType          : 0x05 (Endpoint Descriptor)
    bEndpointAddress         : 0x02 (Direction=3DOUT, EndpointID=3D2)
    bmAttributes             : 0x02 (TransferType=3DBulk)
    wMaxPacketSize           : 0x40 (64 bytes)
    bInterval                : 0x00 (ignored)

As shown above, wMaxPacketSize is 0x0040 (64 bytes).
According to Section 5.8.3 of the USB 2.0 specification, the host
must not send a DATA packet with a payload larger than 64 bytes
to this bulk-out endpoint.

It has not yet been determined whether the abnormal 65-byte DATA
packet originates from the USB hub or the USB host controller.

This is because reproducing the issue requires a specific MCU,
a specific USB hub, and a specific firmware update application
running at 1500000 baud, together with 2-3 days of continuous
stress testing. All of these conditions have been required to
reproduce the issue in our tests.

When the abnormal 65-byte DATA packet is observed, the transfer
is interrupted, resulting in a failed firmware update.

The following test results are currently known:

A: Specific firmware update application (1500000 baud)
   + specific USB hub
   + specific MCU
   Result: The issue was observed.

B: Specific firmware update application at baud rates other than
   1500000 (e.g. 1000000, 1400000, 1600000, 2000000, 6000000,
   or 12000000 baud)
   + specific USB hub
   + specific MCU
   Result: The issue was not observed.

C: Specific firmware update application (1500000 baud)
   + a different USB hub
   + specific MCU
   Result: The issue was not observed.

D: Similar general-purpose application (1500000 baud)
   + specific USB hub
   Result: The issue was not observed.

E: Specific firmware update application (1500000 baud)
   + specific USB hub
   + a different MCU
   Result: The issue was not observed.

As shown by the above test results, using the specific USB hub
(VID: 05E3, PID: 0610) at 1500000 baud alone is not sufficient
to reproduce the issue. The issue was not observed even after
one month of continuous stress testing without the full set of
reproduction conditions.

The issue was first reported by the customer approximately two years
ago in their Windows application.

After modifying the Windows driver to reduce the maximum bulk-out
payload size from 64 bytes to 60 bytes, the customer performed
continuous stress testing for one month without observing the
issue again.

Furthermore, the customer's customers have not reported any related
issues during the past two years.

The customer and their customers have now encountered the same issue
on Linux. The customer therefore requested that the same workaround
used in the Windows driver be applied to the Linux driver, reducing
the maximum bulk-out payload size from 64 bytes to 60 bytes.

Before submitting this patch, we provided the same patch to the
customer for validation. The customer performed continuous stress
testing on Linux for one month without observing the issue again.

Regarding the potential reduction in throughput, both the customer
and Prolific evaluated the transfer performance before and after
the modification, on Windows two years ago and on Linux recently.

The evaluations were performed using USB protocol analyzers and
statistical comparisons of the time required to complete each
firmware update cycle (steps 1 through 4 of the stress test
procedure).

The results showed that the reduction in transfer performance
was negligible.

I hope the above answers your questions.

Charles

Michal Pecio <michal.pecio@gmail.com> =E6=96=BC 2026=E5=B9=B412=E6=9C=8817=
=E6=97=A5=E9=80=B1=E5=9B=9B =E4=B8=8A=E5=8D=887:28=E5=AF=AB=E9=81=93=EF=BC=
=9A
>
> Hi,
>
> I'm not the pl2303 maintainer, but I think that some information about
> the bug and its impact would be in order if you want a change there.
>
> On Wed, 16 Dec 2026 18:48:32 +0800, Charles Yeh wrote:
> > The original issue was reported by a customer using PL2303 HXN devices
> > at 1500000 baud with certain USB hubs.
>
> Why 1500000 baud? Are other rates known to work properly?
>
> Any chancee you can disclose what are those "certain" hubs?
>
> > Although the bulk-out endpoint has a wMaxPacketSize of 64 bytes,
> > occasional abnormal 65-byte USB data packets were observed during
> > transmission, resulting in data corruption.
> >
> > Both the customer and Prolific independently captured and confirmed
> > these individual 65-byte USB data packets on the USB bus using USB
> > protocol analyzers.
> >
> > Normal packet sequence:
> >     64, 64, 64, 64, ...
> >
> > Abnormal packet sequence:
> >     64, 64, 65, 64, ...
> >
> > After limiting the bulk-out payload to 60 bytes:
> >     60, 60, 60, 60, ...
> >
> > The abnormal 65-byte packets were no longer observed.
>
> At which place are the abnormal packets observed, what is sending them
> and in which direction? Is the OUT endpoint causing the device to send
> wrong IN packets, or is the host sending them or perhaps the hub?
>
> > This workaround was implemented in the Prolific Windows driver at
> > least two years ago and was tested and validated by both the customer
> > and Prolific using HXN devices at 1500000 baud.
>
> Is this a silicon erratum acknowledged by Prolific?
> Do they believe it to be unique to HXN and 1.5Mbaud specifically?
>
> Has the proposed patch been tested on affected systems?
>
> > Both parties evaluated the throughput before and after the
> > modification using USB protocol analyzers and actual data transfer
> > time measurements. The results confirmed that the throughput
> > reduction was negligible.
>
> It may be OK if enough URBs are submitted in advance, but the Linux
> driver only submits two AFAIK, which is less than 1ms worth of queued
> data at this line speed and URB size. Seems potentially sensivite.
>
> Regards,
> Michal
