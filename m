Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797945588;
	b=EZLu+26yz4IcO5XXug2q6qaYYl2gYp9ktxD28XbHej2aTaKl4wQW1k3qxgKayTk3keKl
	 mlTSN7sCEzBVOmPGsB6NO7VNoJBS771hhY9I1i2AM1GKku/WD2HvbnqihGoZ0g6/83gYX
	 1FdYZ+viRw1dxn9lY/8Cg21grBVu8IsqNdDYRm3lM1DtqXBtoKcIe1WhpsULdkzESkERo
	 JYFN8Fz7nMN/EbGGnFz6BO36zT0h5zTtXRTEJU3Uwn7kBv2xMO3vbjg9gebtOG2AsT5Cj
	 zazSVr1Sna6xbkeROzEiwsr5+Bb+MtTzvO8qYu/mL9DKRmhsOjnqMOHvKd7lF1aT7RQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=A4NVkq3U6fU3u1VFKZQHPIG46VVMnTi1lqqZXxCeWus=;
	b=DbhLkGse/BvVvvlUgNa6MzIs7NwpNkzJtiaqS5eXBfIczLZpERIIMogVN7dAHKS+3ZKT
	 iUHezJYklBIWvevGY9hKdLI7wL5rrEEn5nHYyjm8BeryfYkdwvIV2Fwvswu2i7s9Aguz4
	 bel2nCxgbEGfdkEyDJe7MKihchcTRZ1ExQWLGpYIiPI2wMXSTxpv/s19epPrjvPoCO7l/
	 0MqTyVSULfROTifK1yPSFd1ZEDngd1t6Vm5Of0gcPMwe0s/iyp3fkwJWx354LZzBBUQE2
	 e81JI6p4sPB1uJUWzUulKlJ4QgLRxv3b0zo4uJMbQHaFbFzOAjo8EwvCaCkR7N+a3Ew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T3BLuH7C;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 207B7606A31A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 13:19:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 207B7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T3BLuH7C
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-56036ab118dso9060141cf.0
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 05:19:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797945587; cv=none;
        d=google.com; s=arc-20260327;
        b=PiNmrPyH8itagKTjQ9EndZjxaMDtxBMyEfxqkAblXwrIlTdtW5i1gBVIjBarWfE1+d
         W74/mJXStmF29d3HVkynaOft1sA6kO9eP/9B6pAyZnAsVpHwSPWiGgcwu9ZfsIohgaT4
         469/CzQr5Kci4MdZyiXd5BQ88yTjykf54tk73r2B0l1DsWPEvOBOlfETn0yWL900XaCh
         My2y8LwA6e+GVMfXqzwsV0lL0EHCW6J+KVsjYHIfQS2gkXSlWGXtjEAFt3ooWULkvdd/
         cO3WG9kbbDzT1jZ2g6/OO7LKoDGdVdVYw1At7chHJYQlipMafJmyAlK8v8kl6HP2FWzW
         m9lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=A4NVkq3U6fU3u1VFKZQHPIG46VVMnTi1lqqZXxCeWus=;
        fh=ed5sF8FGmad33QSEj/a1mrivdcXAyOx/TVi8wh6u1J8=;
        b=nDwWNszyqJsN87bH/EGskmFZoR5wBBhQLSGaAxzGIiwUSvQvJDjtMRw/eS2NvjC00O
         GQnTsbqsvbI2RISChiGxUJFr/6EhPalbHe768M8LY+ti2YIWRybrrHzSHNe7fF5kHjzw
         2sY8jQ+COAVKyjsEaeXvT2KU6d66obQTqnPccuchdmBj2Ku2j0Ky/Ve9n3AscFawwZUJ
         LRf8JoWwkEuEc1x8ufcn0Wdj2Kj+MzoyIoIZJd4iZqjM/rw96KOs2G2dvIPZCiLdFYY0
         gsCaa6m0WGUXoP/828aAtzbBiyWhnFAZcIb46Eb77n7DwRB9ZVq7XNjE49LBTan5UfJf
         DaFg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797945587; x=1798550387; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A4NVkq3U6fU3u1VFKZQHPIG46VVMnTi1lqqZXxCeWus=;
        b=T3BLuH7ClgzOgidIaut5TfW0Ut5qMD5yIN9XgBd1ZhAusDMtYwcdEbsMMsVFDcY9C+
         mkOpNOegu8fInjHmwjsHS0gg0uZxCSLG5AVYB+rvCMrtf58JKnDTsV1zBgWj5/seddV3
         dsVdP2L7QTSxuXK667EzSioML49QNvEJlZ7L0ypRz9HseWRjGBgTY3uNHGI0cVdF6iFt
         RUIT/rT5CczC82JuRJPuizGqhf+12CrC0q1/UHzSYo3hi5nYP8AzJ/f5UTIT87AF9KqB
         9PnLyj9LQvDQpdvmteZBQtlVI6p1AsDJHsW2FzDaQ6vfAVD+DVlnRfzqBPNrrRbyk0zF
         5W5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797945587; x=1798550387;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=A4NVkq3U6fU3u1VFKZQHPIG46VVMnTi1lqqZXxCeWus=;
        b=g9vrc2bDwyPXsktHm/HKbgC1ClQ75bvj3tKn21Lu9Tsb3MUwz5NL46mGP1cWor9rjb
         a3oxPm3rYCBRDuNDxnfTkTQZotfdSFgNqTrKsjmdBW3bkOQTHrFeh5n5dFGx81MOEzmQ
         36vra1LRQgtUzbM4b2zJHGa/pgwGRxdr+1LUHOgOsXPZEsAJ4yB0TM7tMZJ23p05jiVe
         /yjQsBY9ly74KBiEFuALqUc34v2YofGnY6sLqDTsKRFXZnVSlV9TLr29DffY5nsrhMxG
         asztwoCFU2J5i+ljOrPwa5mr7Px1Rm+Oq3DX3PTrA35oSUKRc9RhnlvJl8H0GZ652vHO
         CVXw==
X-Forwarded-Encrypted: i=1; AL+hErEQoNtkjVwYc/ECahW5kPG07QYNl6wYTv/Br67XaO9Pa55ve7OMRDZrdd3Tq3lolDmRDmVOIZwN49Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjDm1aumX5Y+wU5edE2hY1D+zm3yuM/rTnd7fxvlhGRsRa5+qU
	gfwfi7ve8s+t6NlzFyxmfcJWN1uOr1Vo0rDWX/VFcF6Apu/8joWHizYBKJWO4KjUI2nca8MxkTP
	qU2kc4g9tZZET33I2z7fUcCpxGV8182g=
X-Gm-Gg: AZFdTZeZIUsrIXo1YZ5rBrDQOxPBa81SXMGyFxUGbZ3i/Y9hQyhjX80oCjUYtt4bF9r
	EtKDmJCjIgI/iwgvGkVgAljxmz5umdPjvsafSPb20fnPMmq9S08mWfbX/BylMhrpnO7RJnxjMda
	VlPOvRfBx51fKEhSvtT1RNKs+Z9JzDuLWKDPZHk2giy4qH79LuRALH7fg3LSclv1hK5IwuRct8d
	ToZlwBIT3hSmlX+IJTcSVB6Be7j85TsVAI8Rkg5icyKKYoS8lTj+Rd2ZTAun9KBQ6i6yh+EivZu
	1EedwsnRTcXuHw6SCJPpznykrYk3/5ot8NOFMS+4tk2N0c+pxZkfeDyKuH33UhSAOVT0qjYFkOF
	e7qEOyRLam1bRifH1eiB2ESH5orXELnFw8j1km/8OridPF9SdoK9jdxuDzKmWouMHkLSFuJ81ay
	86xrJ+/v97KiKLVw==
X-Received: by 2002:a05:622a:546:b0:55e:e89:9f32 with SMTP id
 d75a77b69052e-5608cb09c24mr49165201cf.37.1797945586873; Tue, 22 Dec 2026
 05:19:46 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221104316.7654-1-j5musyaf@gmail.com> <e542c5bb-e5fb-4246-9075-62b26cfc15d5@rowland.harvard.edu>
 <CAExbPXh30Vo7BG+DhE4pmufj5QAOA6-eNkuzbXSMVx5B-UUbxA@mail.gmail.com> <295df510-29c2-4021-a302-3985d14fcf63@rowland.harvard.edu>
In-Reply-To: <295df510-29c2-4021-a302-3985d14fcf63@rowland.harvard.edu>
From: Hafidh Musyafa <j5musyaf@gmail.com>
Date: Tue, 22 Dec 2026 20:19:34 +0700
X-Gm-Features: Aa3M54ozn1OKQEVjYC0K1mt-sBxJR_alP2uY_faoluXSqebzktYpJVMrD_ospp8
Message-ID: <CAExbPXgwYe60GOZkK4-X7yhOLa_P4yG3-04VzV2aRJS3aF=x6g@mail.gmail.com>
Subject: Re: [usb-storage] [PATCH v2] usb: storage: Ignore UAS for Initio
 INIC-3639 (13fd:3961)
To: Alan Stern <stern@rowland.harvard.edu>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org, 
	usb-storage@lists.one-eyed-alien.net
Content-Type: multipart/mixed; boundary="000000000000086cdc066338d4ff"

--000000000000086cdc066338d4ff
Content-Type: text/plain; charset="UTF-8"

> Sure, you can go ahead and do that.  I'm not very hopeful that it will
> show anything useful -- but you never know.

Thanks. I did some more testing, and the picture is a bit different
from what I first reported.

The stall only happens when the enclosure is already plugged in when
the computer powers on. If I plug it in after the system is up, UAS
works fine: the partition table is read right away, and a 4 GB
sequential read runs at about 400 MB/s with no errors. I see the same
behavior on two laptops, one with an AMD xHCI controller and one with
an Intel xHCI controller, and also when booting a Fedora live USB, so
it is not tied to the drive being the boot disk. With a PNY SSD in
the same enclosure, booting with it attached worked without any
stalls.

In the power-on case the first commands work, then a READ(10) of LBA 0
gets no data and no status until the 30 s abort. After the first
reset, a READ(10) of 8 blocks at LBA 0 returns only 512 bytes with
GOOD status, and the follow-up READ(10) for the remaining 7 blocks
stalls again. After the second reset everything works normally.

Attached is a gzipped usbmon text trace of bus 2 from the Intel machine
(kernel 7.2.11). To capture the start, I booted with
usbcore.authorized_default=0 and authorized the device after usbmon
was running, so UAS binds at 8.35 s. Points of interest:

   8.369 s  READ(10) LBA 0, 1 block: OK
   8.371 s  REPORT SUPPORTED OPERATION CODES (a3 0c 01 12), sent 4
            times: CHECK CONDITION, sense 05/20/00
   8.412 s  READ(10) LBA 0, 1 block: command accepted, no data or
            status
  38.51 s   abort, device reset
  38.672 s  READ(10) LBA 0, 8 blocks: 512 bytes, status GOOD
  38.673 s  READ(10) LBA 1, 7 blocks: stalls until the next reset at
            68.8 s

The same four REPORT SUPPORTED OPERATION CODES commands are also sent
and rejected in the hot-plug case, where everything works, so they do
not seem to be the trigger.

Thanks,
Hafidh

--000000000000086cdc066338d4ff
Content-Type: application/gzip; name="usbmon-initio-poweron.txt.gz"
Content-Disposition: attachment; filename="usbmon-initio-poweron.txt.gz"
Content-Transfer-Encoding: base64
Content-ID: <f_mxyo0gr20>
X-Attachment-Id: f_mxyo0gr20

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
--000000000000086cdc066338d4ff--
