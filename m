Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635793;
	b=T3/KQ+QQ9ShPuEbG5iC+b5rg1mMp2DrBhKxc0gxATD+suYzwYIzoLp1imLloyBirz2Ph
	 pkvoHcllrO5QbhNECNdPe3gV5L+DUfPiRx+V+M/5dm7E67X2P+V3O6yG4o+us5RtHqoDr
	 yn8JmWmXkcv3HMeZXFI8gr0IvQ/w7+tmZfCcI6AyII4nuKtHdTtBOHc05TquZpe3EAs+J
	 VPBOkUf61IpJgRgZRpDO6FTlShxgvokSIm+a0sjRu1s7XsMoFHzY0J/boUFpU53ExPj+u
	 F+zm3CNdFYBPz/eooDsrhIQl/dsedpDc1Afelkh8mgELzREh5NCd47rPdTLRVOD1hSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=z7IAVNZDAyMrR+02VA2r1W6F2438P+Gl4FO+VvWiR3w=;
	b=nxK7u6oNmVzsbzYv1n2b0hnwWL/C9B3YB6PUgLoksdjb91dS2wTWEIj7OavISd+dBCLC
	 rpJaO0nC68PEy1ewQ3x0ymxgQLtpAl++MLijNVkhILJzdk6sSXrab9PeGsKsOUg3XCQIS
	 cVkcp2n5+2Mb5warTD8nMooiRK0Yguonaxwq1jfdFLXDXJz11Fzpt4Inry+Y+CrfhLztG
	 NKbQftEreYOjjF6y9faJf/MdQSI46nfB0zjALoVqP1yua+/dMP3nZhyids9RkzYpFWQ7O
	 nhhZn/FCVgQuOIXvZUwgIBoHRJe93TcbaxMLX7mIYimteUjJ5fEmqxNltq265qCooEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EM0Htnff;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A51B606A697
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 09:29:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A51B606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EM0Htnff
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso35769825e9.1
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 01:29:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796635792; x=1797240592; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z7IAVNZDAyMrR+02VA2r1W6F2438P+Gl4FO+VvWiR3w=;
        b=EM0HtnffUsOHaRRjSGDwKD/1BQa4NEQrRHqtNYnO2RlaM8BhsDfacVvNznom2+b9uR
         TCs7Np0a5WL5OlcpQr/uHOtW6X+u0zOlVsT/5KTv5WrkbLB/ny1mRH5gSvB9ACHeb+73
         rSdCSWL5biyYABICnLRZUdv0KY3IFCpJz34K6MLLootqN1k2mq87cZqn0kGwcKE/8bnA
         VjVb4OMRewXvhE7BJiDUw/6WhEWpfCB8rj1smOHjmTvDna6oSBzxDS3qVs1Ma956T04q
         GnxXzZpdVCGkFtMeZUdYwf/7p1ZhRqEGn5H74mKAymefUw/poMPgbNDKIsnNBto3UZeX
         CgQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635792; x=1797240592;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z7IAVNZDAyMrR+02VA2r1W6F2438P+Gl4FO+VvWiR3w=;
        b=KITwSMk2L2lnhh55kvEOApGh32Qh8BNsnK3rQE/Ar9Vk/TD6jrh1Md6vsOu4dIZy3b
         TRN4KwwongyIRHpZN4OMCWoe9WmpnCbHGmMi3bmUfnCdwubRCElpZdlcUgPPQEmGqTtJ
         iUKcqM9TPEfubvvuVFW9Mj091Lcj3KXtJWbfsXW3pabHmDdbiY2bsNkN5p46+D1tj6Ax
         oQsStng9QgKpRbSHy74VuIFWEJPaU44KR1UfrcgHzIYWUedrNWzuLeinSjFGf8W2N6fU
         t5Mj4R1FyCBIkx8wyqdTbjaTz7qRzGrhAU5zIp7IKiCKCDKX8cFrRd09iEnNzQ1WMygX
         is8g==
X-Gm-Message-State: APuU4Z/X2FZOYn6Eh73iiMuIkxsQjcydd+o2c6Q0WiZYXaJWHLNslaTH
	/T5scHNNgpyz65Y19enkAkVREYu8UNu9HTg2WePc9Mn6+CnoHpY0/IPR
X-Gm-Gg: AZFdTZdlRSbsO18vIv+8QW12SKSjXdNQBVuWLQzBaajSsCM6yhGig0NknoWBj70c0yR
	yqzBtv9SceUz0FDoVOkZJlojk5wi/Ag0Me5KF1sQNwichPuMG55shVD9Qp3qkEEC9MIUOUs2QQC
	hmivOvKsjzVa/qIqoyVGWghb+MdBM4LKJC0P5lyv+YnYlPJolJY8+jmOe2eaOAMonKKi/HWNFK4
	OkHjQHnboLpQRWcErxcB46TwCX3NL1a5EqprXNGrv90NpAMtT5VqS1SxaPkijH4GnKZy/0QnMN4
	9DYaD2bsAwhEXxsDscgnelSzp1uR9BfKdq3kgJR3mrHULZLl8xLAbr0SNICbdknG7C8Vyjmkvc/
	gqCo68cm/Ontl0Tkc4q7IcjUcIdyTlV3uNEol3q85A+rX8uwOPUfmbRb1p3RMDSv6gr+U56+FFF
	ewt91JEwUIqQqCYsH2vJgpWUxHctnVdGF9r+l2DxaBxpDt+AKX1P9VzHq1LkM/K9OkWCr6043F1
	/HCJkm2QGjMGLAgEcPUI0jq9F7pG8Jrwha/obioJwH+4pyQFcc/zQPBw85lMJhPXG2VcloRxFV2
	cmIOk3bJAenClU+2ftqP8Jr4BfdkVjNsk1+coQ==
X-Received: by 2002:a05:600c:1da5:b0:4bb:e1df:7a91 with SMTP id 5b1f17b1804b1-4bbeb6cacafmr211103085e9.3.1796635791726;
        Mon, 07 Dec 2026 01:29:51 -0800 (PST)
Received: from foxbook (bfj60.neoplus.adsl.tpnet.pl. [83.28.47.60])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3c0sm23288803f8f.11.2026.12.07.01.29.51
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Mon, 07 Dec 2026 01:29:51 -0800 (PST)
Date: Mon, 7 Dec 2026 10:29:52 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: MG <noems@arcor.de>
Cc: linux-usb@vger.kernel.org
Subject: Re: [REGRESSION] USB: Avision FB2280E (0638:2a1f) hangs during
 power-on initialization on kernel 7.0
Message-ID: <20261207102952.2124afd7.michal.pecio@gmail.com>
In-Reply-To: <d9e4e013-fa0d-40cc-ada4-f0ae293a51e7@arcor.de>
References: <d9e4e013-fa0d-40cc-ada4-f0ae293a51e7@arcor.de>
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

On Sun, 6 Dec 2026 18:05:26 +0100, MG wrote:
> I would like to report a USB regression introduced between kernel 6.8=20
> and kernel 7.0.
>=20
> Device: Avision FB2280E flatbed scanner (idVendor=3D0638, idProduct=3D2a1=
f)
> Distribution: KDE neon (Ubuntu 24.04 base)
> Working kernel: 6.8.0-155-generic
> Broken kernels: 7.0.0-43-generic, 7.0.0-44-generic
>=20
> Problem description:
> When powering on the Avision FB2280E scanner while the USB cable is=20
> already plugged in, the scanner firmware hangs during its internal=20
> power-on initialization (rotating bar on the segment display) and never=20
> becomes ready. After ~64 seconds it disconnects and reconnects repeatedly.
>=20
> dmesg shows:
>  =C2=A0 usb 3-4.2: device descriptor read/64, error -71

Hi,

6.8 and 7.0 are two years apart, so the cause may not be easy to nail
down, as it might be some random and "innocent" change causing this
particular device to misbehave for bizarre reasons.

Neither 6.8 nor 7.0 branch is really supported upstream anymore.

If that 6.8.0-155-generic is maintained reasonably up to date by your
distribution, then the culprit change *probably* is not among those
tagged for stable backporting, so it's only found in 7.x branches and
maybe in some 6.N, for a certain N > 8.

Suggestion: obtain and build mainline (Linus tree) source, see if the
problem exists in v7.0 (it probably does) and git-bisect.

Regards,
Michal
