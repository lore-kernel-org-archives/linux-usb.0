Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128202;
	b=AFBdOQ7xlxZ543rR8T8Si7BKMjHpWUNCiidsDOEt3xUEdzoF0TlS534lhn0HpVgUnGtG
	 F/DiNLGVa9e1WzbL+arsaWtai32qYecoCf++eP01QuDDtn4lOGr6cijYjRkTMz+Igd3gC
	 xW3Gm2LNe2rGDX0KbqrkLIPnuFqHI86vR6qvFMdS0Ng9a+ibfQNzlJruX0HpfS1eAQsLZ
	 J1TtkS55mQS+PWhLj8aHIAC+mIQJSlnoMZP54pwAZtUcRGyBmMKdURWZIAAHHmyXc/vYW
	 mnbRyrKsetw57GcO7iZi0b2Xkz5ENnzKh4vQCJUoxnjl0UeOGHRGaznaWSKgw8TVJLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rUVHybh/GnuDAlFDwt98hvbTVISz+52tqZvo7BeQsCI=;
	b=D7xibC2mSQDv7vv3AlmBtTzad8oTTL//uEOi8g3AkTK5IvwRPmHZ3TfCfWpHNetF4RSp
	 1VEy5SBli2CxI8SwmVLHtfX8pbZJxIoKM5MICwItxMNPvEMaiuPtgvh44FFhI8BI92r4J
	 qpiZDKsal8bi7nsumgVNe9KoGJKNki3KmTWWPyhIXiwXJVoJzrmT2HbjLK1YsbQuMcWbm
	 sHaF2s48xvuBuLLtoZRvLL6tg8pewjW4PdaFCK0waZAzNDKMFYNfk9BM+hRc1nzgAp5uY
	 AKawWZCfMx4rhqhzc2gcuDGCUypxl3pYBMSPZUhuR6RR6oM8ACVXMGV3iAgk2AIugkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CXceeFlc;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF87C606A32E
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 12:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF87C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CXceeFlc
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso2795945e9.2
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 04:30:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796128200; x=1796733000; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rUVHybh/GnuDAlFDwt98hvbTVISz+52tqZvo7BeQsCI=;
        b=CXceeFlcRztkofW5pbsUc1Hg9tLWWQWkThqW+pkoE1QTcgpKjQAIJ8MRANDRC+zDbX
         Dz7ijHKPJ9hU+nQENkZfYipvHJjY0X+idKjvUJLYDo/KS07o36LFbU2fdZwRFhSjYrhL
         p6po1dBu1HX/UL6qc7utn7chK+PYX7L6RCo2Offt49c8Sf60CfggGgeEgWXhXSclXze8
         YD9EtbihxPOBwJiJU+/eX5Z8M3TweMoZ/FIFLESBbWDdkEk8H6vXIYhGL9zJR+MARDZ9
         8d3iC2x2C7Ss2S6hkFgs4K2rWk5OSohJ4DWsXTZyIZ5qXjAVbqKVFMTSyMewETtr6w9A
         cf3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128200; x=1796733000;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rUVHybh/GnuDAlFDwt98hvbTVISz+52tqZvo7BeQsCI=;
        b=zQ2j2/LoWaVPBs/NW8hIT63BpVFSq3vu9li5s+R8StB/B6YKc3RoZPfPqheOX2P5kN
         tZTmeciBLy4X6rqNxZJoBSdS9eEGc8abpfiK0Walm9u8yuy+IdO1QD5fKpxh6InBd2JE
         jcdhdrErgMio2IBG4vl/Sjaz01zBLAuRjbVwxhl52kUIurZm2LizARADii1eBmPYg9fj
         OQ8ZkonyhFoXFux6yPvGFAEVAgyNpZ/Ru7G8VeSyC+3/DrNmjlZBEfbBTJhHtdiRRClI
         F7w2Qz/dJVVfqW1yo0cAm80y8Z368S8a8wmiYnNUdAgYTU41aOjok9usKVS2KiZy3EKd
         wfHg==
X-Forwarded-Encrypted: i=1; AL+hErE2Mh+kJQSpW1jcPJAju4ftIHShmoYFk+cMOAhJKxeOjn0a4SCOW0ID0+bO1wsBtl/bCR7v5C0Qwtw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8yuKPzNdjAsWKrJqzGfqxcJMtqnu4gEi+PbwlfFrfSw8mtFVCF
	VC8DvkNX8Jbw+hYGso4iiGGkk9lmZNvol9Isj9Ek8YpBueOA8/ImtLNtc4dCuA==
X-Gm-Gg: AZFdTZek284A6KNcX++r8Om48FDzt3bIU2Sq42Kxpr3hPzubWmEqUk3oF9kuPZSfEZi
	CN5TwEIq9ZHRiRd1jYYq/MYHi7nb0Aq8adnbXkY/2lyJfRQg/I5a9WyuyNTD/4vV+SrvLotYgH3
	XiArCKyGinkyXKvS+HqDhwP8HXJ2UzZxQhAYumsFhDwyja19OXQ6QnvvNfByrpputBtIFM/3tQe
	vG9Y1wFR2N9O90eLxs0xhwNmVJBqgRNELO04ClHlA7OzTDvKBdCOJWObLE8tEt3xuZIGdjfJ4Vm
	vv93OtFpc6rjPqGtR6VUrtAJyOBGpRBqOs3FtlFTmV+eME+GvYFBwNFy61E3I8faRiF3hK6t5cO
	Ryr7hb/mlreedgPw24R1frYg9+b7zjXyMnSWssfCb8PDYuXlh/P1Qmy8SnsPOJmr1uRSQb4o8DO
	8i+kasBzjCF68/wATAWQYMm3Yn1UKImizX80cTOnKw9FiVH80vTa32fpOb80UKjfRKL1XkZsWmz
	e60KmWIFJ3jBXBrHKdVTfC6UYIobtYybYQ8KXzrooT1/pixPSYkWBosrzBdAacsDSK8wAtktz8p
	RZhoCh9qxMBQNtWdwZMc9A+CGtPqIJNmwShH4Q==
X-Received: by 2002:a05:600c:4e0b:b0:4bb:6f45:2a79 with SMTP id 5b1f17b1804b1-4bb88817920mr804562595e9.22.1796128199899;
        Tue, 01 Dec 2026 04:29:59 -0800 (PST)
Received: from foxbook (bfj60.neoplus.adsl.tpnet.pl. [83.28.47.60])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b09bsm1850679845e9.4.2026.12.01.04.29.58
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Tue, 01 Dec 2026 04:29:59 -0800 (PST)
Date: Tue, 1 Dec 2026 13:30:02 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Takashi Iwai <tiwai@suse.de>
Cc: Flavio Giacchetti <flv.giacchetti@gmail.com>, linux-usb@vger.kernel.org,
 linux-sound@vger.kernel.org, regressions@lists.linux.dev,
 regressions@leemhuis.info, oneukum@suse.com, tiwai@suse.com, perex@perex.cz
Subject: Re: [REGRESSION] Creative Sound Blaster X3 (041e:3264) fails USB
 audio probe on Fedora 7.3.4
Message-ID: <20261201133002.3ca8e13a.michal.pecio@gmail.com>
In-Reply-To: <87mrqpz4bu.wl-tiwai@suse.de>
References: <CACKiatc1Bj2et4kcXDJiYx28XXxoo6iHPc9nYt3GhTCxUmdnsA@mail.gmail.com>
	<20261125203211.76029bf0.michal.pecio@gmail.com>
	<CACKiateKEggvx60zugZt_C1ejcLv55OiL6Hyv=DkF72370FU1Q@mail.gmail.com>
	<20261128064331.7324a947.michal.pecio@gmail.com>
	<CACKiatfenfh_7hOHjuAaY0DptHG2JMjQ0r8Zo6E0bfawFpXXxw@mail.gmail.com>
	<87mrqpz4bu.wl-tiwai@suse.de>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 01 Dec 2026 11:24:21 +0100, Takashi Iwai wrote:
> On Sat, 28 Nov 2026 13:37:17 +0100,
> Flavio Giacchetti wrote:
> > 
> > Hi Michal,
> > 
> > I checked the historical kernel logs for both questions. The same X3
> > (041e:3264, bcdDevice 10.90) came up at 480 Mb/s with cdc_acm bound to
> > interface 1 on these Fedora kernels:
> > 
> >   7.2.15-200.fc44: 4 boots
> >   7.3.3-200.fc44: 10 boots
> >   7.3.3-300.fc45: 6 boots
> > 
> > I found no disconnect or re-enumeration of the X3 in those boot logs,
> > and no sample-rate or mixer timeouts of the kind seen on 7.3.4. There
> > was one later 7.3.3-300.fc45 boot at 12 Mb/s, which I excluded from the
> > high-speed comparison. I have not yet reproduced the failure on an
> > upstream build or identified the first bad commit.
> > 
> > In the meantime, would you and the ALSA maintainers consider a quirk in
> > snd-usb-audio limited to 041e:3264? The setting I have been using is:
> > 
> >   options snd_usb_audio
> > quirk_flags=041e:3264:skip_clock_selector|skip_iface_setup;  
> 
> If that improves the situation, then why not.

Because it was apparently never necessary, until an unknown and most
likely unrelated change caused some problems nobody understands.
Unless 22247f502468 is somehow responsible, this bug is practically
guranteed not to be a your problem:

git log --oneline v7.3.3..v7.3.4 sound/usb/
2a66353afb99 ALSA: ua101: Bound packet copies by the PCM buffer size
22247f502468 ALSA: usb-audio: Bound packet copies by the PCM buffer size
43baee8a998b ALSA: line6: Handle period elapsed calls outside the locks
b732d57875d8 ALSA: usb-audio: Skip sample-rate read-back on PreSonus AudioBox USB
60a352da1064 ALSA: usb-audio: Fix missing sample-rate control for PreSonus AudioBox USB
658109ba3930 ALSA: usb-audio: Add mic resolution quirk for Logitech Webcam C200

Regards,
Michal
