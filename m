Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522545;
	b=daS99xTVz1d0UFn8r54Ye661OwqnDQfmuKmJoq8UhUlbqkussWErN6EsLOvRbtAEEWBM
	 uCvKG2LeVx0J1ZpnVhe3ec44LAnWJLLv0CEUyYfeIhdoafdJnPWoStyEzGqFLjAk1able
	 qG/uQOtoFOsBAzDf61FnBAZZ6WL7R4E1uY5ovtYWOD4hx25m2P2y5PjK1Majo2M2LBCBD
	 YvNSJU9LJcypZ881lebhapUAqgn7bQVRAccTqd2ImMBsJenr0f3F+6ZxUjKtzx16nfVRq
	 w/RfCkqYHDHlixRO6BzArwNywGDT/ZuPssUXgTKWqETAPw/sSoRtefVViAS1BGksY/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jqhuBOHlK/a5xVkqHdUX8MhIlHDAdkfsE7dzHzK00ZA=;
	b=P7S70jU7er9v4EsYy3Z/G/LXUj1eLUIrR7a5Vo6iKOl/YrFSfi0oIzfo+lncajutrfOi
	 YVqqrYk8FcOxQGg+8h5y+CkL8nfvTJLgxPetv1xKAYKjwxQsa5GNV+3l6k5xbWlByrTcj
	 OrhZuRdAYloD1YBQXa/+bUgHMi4GN3eVtc4UxU8D0SAaqz7YNbyFf0Un1Y5CyDGIUMPZb
	 0BcLo56A7n/mqEwa6Uc2oEhBI/hfMgtbPe67DSOmafei1WhkurhYK9uBTk7pJTOMfQ+F0
	 OzUDRw9Y8lm9M3SIiwQVHbU4LlUyMBo/Y1k1mN2aFgg7qUf4ywbjEXaOsztCKy1G4ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJ2D54ZU;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 569F3606A329
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 15:49:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 569F3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJ2D54ZU
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so4772165e9.1
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 07:49:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797522544; x=1798127344; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jqhuBOHlK/a5xVkqHdUX8MhIlHDAdkfsE7dzHzK00ZA=;
        b=AJ2D54ZUo6WUFnWL6Y5TdLBKxNj0Q3MDSiRS1K5e1LT3ZOA6qCmBtjBOpuZvnk6MDV
         hsxrZx1UN+/CjNu/nJRKZ0f3V1Eglao21Pbi1ptEBSK1K7CWMcD5KQpUV/FQfyD6DG/z
         hmjx7nNVkBwnP3T+xBWFEyqHHgMP2wOQnJohntqqYooFVpy6faCn3zxr99jdTXcxufVe
         +M5ARD9JswIuIzRNce4LuOnvUl25cQV5Gf848rsJNH6Y1o/kH9Vlrql91eSxCaakwy97
         TCrZPksoWwjrRk3Lubyft7gZLv83CrSeqSS1VoKiIJk879bApxIWUb1Dt/TbzGC5fYnh
         B2xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522544; x=1798127344;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jqhuBOHlK/a5xVkqHdUX8MhIlHDAdkfsE7dzHzK00ZA=;
        b=SYO+sTO7JlrEhrKwbG60LNDaKBqNW6rMM/sGU/VN/IrwG2jMMznqhBde6X/KlT3emA
         gziWf2hwW8qN2l3vFzyxutYtSH5vzRLedKQ4OQ0tlK+qmrc0DUqJPDjHSnEHElVC4qk4
         8fBj5oHCWvG3flEnOAMGODaJVuc7QuCVD7t8eXXFc56aPimJLQTtX0YZSaxSBK4NAGtp
         GqIXye9VFcB6fXuyVUMh6qcFT/lxcgyVedwWf/dFMl+Ffosj4j9tknknAVFT9N5l0nzx
         bEQHZCm2TVGsjN/52fkgdh4phz8d+RgzzF73wUjPBSQj4k76suZ/Y9DuKkfv+XVZmS2U
         cqoA==
X-Forwarded-Encrypted: i=1; AL+hErF4boHbp0dlF00s2C0VWSF1e/Mg35pwfDCuCM8IAmaYnJLawCIRRQr+8uIvJEAoWNwyasH3gHP7JA8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZP6ulF8kIx/kypZyqUIjx2AeYAVaKyzpN+ewiI1NuEpKQI3Bq
	/Dpk82mTo78WbgezUmVYEqXEqY3tQ2ha0v3VlBhjmTd0qqSpBXuaeCLj
X-Gm-Gg: AZFdTZcHPgCXKEYQueN9unkoUkMecpP8tl8U+GMZkZ11tzGJjbotq2oBAZ+qfqU1wX6
	X8O9iAxd+uUJBLXsMYhsmtXtSFzebRoV8SmrKmlw6u6PgYPyFL0w6SAFmgRiV0RgashzpOkuEvZ
	jOUF83LpnD2r7U/ALIUjp3GBD8ltffeSq0KJhkRZQ8+MTN5woW5mQ6eSdEoYkr+ay7TCCuFLc1s
	PwQGejKOKTW0QS6llLkoGgE7AgZ6+IDGLtyQySf9vyLcgQhTnaSNi3aZSY5X+uvSo5ICKHbo6jp
	zf3p2qCR0gOBuclK87p7E0BF9VHfo9qEg1NaGX2tc5DYOx3OrvZK2tRIm2YHLnSaCwtX21/a7aC
	Xb+3t32IDGK/er6pveeaVBFxOvjjia7522kn77+JtHZwsZA99tlO3muXWis8Er6NKgU92V2UlGp
	16cNWDC7yi1/gjdXWNcs9YP5yIPBOlAb5zJeNkke6B83uwa0wMFnjKyDFleMRiIC2pigXVFkvsm
	9csCH7YV7tO3VfZWMzs39l9wWD1SFOFrZXe7i1SwtFlAFHt6eSm44vsZmvVP0azeUGj6pk5wJac
	hJfJMfQnWV3BictLU6P/XyoaDgEaMUBePBpMEV2hlg04nMzJcGg3+/o/sJOTavjFDNrsffSpBkH
	nGFZObfAy
X-Received: by 2002:a05:600c:4f4d:b0:4bd:9129:6750 with SMTP id 5b1f17b1804b1-4bd9e0dbf05mr42355955e9.23.1797522543552;
        Thu, 17 Dec 2026 07:49:03 -0800 (PST)
Received: from foxbook (bgt136.neoplus.adsl.tpnet.pl. [83.28.83.136])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm252936985e9.8.2026.12.17.07.49.02
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Thu, 17 Dec 2026 07:49:02 -0800 (PST)
Date: Thu, 17 Dec 2026 16:49:10 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Andriy Nesterenko <nesterenko.andre@gmail.com>
Cc: mathias.nyman@linux.intel.com, linux-usb@vger.kernel.org,
 stable@vger.kernel.org, regressions@lists.linux.dev, superm1@kernel.org,
 leungantoine@gmail.com
Subject: Re: [REGRESSION] Sony VAIO SVP13215PXB hangs at xHCI handoff on
 6.18.67
Message-ID: <20261217164910.7e56bb68.michal.pecio@gmail.com>
In-Reply-To: <CAKt-kUCh+y9BeCnUE0S7j8kk9BFifVHUd-7kBRrbyGvhhxu57Q@mail.gmail.com>
References: <CAKt-kUCh+y9BeCnUE0S7j8kk9BFifVHUd-7kBRrbyGvhhxu57Q@mail.gmail.com>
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

Hi,

On Thu, 17 Dec 2026 10:16:10 -0500, Andriy Nesterenko wrote:
> On 6.12.121 a USB Bluetooth dongle (2357:0604) in an external port is
> never enumerated. The internal Bluetooth (0a5c:21e6, 1-1.4 behind the
> EHCI rate-matching hub) still enumerates. The kernel log shows no USB
> error, no handoff warning and no "HC died" message. The controllers
> probe identically on both kernels, e.g.:
> 
> xhci_hcd 0000:00:14.0: hcc params 0x20007181 hci version 0x100 quirks
> 0x000000000000b930
> 
> The only difference in the USB part of the boot log is that the dongle
> line is missing on 6.12.121. On 6.12.118 it shows up on the EHCI side:
> 
> usb 1-1.2: new full-speed USB device number 3 using ehci-pci
> usb 1-1.2: New USB device found, idVendor=2357, idProduct=0604, bcdDevice=
> 2.00

A bit odd that touching xHCI would affect EHCI, but a buggy BIOS might
cause any sort of trouble, I guess.

> Between 6.12.118 and 6.12.121, the only changes to
> drivers/usb/host/pci-quirks.c that I could find are:
> 
> 6.12.119 e93731c29f74 ("USB: pci-quirks: Release EHCI device reference")
> 6.12.120 555040535119 ("usb: pci-quirks: always assert xHCI OS ownership")
> 
> Given the reports in this thread, 555040535119 looks like the more
> likely cause, but I have not bisected or tested a revert yet.
> 
> Mathias, I saw your proposed patch ("usb: pci-quirks: avoid writing a
> stale xHCI BIOS Owned bit in handoff"). This box is a home server, so I
> cannot easily build and boot test kernels on it right now, but I can
> boot a Debian kernel that carries a fix or a revert and report back.

If your distribution offers such packages, you could also test .119 and
.120 releases to narrow down the range of suspects.

Regards,
Michal
