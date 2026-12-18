Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588336;
	b=iJpxGPEiHKO3JL+QoN4MhUKapI3pLpSlcxzXJy5lohnENpelpCM7lsr2JyX8Zm0xSw8Y
	 qZnXoZyWhmSQNePREe/hPMYsz3duAUTMPMjxTJ85mBTGxqrwxivEIIUMrVwNTLyuHM0UN
	 VeWSf2ph0JlIOT/z4z9kAosUu4vgiLDsMa6jj5QBL5rVEiydwIqFexpTugojIvSh6uKI2
	 2dC5ZjpB6UBoniEP/9c40eyKxwd3HGhZfMAfokQWlfO1/CzIwS7CIB744wo6hrKcl9Oma
	 uS45zdC+AVPB9QvzeW6z77wWrFxePSIQ0Fg7LoSyALrUiMaldcMDeQg3+Jq6JXWarsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tyuhpX3Ax6fcyS60oU3jLnvqj8uHrrc0Lnh4x+whzCI=;
	b=VlPFwkmg0W+r/FY4GvzNDTLK3kfsogFo8lFw/f63Kn/VYIiNiktotI7zFoz7NPvB6cb0
	 7LU2YkrDqDl0qAxjLEi/XuOyK8nzVzorWQVOHNC6Y3VxFEsFJjtbVsUJ14+ZPC2UDpHfb
	 Ts3edUD8dIGM7tnFSduQnNNdhKjzpAmvxnJmpmli2MGcuLeU6ThGwxRom+1kA/JEt4p9H
	 jRE2MhM68cz1Gf3xELwlDAihhuGnHIxZVc8drmz97N7MyrDmMZslyvNllQcgKVOR8yaPs
	 Uft9we7YL7xctf442PGhlzCXfpcy2EfOnkhhRHB/f+27Y1VQViInQd0hgRxCARhqSIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mHiOQfHi;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 042C2606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 10:05:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 042C2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mHiOQfHi
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ed8035aad4so247201f8f.2
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 02:05:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588334; x=1798193134; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tyuhpX3Ax6fcyS60oU3jLnvqj8uHrrc0Lnh4x+whzCI=;
        b=mHiOQfHiauxJF/micHAiKgtPrbnto1t4Thi1tw5d7lK7rIwHLqGToJZ0/3hp7goJ8N
         TxL1hPgpOhBLrKiCX5EFoB4NOhYOKsOqfeoDh3I4SArievhV5BVlDPs2OgmQ36Mhn5B/
         iN11oEY0lks70YcXjpu3rW4jZ4n9LKeaBbrqjGmjJZMGuCMkuHKMBftr0f+L2LUaqKVN
         TcpTReZwTM4B8o3sgtIQlHbLPJcPy+sSodvdmHxJfCZQuaUKLuQkPFby9qdzHWQBSKrp
         KhowBZlocwa6/eHEERTFeYvbqF5XYIfMvzZEK+hNP8ONLvLnRPoInt0G5y6ZwfBR9QP9
         Z0nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588334; x=1798193134;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tyuhpX3Ax6fcyS60oU3jLnvqj8uHrrc0Lnh4x+whzCI=;
        b=vaqriUNDiOoi6hEGwB/022wIU5vEu6U44GtlcOdXeMfnXFTZyB1anupTqaZ16Xmtnl
         yj9WSH4SgZvTsJmPN2yX0natiusCp65IhjUC/fcWlOaih84N+ccaoafOpvSAgSoFP1Vz
         fOSDR1wPyFn1P2Sl10b8B42mJYgG11MUmQ7z0yIu6Q6G5DPYtqOyvw3WI796g/PT3Nso
         8lYjUHlbRJpdiluEb8nFNko9yFv7v0uwRUo21mN95BFjAEdq2T/fVDLpL5IZGPYsyJNm
         QulS8Wxp/KUem2jm2rLDmriMhsRFUcO+joXsnf1iFuqn1nHJXa5eh8Wdb6RYeJex6/Fu
         nvdg==
X-Forwarded-Encrypted: i=1; AL+hErG8uqXNNxCYBl78g9JpXdrspww+bhTJ1jkA6puHYXPE7R26kUSp0YqK2Ka764Bl/g+5+g52+sQ25PQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0UmDN0vZiDYaj3TUb2ybae4excZqC+rAr1QyWLpgOSywlmkFd
	fReF3yiyoX979qDFzEQqz/1uT9pDULr9cUM52U3g+zXfL0d2Gb3QoYCs
X-Gm-Gg: AZFdTZer2uyeESIZI+amfoXBKwgvs95/buc2hsmNXDBNf6esEtnfvV0jZjWP15yTkqk
	+FDifnx1e8Os1Fb5VTizd821/7ZXISMrwp2+DE9Mbl7uU1qJ1UYheuxPNLCEcEtelv8XrXL1zRf
	dt0tIk7Q5yRWkgs8xz9YfIYn9gUupkyUC8Jux3wit/Pl6CY333Uy9qkDMwlx3NDgxADEA4201Wt
	n4RO9H97iL36n+HGo+luCnt5m+7JVcyKfqoVuyIMhkyoRVlpW51YxVUiBXdfDaBFC2r8TRex3VN
	8y7odeJXwkhGKyXRqbpGlvDEAr88DwbZR0LRLJQ5dqZsowMohnGnXBnmmGr6PomVOcQcayawmXw
	BoTUhowAbctyU4F9F59houoYqmNonBNB4NHjFHpVtYX3tb1lptlePi/KncJqlkKbkmMiKWWHRw/
	9HEZylS4MfSwYk13M4aJLYfUdSymwiZjIZTuSewXWTHt/BUk7gnlWH5QcMebiIp9yIh8V+t7d2W
	+mQCFOAxcV3oSyymPXqayDTlb1fkJ1Cqdy3/PmmCTvbqF07hWYBVtvJvm6KQSvjwTb9ttjeOoIH
	AFen8OwQV32iKlp4as8VeEi/vWZMW+BFNnd+/EXbJOjSSvqMjOWpQ298ITxeLAF95MElgfkLEUU
	BVOH0m0M=
X-Received: by 2002:a05:600c:3b93:b0:4bd:92a2:7456 with SMTP id 5b1f17b1804b1-4bd9e1267c3mr66024655e9.32.1797588334307;
        Fri, 18 Dec 2026 02:05:34 -0800 (PST)
Received: from foxbook (bey248.neoplus.adsl.tpnet.pl. [83.28.36.248])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm42032365e9.2.2026.12.18.02.05.33
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Fri, 18 Dec 2026 02:05:34 -0800 (PST)
Date: Fri, 18 Dec 2026 11:05:41 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Charles Yeh <charlesyeh522@gmail.com>, johan@kernel.org,
 gregkh@linuxfoundation.org
Cc: "Yeh.Charles =?UTF-8?B?W+iRieamrumRq10=?="
 <charles-yeh@prolific.com.tw>, sashiko-reviews@lists.linux.dev,
 linux-usb@vger.kernel.org
Subject: Re: [PATCH] USB: serial: pl2303: limit HXN bulk-out transfers at
 1.5 Mbps
Message-ID: <20261218110541.143cc6ec.michal.pecio@gmail.com>
In-Reply-To: <CAAZvQQ66WtQJb2OMaq+B1VOnvZU8eq7mpeXSPtkN_kJQBSL2Ww@mail.gmail.com>
References: <20261207115609.384-1-charlesyeh522@gmail.com>
	<sashiko-outbox-253985@kernel.org>
	<CAAZvQQ7iUa7bWGfxcFJ2OuBw3O1xRWOtOq2-NfFgfKHVabF72g@mail.gmail.com>
	<20261217002821.6c89442a.michal.pecio@gmail.com>
	<CAAZvQQ66WtQJb2OMaq+B1VOnvZU8eq7mpeXSPtkN_kJQBSL2Ww@mail.gmail.com>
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

On Fri, 18 Dec 2026 12:29:17 +0800, Charles Yeh wrote:
> First, I would like to clarify that I am an R&D engineer at Prolific
> Technology.

Thank you, that's good to know.

> Reproducing this issue requires a specific MCU, a specific USB hub
> (VID: 05E3, PID: 0610), and a specific firmware update application
> running at 1500000 baud. The issue is only observed after 2-3 days
> of continuous stress testing.
> 
> The stress test procedure is as follows:
> 
> 1. Open the serial port and set the baud rate to 1500000.
> 2. Update the MCU with a test firmware image of approximately 2 MB.
> 3. Wait for the firmware update to complete.
> 4. Close the serial port.
> 5. Wait for 60 seconds.
> 6. Repeat steps 1 through 5.

That's very specific, but considering the nature of the issue (below)
I suspect other workloads could be affected, we just don't konw.

0503:0610 appears to be a popular USB 3.0 hub IC from Genesys Logic:

http://linux-hardware.org/?id=usb:05e3-0610

> During step 2, a USB protocol analyzer is placed between the USB hub
> and the HXN device.
> 
> The following USB bulk-out (host -> device) DATA packet payload sizes
> are normally observed:
> 
>     64, 64, 64, 64, 64, 64, ...
> 
> When the issue occurs, the USB protocol analyzer shows an abnormal
> bulk-out (host -> device) DATA packet with a payload of 65 bytes
> among the normal 64-byte DATA packets, for example:
> 
>     64, 64, 64, 64, 65, 64, 64, 64, 64, 64, ...

If this anomaly isn't preceded by some USB 2.0 spec violation by the
PL2303HXN device, it looks like there is a bug in the hub's transaction
translator (which directly originates those packets) or the host.

You make no mention of host controllers involved, but I suspect that
common desktop controllers have been used, possibly several different
types, which would point to the hub.

This can be confirmed by placing another analyzer upstream of the hub
and observing no bad packets (see USB 2.0 spec 11.17 - there is 1:1
relation between high-speed and full-speed packets). And honestly, if
that's the case, affected customers should blame Genesys not Prolific
and notify their Genesys support if possible.

> The following test results are currently known:
> 
> A: Specific firmware update application (1500000 baud)
>    + specific USB hub
>    + specific MCU
>    Result: The issue was observed.
> 
> B: Specific firmware update application at baud rates other than
>    1500000 (e.g. 1000000, 1400000, 1600000, 2000000, 6000000,
>    or 12000000 baud)
>    + specific USB hub
>    + specific MCU
>    Result: The issue was not observed.
> 
> C: Specific firmware update application (1500000 baud)
>    + a different USB hub
>    + specific MCU
>    Result: The issue was not observed.
> 
> D: Similar general-purpose application (1500000 baud)
>    + specific USB hub
>    Result: The issue was not observed.
> 
> E: Specific firmware update application (1500000 baud)
>    + specific USB hub
>    + a different MCU
>    Result: The issue was not observed.
> 
> As shown by the above test results, using the specific USB hub
> (VID: 05E3, PID: 0610) at 1500000 baud alone is not sufficient
> to reproduce the issue. The issue was not observed even after
> one month of continuous stress testing without the full set of
> reproduction conditions.

Hmm, what about other Prolific devices under the same conditions?

> The issue was first reported by the customer approximately two years
> ago in their Windows application.
> 
> After modifying the Windows driver to reduce the maximum bulk-out
> payload size from 64 bytes to 60 bytes, the customer performed
> continuous stress testing for one month without observing the
> issue again.
> 
> Furthermore, the customer's customers have not reported any related
> issues during the past two years.
> 
> The customer and their customers have now encountered the same issue
> on Linux. The customer therefore requested that the same workaround
> used in the Windows driver be applied to the Linux driver, reducing
> the maximum bulk-out payload size from 64 bytes to 60 bytes.
> 
> Before submitting this patch, we provided the same patch to the
> customer for validation. The customer performed continuous stress
> testing on Linux for one month without observing the issue again.
> 
> Regarding the potential reduction in throughput, both the customer
> and Prolific evaluated the transfer performance before and after
> the modification, on Windows two years ago and on Linux recently.
> 
> The evaluations were performed using USB protocol analyzers and
> statistical comparisons of the time required to complete each
> firmware update cycle (steps 1 through 4 of the stress test
> procedure).
> 
> The results showed that the reduction in transfer performance
> was negligible.

Well, putting this in the kernel is for Johan and Greg to decide.
I have readded them now, becaues it seems the review bot has dropped
them from this subthread.

Regards,
Michal
