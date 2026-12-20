Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795807;
	b=HfdX94SVlxlXnHLCN7CQ2HhLdeO4d4JLUDaUGL0kwDwZcwGETjTfCUc/a5InXSGhAG5+
	 sfRIOVJh05gReBTRpAJwu1QH702SLoUgQinaWSuAwKDQpULsZ3nE2zj2zorG+y6uxQTqG
	 PIwV3CGxdsd2dAuPIhdg9hBja5zhq4IJmQaf8SwPUWgjvTLtIJJM+9mz1SpTxfAD0r23U
	 9kfu6ZU+doNOw2JguCOdJJFX9ApUQHSfsNmorBxNv2lQkEfvAT2xI7taqjtEuo8YiWO76
	 rXW8OD9HeC+VLBa6opIwV1VdAFJEzMErN4wVdb5ifjdLqJubzEMonp8oeJOK2gZHaWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=I/AAs3YkvKeq6fHGPbuiRsa5OtAD/VZJflMrjPZTt4M=;
	b=mB8R42/rK8rMosP58XTuhEpsRDM3/S0oNIdoc7ldQBv9Vpewjk82Wru8pXigzgxLg5BO
	 iu5Ia+/hJmwIsMQwr67Ytb/DqDDIHzY69kUU5jUVUihffYcME6Zh50l0t6dCMcJsaDvEn
	 zh4sr0Ht8kd+35B1lCdwLcHGqsUm9HlL+DcQKJ9pZyf8MtPShYFMePGX0/XQV8nxXrrm/
	 94Qw8Cj8F7ISQrWiEOCvDzgNvwMgZ2cvATg7FSO81sWt6H0BRUh+CyJSgDLuNl4VORbP3
	 1EMk/RqThzSv/jQVjLky26ZNgKsoKv70VNpEAEMHuym2Kc+yBG2FOt1ncM/d+RGDJEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DHyblJD+;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76FE9606A32F
	for <linux-usb@vger.kernel.org>; Sun, 20 Dec 2026 19:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76FE9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DHyblJD+
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ed55f28ac3so1421531f8f.2
        for <linux-usb@vger.kernel.org>; Sun, 20 Dec 2026 11:43:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797795806; x=1798400606; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I/AAs3YkvKeq6fHGPbuiRsa5OtAD/VZJflMrjPZTt4M=;
        b=DHyblJD+608BjUAg5NwsNaSurDrHNW7fynrM3PPRw4Df2MseO1irDSXP27u0igm3MV
         OxpHo7/rWm2whjAzmX7J/SKRYwITqvXfMS+LHgIqYs6VE7VsrqzB5kvJPygabzBPNXAl
         YKxpBxd52T5PkpqKk6XFbbnqNJMj1/3kc8SkXR89UrakQPPQl6zuqq7IvPcl5R0ESqfm
         jxF3Dr0dc+IL/2Uvl1O+NPR910vdsTlMrnIvB/3iR8ipzlyeXc89x5sCLvbZLoel1+TK
         RZuyQ3//EIsuAYBr2ZPuI+h/iuFd0j15jw++P55vzEfJtvi2XZaxCfKNUHXsKKuMfl+F
         JpLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795806; x=1798400606;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I/AAs3YkvKeq6fHGPbuiRsa5OtAD/VZJflMrjPZTt4M=;
        b=DuEJIelIZBILijREvGIa9n0CkBgiNzyVs5bqRUmwFSVq7nEr8P2pUnR12dN365h3gh
         c/kYqDjHBpFrFYYcnutn/SS9BbLBTsBmznwxQAW0zZQ7GrHvFuj3pAd0aH5AAcXlFI+a
         V4sbKInjCTPipcUpZYoLyn6xq4nMFhdQFdrYwkhWVZGW0qWIOr6G3U/klKGIggbhLx1b
         uCP5gdZHud/73hENDt2nuEuwRDUq1hnlAZkHHfQvhbDBm7nQnZHmMjKPDmfIF65Fqxcd
         F/mYqT6ltJ3M5iL1Tn+/tKY6rvCKrPJxeTeLygRJHAusQ76Dv/2gAiJzgOTXlw7o1I/p
         IEhA==
X-Forwarded-Encrypted: i=1; AL+hErGpdzkwzGdiZ3ns33OHAKkr5YmVYFnStcw/j8Nx7r+SRY1cozFC/bXp/U6a/4xe6T7rr+XmwwRqe+Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXfdO5LqJRlHLb5mcyLeUAQCpBGbiv3grjNnNw+Ckj/673rbGG
	CNl5ivG9VLXI7vzNW81cbM66DqgXanEigEwS3dCV8RwjWuR6+y3g1vVw
X-Gm-Gg: AZFdTZevSrWZ8ePVijXYhbykKy2gO46UcxBtxcANSbwqkguf7+2oMJGZdb9FQSJNfkh
	RUSXoycJc9+dkA6VlSkPS+5gmXvhAaHK2aV9XemSPEoH2Ht+PwuKvKpggd9ORTWddJXV5KB7OCm
	qp9VQOpKH7M7i7lgq6GFr0/9tsbL8UeFsoRJ3CjPtGZmRI7uIiIpyYwVxyhjytZ1xA/ygy/fIqa
	FyqlaPwPnXn/njUek7/zbdpHRtWv+co5ynp6PO7zkUR9joND3U2OA7Z233WhqX0tLVHbQvc8KOg
	jbF05qJr3XZoW2GnvT+LeR+YakPN7j+o4FI9/lpTPXzHIyfrue+Q28zM1yNtJf0PyMRX+U4YA0E
	tjdSc2JMA0FCPdRbmohQ1LOSaF47UTt03bsMMJzoaKgkBkrzSmEmAVQMlzb2pNKkL06R8ZIel9l
	AGvjDyfiG7cLCkECzNbnlnH3loGnmyDw0VCctqc8H4IUdnM5Ifs6UQbOyvfupc9w/Wz7oLZHzd9
	2C8ja1n/e4qyq5DTZgJkDaw55Mdn/9CXvu5wmCFDZOJWaZQeIqNJY3AD1UVpyETb9swDnCIJJrH
	+g0OW8hE2+mf3svtjmqGN4evooLLHAvwSODPAj4K+OwjFzVU0kVPm0zooDogwA==
X-Received: by 2002:a05:6000:40ce:b0:4eb:b9bb:6c48 with SMTP id ffacd0b85a97d-4eee3e77722mr8866367f8f.33.1797795805675;
        Sun, 20 Dec 2026 11:43:25 -0800 (PST)
Received: from foxbook (bfi180.neoplus.adsl.tpnet.pl. [83.28.46.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19de66esm11751940f8f.39.2026.12.20.11.43.23
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Sun, 20 Dec 2026 11:43:25 -0800 (PST)
Date: Sun, 20 Dec 2026 20:43:31 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: =?UTF-8?B?VG9tw6HFoSBQcm9jaMOhemth?= <tomas.prochazka1884@seznam.cz>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Alan Stern
 <stern@rowland.harvard.edu>, Nikhil Solanke <nikhilsolanke5@gmail.com>,
 Ishaan Dandekar <ishaan.dandekar@gmail.com>, Jonathan Corbet
 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, linux-usb@vger.kernel.org,
 linux-doc@vger.kernel.org
Subject: Re: [PATCH 0/2] USB: read strings before config descriptors for
 ShanWan pads
Message-ID: <20261220204331.6228ee1e.michal.pecio@gmail.com>
In-Reply-To: <20261214011221.850592-1-tomas.prochazka1884@seznam.cz>
References: <20261214011221.850592-1-tomas.prochazka1884@seznam.cz>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Mon, 14 Dec 2026 02:12:19 +0100, Tom=C3=A1=C5=A1 Proch=C3=A1zka wrote:
> Certain ShanWan gamepads have multiple modes, each imitating a different
> kind of controller. Experimentation shows that they decide which mode to
> switch to based on how the OS interacts with them. Specifically, when
> plugged into Linux, the controller currently ends up in Android mode
> (2563:0526, where rumble does not work) and when plugged into Windows 11,
> it ends up in Xbox 360 mode (045e:028e, where rumble does work).
>=20
> USB traffic captured on Windows 11 shows several differences from Linux.
> Testing shows that the relevant one is the order of the descriptor
> requests: Linux reads the string descriptors last, right before
> SET_CONFIGURATION, while Windows reads the device and configuration
> descriptors again after the strings. The rule appears to be that if a
> string descriptor is the last descriptor read before SET_CONFIGURATION,
> the controller falls back to Android mode.
>=20
> I initially thought, based on USBPcap, that Windows 11 does not read any
> strings before SET_CONFIGURATION, and delaying the string reads until
> after SET_CONFIGURATION did make the controller switch into the right
> mode. However, capturing Windows 11 in QEMU showed that, at least once
> the controller has switched to 045e:028e, Windows does read the product
> string before SET_CONFIGURATION, but also reads the device and
> configuration descriptors again afterwards, still before
> SET_CONFIGURATION. USBPcap does not show all of enumeration (see also
> commit 152f174a1361 ("usb: core: Add quirk for 255-bytes initial config
> read")). The host enumerates the controller before passing it to the VM,
> so the 2563:0575 stage could not be captured this way. More detailed
> testing with a custom kernel build confirmed this: the controller falls
> back to Android mode with only one of the standard strings read between
> the configuration descriptors and SET_CONFIGURATION, with the strings in
> the same order as Windows reads them, and with GET_STATUS sent before
> SET_CONFIGURATION. It ends up in Xbox 360 mode if the configuration
> descriptor is read again after the strings, or if the strings are read
> before it. Thus, I chose to add a quirk that reads the strings before
> the configuration descriptors, which is the simpler option: it only
> changes the order of the requests and does not add any extra ones.

Hi,

Honestly, I wonder if it wouldn't be more productive to do the thing
that Windows does, i.e. re-read descriptors before SET_CONFIGURATION.
Seems to have more chance of being useful for other devices, similarly
to how we made the quirky GET_CONFIGURATION length 255 and not 9.

And I have to agree that doing something which is *not* the default
behavior of Windows (nor Linux) for all devices by default may not
be a good idea. In theory, devices respond to request and the order
doesn't matter, but we have ample evidence of crazy devices that try
to fingerprint the host or expect a particular enumeration sequence
and simply break if a different sequence is used.

So reordering string requests before configuration by default doesn't
seem wise. And issuing dummy requests by default is wasteful. So it
seems that allocating a quirk for this is unavoidable.

A single mega-quirk to enable all the "pretend to be Windows" hacks
at once could be considered, but then it must not include hacks which
diverge from Windows in any way to avoid regressions.

Regards,
Michal
