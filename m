Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796145243;
	b=z+TVJNKYTTk+sSJbe/audysbcHxXjwd4hAzZ5UiS4tZ1APmKlyIS51AeKy4kfaB2kV9d
	 uDXiudHjHcAtrhd0W+btIfyTwBscV3A6xj4EtPkJnAcMBLKBMSBfsIfz86Ziy+f6PX2g3
	 CpGOpNEU5CDsRZF9aANTYmVa8eWXhDXEzezgeQKyNlzY45Vun5bRMM/dAO97xGNXiEJtu
	 Q0+lWUQNZ2ePpTJxIyrA+/4g89WdV5gQ5eme6dGngvTzNZ8RPrLpvvWIc7GszjAbovyQV
	 wEYWn5RqVA1zNxk8+Imbtk0myv2VBOiuifel929c18ezexSj5JEq2NrXEIf0M+HGTJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=gxIFnQk0fQUru0xksA6H6QhbLRGyKL6JRa3cTK8LXEs=;
	b=fkoaOvJLnHe90zy9tUlFTUTM4FSI2EFFfxzOHdIdmtuqkQAVCZHxQ7WMVQ5iWoG235lT
	 MKAMVPAXX4D14LwZXci1V6D5hAyEM6WFCTn+GBh194oN8IOeYDANA98gB5LeU8ViAk/bq
	 dFfnryl74rrj/r9AlgTj1fQtWOVcbcG8POo8idpVEtAApt//lafSpS2N9BR0t36XW6bFh
	 sXysT4k678G70IwRvIzZYAbta1+0Lxm2sKQPftNroreuaepEoElRinveEv91gjJYkPsQB
	 xlt/4gwYySuzcHUvWMRYCqnUv+nbdF47EQsKjnDV/Tc83e5E9vr17VOM9KuE3tj673g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OmS2Efy9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 055F3606A322
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 17:14:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 055F3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OmS2Efy9
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f0918f9e6cso40447195ad.1
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 09:14:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796145242; cv=none;
        d=google.com; s=arc-20260327;
        b=KYHZ+g9BYdkaqIzZH0WYVUmaqJUXqQYiRqFfGfotAD4rx0oSu7xmEV/AlKa0X7asI7
         eFCzMZvk4j98qfDdDGjHTUORMIcTcBs4MK1ymKyQwU02Sfim4CGXbvEwMfDfJmMYimne
         QsM69OOxO2w6egCysEXMqo9OAcVwxr8ba2J3rOmB4MC2PT6Ka0mJmY+mZHuiGGFZxTx6
         cHLrBCX1/KqDGUHwpK15IbwE42uVpBFvrUQQquhJkWqyKzeOL+o4VTBbf29jfND7WMfM
         HBPNhnloOjHlXoIEhOFMTLEWc2IKTgajJ52FPMq3mq6+K0+5j2W+nriL9ZNTE178DF1R
         zo+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=gxIFnQk0fQUru0xksA6H6QhbLRGyKL6JRa3cTK8LXEs=;
        fh=CEM4otQ5CBlEVLEuJVlLgq03yIdIlMVcs82gXteF/3w=;
        b=lF3XAe1GJWH3xtzCpwznn6qvHdw+pFdwmMQ8c1711rUZA2lnXrgpFQxS1upOkVV6vZ
         IbhZ3n7cehZemVyPsfQMnPXqc9tgURlSQ8y2phjLXEuQttN5uYRJtPNFDs6Os3zv6/ei
         TT+exM0hZXkF7dDzEm438otPrhz8FOcwWn7BZkjrrPJ8Pu75xcuXeeEAM+XSCjypCoFm
         vbX7oUAiJxp4NL6ZQuH+ChHKZhXzfG2Y198cAmCoHrIHcmaIfXlbi6kaVtA5tPe170VG
         Rq8pvZi0OmT6YshlrVjoTVczQI4BrhILHnOwTekgO6Pnv/BcGyKxmeRA/6Ghd8C7Dzvc
         ENIQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796145242; x=1796750042; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gxIFnQk0fQUru0xksA6H6QhbLRGyKL6JRa3cTK8LXEs=;
        b=OmS2Efy9k/PNTnNTY8Lq55KFPng+SAw6+BIzL4k3v4CE2BgvzIPlSkK22w558VzeKC
         PsuRUZ6u2gSk6BNhmyK78xKANnEOnAnBIc+hTdif9PbUZ5fcv0TC+0rRoFt0qUxAzinH
         8CYh723/Wh5XIt5X3gQsg+kvipRNquMyTMhDxE1IGyUyn2+tL11FnExklQKWLuznMLNZ
         lFFGc+uQurSnOHsYQXKePYVHTmnQDqdN9QTDV94BOhH17su3BgSW/SaA3ddZ9el8nUny
         o81/Oxn9DBPQi4QaeGx7jbLlyhrrUCKTfkDJWW3EaFs7k+MKOSMEyF7LHVQYZLSSjyN6
         4e9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145242; x=1796750042;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gxIFnQk0fQUru0xksA6H6QhbLRGyKL6JRa3cTK8LXEs=;
        b=SPA9KnCj2L3nSkFnuK+3IxBatxqUp0iuYVatThyMF0qnIfCKFU7XTGLy1+YrJtibfq
         wzwBSDI0N91ixTnXxZPC1laN6YcghRPm5l9iy38+09PFlrctqMPdyaH1jXYiuHGGaGay
         BsLKkV8Dw/yHhJxe3TEyDzs2fHtuetCkl5fEz/40Nw4GR17E0avCTLGR9dn8cpLZX9Fe
         NwiPg9Jez9j1gIEJ3QsFOvf6qnPUkiBCrqsCO0thfxT5gJNptzZVXrNDY4ak53zIRlxB
         XMrcUxNfeB8+soHvxIqjxdHl98/blMm4OJAuBKC9zI/9b/u6tKYU6Q+qZ9IZdXirPaYZ
         2aGw==
X-Forwarded-Encrypted: i=1; AL+hErGVGa4SeRYGOgB0y8KnLUHgbTTX4HNxwjoLJR6+gp+aCZJ+rFah4mifNbOyBqTpvVnd/00KLpNlf8c=@vger.kernel.org
X-Gm-Message-State: APuU4Z/RYGMMD3ePnZO4TMTFFdee3KV3u71NBejbmnHk1HpPvDzn9N0Q
	9RSeK0FqJeRx3i3iVrF61GbHuybL2//+p63/5OCPywwjqGguYlWd39PH4xBV4dICH58ut58qxTQ
	d8cs6jhKw1bRZK1UdY8qna77+3EX4gAg=
X-Gm-Gg: AZFdTZefPiW6s6STbNlcNDNu4GBNbn5GUr8agQ9puabENXSLcAodfRttq6EVYrtIl+q
	JXpjevOIz048AhL4Yv5qGla7NLL4GJgpOtpDTZpV2fZ108LQ9FkSXWv7uyXM9xZpDnNJydDZWQu
	KJHZgvq+hK8QKQip+1xVBD9fZMLHciuCjYM5vHs2KIAy7rsWKLsUYhMs8jt7j3tifZPiY86F22t
	cN64QQAsuZ7GDRKcJ5NTGfjtOiNswcPhNZv4urgOmaolPMHCvSa+uo3954eX5a1CaZou5WKisOE
	u7fZ3eOdfYOOFe87yLOGjNwvYEVdSQs/27dC5TX4YmVgkkVtxqFAZFNde1UZRAr8x/efIXF8nSV
	tAeYLMtY5z+XYnXJkHKe8ViSnoM/cBPTBES45CVhNZpi4YH/9v8vGgzOQCX06e0JMRET9gP4HQI
	Em3kuWvsEPyPSm
X-Received: by 2002:a17:903:26cd:b0:2f1:5c05:f967 with SMTP id
 d9443c01a7336-2f15c05fb7fmr41781115ad.54.1796145241968; Tue, 01 Dec 2026
 09:14:01 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CACKiatc1Bj2et4kcXDJiYx28XXxoo6iHPc9nYt3GhTCxUmdnsA@mail.gmail.com>
 <20261125203211.76029bf0.michal.pecio@gmail.com> <CACKiateKEggvx60zugZt_C1ejcLv55OiL6Hyv=DkF72370FU1Q@mail.gmail.com>
 <20261128064331.7324a947.michal.pecio@gmail.com> <CACKiatfenfh_7hOHjuAaY0DptHG2JMjQ0r8Zo6E0bfawFpXXxw@mail.gmail.com>
 <87mrqpz4bu.wl-tiwai@suse.de> <20261201133002.3ca8e13a.michal.pecio@gmail.com>
 <87fqwhyx2x.wl-tiwai@suse.de>
In-Reply-To: <87fqwhyx2x.wl-tiwai@suse.de>
From: Flavio Giacchetti <flv.giacchetti@gmail.com>
Date: Tue, 1 Dec 2026 18:13:50 +0100
X-Gm-Features: Aa3M54qUuHLWfecpv19PkmTvfbei_ZQUhkJwv_1UT0_1MTjvrMcMSlrc4Ka83T8
Message-ID: <CACKiatd54XMRgCC0aXZag4XAZUHHvZhFLfbdEob5DyAk-+=JHw@mail.gmail.com>
Subject: Re: [REGRESSION] Creative Sound Blaster X3 (041e:3264) fails USB
 audio probe on Fedora 7.3.4
To: tiwai@suse.de
Cc: michal.pecio@gmail.com, linux-usb@vger.kernel.org, 
	linux-sound@vger.kernel.org, regressions@lists.linux.dev, 
	regressions@leemhuis.info, oneukum@suse.com, perex@perex.cz
Content-Type: text/plain; charset="UTF-8"

Hi Takashi, Michal, Thorsten,

I ran the upstream tests I promised, using the physical X3 in QEMU USB
passthrough on the same Intel xHCI host. I tested 7.3.3, 7.3.4 and
7.4-rc5 in the guest. The host was still running Fedora 7.3.6.

The X3 kept the same USB ID (041e:3264) and enumerated at 480 Mb/s,
but presented configuration descriptors with two different total
lengths. With the 1245-byte descriptor, all three guest kernels
registered the card without quirks. With the 893-byte descriptor,
enumeration alone succeeded, but stock 7.3.3 and 7.4-rc5 both failed
during the ALSA probe. I did not capture a descriptor-matched 893-byte
run on 7.3.4 in this tracing series.

In both failed probes, SET_CUR for the sample frequency on clock
source 0x21 succeeded, and the following GET_CUR returned -EPROTO in
the guest. On 7.4-rc5 I saw -EPROTO on that same transfer in the
physical host's usbmon trace. The host's "Event dma ... not part of TD"
warning appeared later, when the device disconnected again under a
new USB address.

I then tested the 893-byte configuration on 7.4-rc5 with
skip_iface_setup alone and with skip_clock_selector added. Both
allowed ALSA to register the card. Starting stereo S32_LE playback
at 48 kHz still disconnected it in both runs. The physical bus
completed SET_INTERFACE for interface 4, altsetting 3, then the
next control request completed with -ESHUTDOWN. I still haven't
tested the 16-bit altsetting in this state.

So I don't have a good/bad pair for bisection. The VM reproduces the
failure with both 7.3.3 and 7.4-rc5, and the quirks only get past the
probe in the failing configuration. I would hold off on submitting
them as a regression fix. I also don't know yet what causes the X3
to switch between the two descriptor sets.

I have sanitized guest and host traces for both failure points. I can
send the relevant excerpts or collect a targeted trace if there is
something specific you'd like me to check.

Thanks,
Flavio



On Tue, 01 Dec 2026 14:00:54 +0100, Takashi Iwai <tiwai@suse.de> wrote:
> On Tue, 01 Dec 2026 13:30:02 +0100,
> Michal Pecio wrote:
> >
> > On Tue, 01 Dec 2026 11:24:21 +0100, Takashi Iwai wrote:
> > > On Sat, 28 Nov 2026 13:37:17 +0100,
> > > Flavio Giacchetti wrote:
> > > >
> > > > Hi Michal,
> > > >
> > > > I checked the historical kernel logs for both questions. The same X3
> > > > (041e:3264, bcdDevice 10.90) came up at 480 Mb/s with cdc_acm bound to
> > > > interface 1 on these Fedora kernels:
> > > >
> > > >   7.2.15-200.fc44: 4 boots
> > > >   7.3.3-200.fc44: 10 boots
> > > >   7.3.3-300.fc45: 6 boots
> > > >
> > > > I found no disconnect or re-enumeration of the X3 in those boot logs,
> > > > and no sample-rate or mixer timeouts of the kind seen on 7.3.4. There
> > > > was one later 7.3.3-300.fc45 boot at 12 Mb/s, which I excluded from the
> > > > high-speed comparison. I have not yet reproduced the failure on an
> > > > upstream build or identified the first bad commit.
> > > >
> > > > In the meantime, would you and the ALSA maintainers consider a quirk in
> > > > snd-usb-audio limited to 041e:3264? The setting I have been using is:
> > > >
> > > >   options snd_usb_audio
> > > > quirk_flags=041e:3264:skip_clock_selector|skip_iface_setup;
> > >
> > > If that improves the situation, then why not.
> >
> > Because it was apparently never necessary, until an unknown and most
> > likely unrelated change caused some problems nobody understands.
> > Unless 22247f502468 is somehow responsible, this bug is practically
> > guranteed not to be a your problem:
> >
> > git log --oneline v7.3.3..v7.3.4 sound/usb/
> > 2a66353afb99 ALSA: ua101: Bound packet copies by the PCM buffer size
> > 22247f502468 ALSA: usb-audio: Bound packet copies by the PCM buffer size
> > 43baee8a998b ALSA: line6: Handle period elapsed calls outside the locks
> > b732d57875d8 ALSA: usb-audio: Skip sample-rate read-back on PreSonus AudioBox USB
> > 60a352da1064 ALSA: usb-audio: Fix missing sample-rate control for PreSonus AudioBox USB
> > 658109ba3930 ALSA: usb-audio: Add mic resolution quirk for Logitech Webcam C200
>
> Aha, I thought Flavio's suggestion was something that isn't directly
> related with the regression but an improvement in general for that
> device, but if it's about the recent regression, it's a different
> story, of course.
>
>
> Takashi
