Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796037334;
	b=APi3xPiAkiEQFVKtS+659dnACW3Ug13wtIJsUgKTw8EIEQftA8cfhtzxzMVb8pIPU/Sv
	 YTxfOXWA+ciHvPfUeYxaAAZ2bS/qewErmacgeWWAFUnBu2kYMk5S8y0iMGwlxdRWz6Ned
	 cKrxkE6Rzt1Wd3nOGapso7sk32M51eKNDZJhnEFxW0r3Ny5N3C109+Ncv3uJcjPKMwbHo
	 SlLDT+PtfKFOV+inJXXJ6/NXlryh7zzL8PPLsSzYwBSDEuJs+kuuq3rtERJjJF4bhy9AJ
	 uGM9/hSCO+ElLN8Qcpio5S+oPbQ598k3HfAG4JQ/QGCSbtqu+N1Ok5AfCI7BRQhD9ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=3eh40MN1NgUiip7oXC4Iio66G1lPxCg0azXFPFPRfb4=;
	b=Igo01qWdK0qtXM2FVaq8g3rpEsQxEgRfyZ8dl+U6qKhbJ1UGdn/MVHU7/plTV9LoTEzo
	 wgqcOdRoCIAqHFLSrsCvnLP6UjHnhbY9Q+yQck93FwJptmxndrGqt2vOXgh+MabFyum11
	 /uZGyssXfEFbwh22uIA2eLdRc4zYbljlGAOesx4og8lPcp7+0sCp+KnItn275XdElUdXA
	 sm5Ia5IV14pdj91L5ZvewncYcz9s/+/Ut9ZqG8VucMSovcvpVZ23H0XlfJw7OSGbf4zFs
	 n9s4WwybcdIUkXK9cMdl9h1zPkhsQl3o5BVbuumjaI3iwT8ASXLM9IlDOSA0p0cT2FQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SHxesIuD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D0A606A31C
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 11:15:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50D0A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SHxesIuD
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso46092715e9.1
        for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 03:15:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796037333; cv=none;
        d=google.com; s=arc-20260327;
        b=Icc+Fy6R4N9rOk3riTKSZC6rB5BgrqJrnbx9WpwknqwqGPrEocxQ1uZIjDMg8w/13b
         5A1Q99Oq6yOfrKOhVDujcxjbWX2web8VHv41oP67hbYv7G34hO+NI/Z3nGhlmyZglO9O
         j7PSZ8Tfu/GWYR8MxQqnq5aeRXEjuEYBLeCyF8552Q2uM5//YXI10fKFUBAUwE+aTkUF
         OrE6aK4fpm6zCBck+HnRzrisIPmjBmWIWm50drkrg8oBplLcE0iG/nyaTMa+dYZEA7NV
         HIc5nsHILbpTwVpboR53DjlqYwanogYpYOOPxky4wBXwL0OT/dCuivV4IqJuzFrrmsGc
         ph1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3eh40MN1NgUiip7oXC4Iio66G1lPxCg0azXFPFPRfb4=;
        fh=Sb8SbkRISI8HmBqgxjS48cDDCZY4No/uxCJ19ECAvIQ=;
        b=IQFtBLePHw+d/wji3DInl+6ForYLQHm39tw+Rh9VolIjWBoakWBgkxqJgJ0n5Jw+v3
         1LEFnjinBHqi1EraQ7HoCrcgMUNqGhmYr9bPrjUW4n+C614fIs9jU0+CAew9ZedNZqpX
         +klHCfzkjxxw3YwXsMNST02RHVG5k9eezXyPSHmC5Pb3j0N+AQfHoEZ3h0+vRI19EX/O
         QtOhXpP521bOCsK3Bu21omCb9CrgAeeZMVA2tb3YOLaEV5lwQhAB5dSE6Se/1LhLXsqK
         fTyJ5RPg1TsEd/yhEEM26xaqSrRo/DiplDEC3FlPQ0LUgoDscXyTvLAhTtbizI8Ss/56
         tp4Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796037333; x=1796642133; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3eh40MN1NgUiip7oXC4Iio66G1lPxCg0azXFPFPRfb4=;
        b=SHxesIuDo6huec6Urm2BmbB20OAgamaGGu5Y6mMV0MpXEDT0n90Vlw6caHenQvpyK3
         d9AXUsx20UrkvOpzpJ1C3LMR5q9GKXUlDk9rF09EvQOICjeqgWqKE+3CtD1Zp+k2dT9A
         RWqVc+H2yfUzYcZOEVhnbLpjsfWk/4n9JHa5cwvtarauk0VtbrHls4c92Z6TNq/6yYjd
         rxtyZauDPTxZm9oftSoSFiikSscEW1cXm0LuwVFMrYhftrjVs15tcMVbN8tiuEhFThHi
         vlCfRwBn/750f9JzTa8HtKaG8qcCjPKJMioAkz7Xok813noeGlv6ErdQQYUfqxT/HAgD
         a+vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037333; x=1796642133;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3eh40MN1NgUiip7oXC4Iio66G1lPxCg0azXFPFPRfb4=;
        b=hc7kofO34XIOPgHZ8eh0CKLT+KaSDMJCNctID5jRJf83HNpc9HHPS2DfKeYxd/FWLt
         2Sc+9ytoWCXPl8cfxZwQtfYc/Dqy2T7ezLI4ymdmGumhd9nfOwgj4tmx43pZGCcMwj2p
         ErusD1OAWuAfa8GObZMVVOhofJrwmveINaRNBjf1BMtSoDuyAOuK5qlJWbnCjjSTYQz2
         JdtnrCnBY02p+oO2cUK+cuEO2udsx7h/MA7D98G4pUsy+GjBOnUs2nuKG7x/Z2rTOpLl
         Cy30nI9h2vHGYG30/HvEuEr207acpmIHSnRA9SIJSYgHp0RNuZRMmceNkmud4t/7D5uS
         1v9Q==
X-Gm-Message-State: APuU4Z+6U+u/hUGRcCAy3SWJlagBZnCWd2Ary36gpB9NEdwG2T36w19A
	kftsWav0GzRIG3BZIRAxCycDjlATed1w1CQ3xFoi577HtiTCv2jPrGAxRqFMVnSprFB66oJS/70
	2MWmuZ2TqPyHRcyFVGV3+2kSPNjY3TSlQSCzK
X-Gm-Gg: AZFdTZd3X8nz1/uPPeHreIHNrvpeplpVjVkSbCnQR2uydN2R9/D8fgslM4IW2j53HQB
	mtqZ2HO+XY8BATxwfCW6Z5uZnmxw/v9c/JASC8MRfPZHhQrWS2UldPmg/Rbfxt8hW2kkCmhj/y9
	2A2GfjxrWZDfgjYHd8yi39pQnp4XdP1ogvjuFzWFG+nQIJNKZUqHnLCQ26KpLwkqGbAssptJ1Id
	ag1lQvXbRjYicFUkWeaYXXj7bV/eJtMH/MmsJoEiui2yRAWLDwR5HPrNCq+grbRAcbOzTPZnSyn
	k67u6im569iBgWi2wQGyyH/radO6mPX4dWbCxRrvRKnlbQyFWPkehn/zm9GrO6NkGypOljfaqeN
	0AKZFWMAs5ff2CbuMy+HUng4q9SusofGzRkalL7bxoRvV4MKniqs6X5Jh+A==
X-Received: by 2002:a05:600c:1548:b0:4a1:e00b:a10b with SMTP id
 5b1f17b1804b1-4bb88800020mr699142975e9.7.1796037332504; Mon, 30 Nov 2026
 03:15:32 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128084355.721820-1-maoyixie.tju@gmail.com> <2026112925-skipping-ditto-bada@gregkh>
In-Reply-To: <2026112925-skipping-ditto-bada@gregkh>
From: Maoyi Xie <maoyixie.tju@gmail.com>
Date: Mon, 30 Nov 2026 19:15:19 +0800
X-Gm-Features: Aa3M54oINH5664Otj4bQsPKnKKhCaB9O8vrsB8XV_9p9964pRkbjW7523l4-lK0
Message-ID: <CAHPEe=HzLZOvo0PEHm+JkyYf4WU0KVVuWthQmaZ4vKnBKmyAPw@mail.gmail.com>
Subject: Re: [PATCH] USB: iowarrior: ignore short reports
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, Christoph Jung <jung@codemercs.com>
Content-Type: text/plain; charset="UTF-8"

> To be safe, as you don't have the hardware, why not just make sure the
> buffer is set to 0 so if anything "leaks" it's not actual junk?  We've
> seen patches like this break things because drivers assume that they can
> handle these types of "errors" just fine.

Agreed, that is safer. I will send a v2 that keeps short reports and
allocates the interrupt-in buffer with kzalloc().

Thanks,
Maoyi
