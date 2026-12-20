Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797766471;
	b=FY2QzRWrhKTR6H3EZ3Opb0BC58VcSqzXSD2CjT7GsxhWiwGcxJTL2zL3STBIKo2hzjuG
	 F3S2YjMI9tef7WTLWJKSxrTtp2+fGY0m5d7epbV+25Fg21gBjm32aYZ0Dotz3nZtW+CiC
	 gyiA345QxgjrMprnQoKSKOPDWIJE3FqPbBMBMGhoL1uDrAY3lEraoY7P30P8gKhOeBPJh
	 5m0Repm3v2OFUjoXAuDFgR9qkqvYB8lP9NRkPLheXwVm7zM2/NrqfQ0pSq9EAmq2FGD6N
	 6iKtP5cEQJOPQLMd0y40t9N1z7HiACtX3g/exBCbBAgWZ07p/iF4aNFDNjrErfJ+7Dg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797766471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=397Y1A5vsWoLlvNHrcXRX66cMUiafHO69zJDoW2ymjE=;
	b=mqxknQjqVIDts+nOSAlSqY0uYMiVtCsgjFlm+YKnsDzy+mremjMkk7Er4FH/olJxaEwd
	 53KSUWq3vpB4DR7a2kbL8KfPk1cODMkPIBMunB413a76IzNIA5hiDlqi3rNdKwDPn9xZI
	 vLZ4tKBs+tqLIGd1kR9DtyvzIr8TakpIEqlQoyKMCVmaVBuacTqE6shHS205JZZ4v/NoO
	 hx1AwYJcgfpDy9Nk8nYNBKjRE3cSw88ZuoUVykaXbWszJzDmZ/OiFs6Y/TyBp/lEj7Cn2
	 Jea8S1wF7ytL1969VanzpHhYeuL49vplPU2lQBBCUMETQ3vCWR5YEhZi76tDOGCgKaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hsC3wh9Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7307A606A325
	for <linux-usb@vger.kernel.org>; Sun, 20 Dec 2026 11:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7307A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hsC3wh9Q
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-4e4a4d77e5bso1308248b6e.0
        for <linux-usb@vger.kernel.org>; Sun, 20 Dec 2026 03:34:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797766470; cv=none;
        d=google.com; s=arc-20260327;
        b=P0qsniIj67h58rcKqvIKqlBKAu0u3Iu9ebZnewFOGh6FIo3L5u+/wLeK1/19ZCuiMZ
         BWrbCtWFEyuSYU2YfdLK4lcRy2XYYP4HETHqJUe86h5QpspRIu/nRNRgJgtbvLoWwcsm
         A8vHlXan+Ake4N0RC6lJUXJFtftOCjPqL8kvaINj0ZID1gWyIF9N6TZjrAJyLN9r0z64
         Ncz1enuLBn9FuXNwap67Yy40P04HA/AbW7EhIkpStDX/xlzDWjvO8i4kbHwinGTW8TH2
         BI3A018d49uY8XlAUaObCn1xzYKewZyUykmHYptKDtyt7nanC4JVxdLND4tEGMZ1A5wy
         xBIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=397Y1A5vsWoLlvNHrcXRX66cMUiafHO69zJDoW2ymjE=;
        fh=W2//CxJfOHKFxjudoW8N3tgTqY6cgLXjnXIjyTwKgeY=;
        b=MQKbtXcrpB9oHrisU0sdSJ9TTA4/DwXdGGN6kfSZrIWt/3mh/gO6/nqlpEgpcW6ezh
         0UgTSTZSOtd2eBmVwLQty8bZkNGV9Do+Adh5XTv9bUZPip0LKpXuHQVQ4YysUSYVDJwB
         83KRSqIZgm6/tIsbSsM9QarWCu6Fz1SfqfRQYQW6nLSK1boNyCNhEn6OOVCtbhVH5e03
         C1J219w1x94EMwftD91n0wB5WJ9IZ1B00hjwsGobYdj/aqq+ceXLBP5fgvYa/RbuqeVO
         1zah3x7kGhYzLuoyjmlpvSTLF+k0iXzC79UCWbDTW2mKl4MkXTpbdSpI/My50V/NP9Y3
         Bcjw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797766470; x=1798371270; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=397Y1A5vsWoLlvNHrcXRX66cMUiafHO69zJDoW2ymjE=;
        b=hsC3wh9QxX6N75TnybHygpV0iSmm5cvqNsE+Esg2Oksf65Ocd2isvDJDN5vA7nD4DW
         NYoaKTxLOcsWlEGEGx2DYiLshuqxboA+Qn/yuh6avfYHmbtRiG9BuJHF3C50RLMdmvRZ
         nM1N/r3B+ecRxbYZiTAlxrbx+7BhlpwkEXAeyn0BO0eaf2o5kxjC+qm3DPvq7dNFR01f
         7dDOWoR5H3rS1jicJpKmjJnq66LjEvYv100c0vmU4hzF2IIGp2Inrm3YUcl2SRqJjULc
         fjbJGnPe/ZEHopwEbad6PLEeKmQFwgGx4OqV4qhEW8QwZOKNfYFCQJKqFFxiV87Ftjc2
         PO1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797766470; x=1798371270;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=397Y1A5vsWoLlvNHrcXRX66cMUiafHO69zJDoW2ymjE=;
        b=ef67/OcA5MU/CMN2wQAshXt5sQ7pfsjOGC3Tz4tHc+Nw8PALd9BhMjtlWGAKhXpHDL
         Dc4T43dCr35E8h8HZVhcVXNFrZ6Kqmyj7Xx79rY53ap+YYl5kq7C4dqqqOUG/1X/ADpk
         xqzB/CdbOL9xSdX4RHGfm01kYqTYK/R/3df6AZbrk/op20+QWkfN77FOVeGul7y6QGs+
         2t85+GHTv0QVnmkK6HYjTv43o7aY8OUdkWCPC/K/cew5RXvO9jMgA7VUg3oa29qC9X5s
         vUrGJFONtXM1+0w2+InTPU+KsCDo+pFeUIfLTEPpQLVwBWdcBPdnF2fh5cqnPz8XmGCI
         h6mg==
X-Forwarded-Encrypted: i=1; AL+hErF1c1OWx/OqoD/Wx7wb/83z3wJ6Sn7hWKHblqFefLgQdtdcrkWc5RNPUJ4NU10kQ1Fhq2xmcr4LE3Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMerW9LZyzd86XIFL9Sle3evQvAUMOSpL1wYtYNSZgLa9V/UQ+
	y7WX2qJeIjvfUIruDG/yEwAZiPVLOjGpl1nxiFiFSv8TlNuBCpQCRzdeXiKF0QpZ+IA0hLQUXNr
	63fr9Tm5M55f+mpRssSFz/ZLt75M58hw=
X-Gm-Gg: AZFdTZcAukyUUcodCLAaghAnYj7lcT5I6K9nFh0ZggVs0Fc8jJitNweL+3I40dcEM3C
	KN4snuS+xEiHm+QTC1LuRSAyh8rtzd4MYMbR7hqH8Xh28jQE6GtyZ3GZe6DpNKTmhVNd0K+618I
	jfwk1k52TctU9VEAsiU0V0rvu8n8ArZrdGXiUgXGWKl3Zj8G5M7ZvhmBe8d8ioCBY/F1Q4Ffis5
	uMrDZm3sCHX/hojwqflNwCz99xCHroYEe/V/UHoGugkSxegAY7azsXh9Rj+WCU70+0K7NfEz31Q
	cPIRV5sfn/Lwk1dex9C9M5pmMVe7+jLnDZX6X4E4GIWD2gBDD5RPfqbbe1c9aCxZHsVob6aj73b
	clkKZU/a6tME88ZxExQFX1QLPK9d1Qg0Pz8Nc0hY4MTyYyMGRNJtM1KF5X4tYiE9Vikia1XkJD1
	At10bn/WRSTr8=
X-Received: by 2002:a05:6808:4f06:b0:579:f56d:2c9b with SMTP id
 5614622812f47-584cc74b040mr2925064b6e.15.1797766470427; Sun, 20 Dec 2026
 03:34:30 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAJ9Dr-TxWKWQ3TtPmXQf+YodQAHh8cStUj2+BM7F9QQUNTUnvw@mail.gmail.com>
 <5b98008e50f0da4117bd7925aad37093901431a4.camel@decadent.org.uk>
In-Reply-To: <5b98008e50f0da4117bd7925aad37093901431a4.camel@decadent.org.uk>
From: Giovanni Aduso <giovanni.aduso@gmail.com>
Date: Sun, 20 Dec 2026 12:34:19 +0100
X-Gm-Features: Aa3M54rnttKyfeBeJod3n11GqApmsjZ7Bd4hSYVNLk6348lojtg4qvLq-weFpNg
Message-ID: <CAJ9Dr-Tv56EnLm3TAa0USm9iR9NT_7Ew0=ZKXA4-_4uVGDCrYQ@mail.gmail.com>
Subject: Re: [REGRESSION] Bay Trail N2840: reboot hangs since xhci-pci became
 built-in (25f51b76f90f)
To: Ben Hutchings <ben@decadent.org.uk>
Cc: Mathias Nyman <mathias.nyman@intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org, 
	regressions@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

(Resending in plain text: the lists rejected my previous copy because
it had an HTML part. Sorry for the duplicate.)

Hi Ben,

thanks for the quick answer. I agree that the underlying bug is not in
the Kconfig logic itself; I only reported it as a regression because a
kernel configured with "make olddefconfig" from a working 6.11 config
hangs, as described in
Documentation/admin-guide/reporting-regressions.rst. I'll leave the
classification to the regression tracking.

First, a correction to my report: the USB Wi-Fi card and the Genesys
hub are on the USB 2 root hub of the xHCI controller (bus 2, 00:14.0),
not on EHCI. The EHCI controller (bus 1, 00:1d.0) only has the
internal Intel rate matching hub (8087:07e6). Sorry for the confusion.

I ran a few more tests today with the Ubuntu 7.0.0-48 kernel (xhci-pci
built-in):

1. Unbinding xhci_hcd from 0000:00:14.0 just before rebooting does not
help: the reboot still hangs.
2. Unbinding ehci-pci from 0000:00:1d.0 at runtime (echo 0000:00:1d.0
> /sys/bus/pci/drivers/ehci-pci/unbind) freezes the whole machine
immediately: no network, nothing written to the journal, only a power
cycle recovers it.
3. The same EHCI unbind on Ubuntu 6.8.0-147 (xhci-pci as a module)
works fine, and binding it again works too.

So the hang seems to happen when the EHCI controller is halted or
removed, and only in the configuration where xhci-pci is built-in,
i.e. probed earlier during boot. Maybe the order of the EHCI/xHCI port
routing setup on Bay Trail matters, but that is only a guess.

Mathias, is there anything you would like me to try next, such as a
debug patch or specific boot parameters?

Thanks,
Giovanni Aduso
