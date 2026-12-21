Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.75.78.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797814472;
	b=WMgyhGuqswEizxdAUvjuH6JkYwXNSIe1hSUkuR96VWXpNAVlC8hpQoBjMh9qmt4n/pTC
	 heFv37kS1PoMAhmn5jSGOeg7NGUrvh8Cp8eP8wuw4vDmyNUzWwwFhVO8kWlcyEm5mq62K
	 DNN7IcmtSl8mg9rgwd7CyY1XhpPlF2NqX1U66SB5CGbSE0UjfE2jidUTLiNb3dVSeWi36
	 KzxpusDJKQ02Nl5YU+kIBXxscKzpVL67pjY0DYYemmS3QmPq1/WcDyXumhYngO+jkJ65n
	 w/UjDxj0VrD6nIGhwjpjpeVeCdWIehlKZDIVwTmmxyo2UjKF0/XtzOlMhX0UUIDGYGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797814472;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=9FS2qtU51brc34CG0HDKDyHtsnss4t6onDTgDsrm+9U=;
	b=pTJ4xEevBhZJl0XH+O0rekvXs7GrVQCTa7eg1uS0m/lTntdcsnRJ+Wq+ps5iPKe6TCbH
	 AhCPhz/CllKnT2sTeWG4e+bNV4Kg7cf0Eo+g65l67Y9d8C3Y0PZCa9nPWmPi5kYsxx60Z
	 5zQJj9sj/E9lCsM3rR/m97PZfImp3FciGqmK+wBLfvDEM6Q/paQc2foTwUWxm/8kSh5PX
	 7BEeBC4au6UTv2nUSFFelgTCxUfyZFbjIzI+ITwfbxQCuXmaRwJbSRkl5o7h07S2XebK3
	 0U1VSjzzxgsgGibfCoL2qYpTIVLUtbW7el4N4d5lfAH8/qzbUOPhafnSJNxLUBvHSRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seznam.cz;
	spf=pass smtp.mailfrom=seznam.cz;
	dkim=pass header.d=seznam.cz header.i=@seznam.cz header.a=rsa-sha256 header.s=szn1 header.b=o33CVHgx;
	arc=none smtp.remote-ip=77.75.78.210
Received: from mxd.seznam.cz (mxd.seznam.cz [77.75.78.210])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D18606A31A;
	Mon, 21 Dec 2026 00:54:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11D18606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seznam.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seznam.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=seznam.cz header.i=@seznam.cz header.a=rsa-sha256 header.s=szn1 header.b=o33CVHgx
Received: from email.seznam.cz
	by smtpc-mxd-5dbf88b787-cbvv8
	(smtpc-mxd-5dbf88b787-cbvv8 [2a02:598:128:8a00::1000:a11])
	id 2fba1d559fcc2f0529ad2d08;
	Mon, 21 Dec 2026 01:54:08 +0100 (CET)
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed; d=seznam.cz; s=szn1;
	t=1797814448; bh=9FS2qtU51brc34CG0HDKDyHtsnss4t6onDTgDsrm+9U=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	b=o33CVHgxdZ7ZOnPiBSlB025P9YmVlw+dqqWfG5TPWCo9vjw2nWx9htHVSydywpipa
	 Fd+WMIGyePlxdD9cUfKMROmUTbU46qIEn+G/ZfSLfkXl9PBVdiZK8oAR7Bv0IJiLbQ
	 +7Y985ya1sed5C0ZGMhU3F4WkmB5yBpcv/1fOs+MuSy2cfNVFFyhY+0k4iAXJCIxrm
	 2dUymtggEP+1sifMj1CkBeRCOM+8m4s5xqu8H9TokxuPsNDrvRtd5VpRpZ3Ll6/Jvk
	 JrK9XV9BtFHNR9dnTMp4iN/oO071/L/5pmRSY45+KPbjQ94NbJPt6xzQ7phZLTWGvh
	 6VRJuedaVZ+8g==
Received: from NETHERITE-LOPATA ([5.104.23.254])
	by smtpd-relay-5dfd47847-fpcv8 (szn-email-smtpd/2.1.9) with ESMTPSA
	id 025d81ff-ff54-4d67-85bd-891a75e0bbb7;
	Mon, 21 Dec 2026 01:53:34 +0100
From: =?UTF-8?q?Tom=C3=A1=C5=A1=20Proch=C3=A1zka?= <tomas.prochazka1884@seznam.cz>
To: Michal Pecio <michal.pecio@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Nikhil Solanke <nikhilsolanke5@gmail.com>,
	Ishaan Dandekar <ishaan.dandekar@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-usb@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH 0/2] USB: read strings before config descriptors for ShanWan pads
Date: Mon, 21 Dec 2026 01:53:18 +0100
Message-ID: <20261221005318.58993-1-tomas.prochazka1884@seznam.cz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220204331.6228ee1e.michal.pecio@gmail.com>
References: <20261220204331.6228ee1e.michal.pecio@gmail.com>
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
Content-Transfer-Encoding: 8bit

On Sun, Dec 20, 2026 at 08:43 PM +0100, Michal Pecio wrote:
> Honestly, I wonder if it wouldn't be more productive to do the thing
> that Windows does, i.e. re-read descriptors before SET_CONFIGURATION.
> Seems to have more chance of being useful for other devices, similarly
> to how we made the quirky GET_CONFIGURATION length 255 and not 9.

Yeah actually, I think that's better than my reordering.

I have a v2 that I'll send out in a couple of days that adds
USB_QUIRK_REREAD_DESCRIPTORS instead: after the strings,
usb_enumerate_device() reads the device descriptor, then the first 9
bytes of the configuration descriptor and then the full one, in the
same order as Windows, and discards the results. descriptors_changed()
does the same after the serial number check, so that should make
Sashiko happy too.

Results with the pad, with single quirks toggled off through
usbcore.quirks:

  quirks                        pad ends up in
  both                          Xbox 360 mode (045e:028e)  19/20
  2563:0575 without re-reading  Android mode (2563:0526)   10/10
  045e:028e without re-reading  Android mode (2563:0526)   10/10

In the one outlier, the pad sent a corrupted HID report descriptor,
the unrelated controller bug mentioned in v1.

> A single mega-quirk to enable all the "pretend to be Windows" hacks
> at once could be considered, but then it must not include hacks which
> diverge from Windows in any way to avoid regressions.

I think it's way too early to make a quirk like this, since besides
the 255-byte configuration request and re-reading the descriptors,
Windows also reads string 0xEE, sends GET_STATUS and reads only the
product string before SET_CONFIGURATION, and I've only captured it for
one device at full speed.

Tomáš
