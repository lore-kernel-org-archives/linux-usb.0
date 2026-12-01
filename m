Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124043;
	b=S1lg7Bq2kNhmyrHW+gbqW/c7MiuydzqqpmIvAAaJtBxtmN3rJ8OfEmhy+BUlMBHWH+9t
	 stVDa5ZETv0A1tUtF+YQ4UrDMKVkyAY+yYiwS4NoUt5nKA377e1XzHNxm9Yb1Tq15Q8gG
	 LnR2WiBSGFP9RmIWOg+F/8bCeccBHEpzFRT1XZ9XaWAhtGfVybUFNmqYCcM7vlDM3wFl8
	 ICyj0g74kdSakREmoj6jPjjROEMvmRqPIIno1j8cj6jLpZxmTYta0v2idZi/h4x5uRKOL
	 DsE7gCBbB15YS/dv07cvDVt5zw0SwTOoCl04ddWHbdbV0UNRznjVL8hOorfT3bK8pQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rtQ7Zc9/mcR5edawNup9hbizB1ec0rLmnXXkFWRFPag=;
	b=0pmSuaqjFKxwBLu6VtRfK6FlcJzUHpMxg7iUnY+uqskrKX1XOAkOVS7KQh1e384ALGsv
	 D1zL4x+mffbml1p//G8arMXCDar/Z7Q2bIoBesw7/8Xn5wEqCPDRL43ZUMzjwILslrxAX
	 HE1BU/bGnCSWBVYerkNtue2+7HcevyTn9lO6uBS0PIHHRYoyZFS+ZykHRwqrRr8ElK5q2
	 qGQNbB4a9Mesyt+xlfzjprBtTnQVdtFkfT4s95tOAo17+H92PjcE0Z5iJSWBYV+q3HoY6
	 MaGVrZ3x1uc3Bzjc25CkMNI+t/0+noz1EUzIo83qtA4SofeX5aUtZ2/T+7dYNAmRGZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Na9x9eFa;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EE6B606A320
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 11:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EE6B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Na9x9eFa
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so148266915e9.1
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 03:20:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796124041; x=1796728841; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rtQ7Zc9/mcR5edawNup9hbizB1ec0rLmnXXkFWRFPag=;
        b=Na9x9eFa/0RoujnN/To45kNrlZ0+21TFQTekzx+u9cYgzw9EwvcXJJntNUR7aFzFk2
         i7kgxZtd3FmJNyz2G6BYtZEU0A7gSeWu9Y2tpkZyHAbTzWFkKPgrmvfkIIV+JS7cwwmE
         +Yqct49Cndl8mtoRAueZ7DahRgjwresaDdpaH5YwAN2vtaHpSkQ8WiG6BN2TbJ6CpICe
         iTr4cLWRiw/eEvx5CEbcMUe0ieg1LNIUeybJzV0z0TPrLv+el7UvnkMMLG3NAaHah3pr
         l5CPE6llgsKJfSlFWI6PXWDxJrrcaNaLaYqgLWsdGe4PyWX1TkvbvYh8o+eLnyRne1AY
         XdDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124041; x=1796728841;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rtQ7Zc9/mcR5edawNup9hbizB1ec0rLmnXXkFWRFPag=;
        b=MffMuADA4KByBR9u6YR+7vPHEKYoOe6FUkuiu4HolEEZYqFktejT3GLb2tzrDPKqE4
         VgOqwmDTZGusiLLTHCAnU3IFg0Qp4JhngLdc7gYt8uSvpLFpJqorvgYA/+IpGpXm/l0y
         xvQrGwgKXY4VotuMCFDSoMlWlxC0e6DktSJuTz1IGRdIzJhOTibf8k0VKa8GCl19TiR/
         ok4xEd9/MDFYacjZ+A/GkcxkN69CK9LjD9YgKnddzWjt/HzuGg8xKIB1Fv17TQ4LPPA6
         mYAID5vKJTKs+Rv3704f+wFe4hVX28pGzWsNl8Zr/6SYapNXwMIYhdmpZHTBMcTP/8YT
         8f7Q==
X-Gm-Message-State: APuU4Z8Pj8iApaouPX8z+ZKSaTzi8CRI30vTx1xOMe6QX5J9PVl5UqvC
	KdlpaPb2dF48fh5a2dCXdimweVmrfMuVfUHSs+ntGRoqasNEueBVZ47lBFw4/a9KIWqcB+tHJVV
	SSHSY
X-Gm-Gg: AZFdTZcPy8VtMobmRiA8TcyDB3+v1rP/XWZkJyDitPv76cvWbp1LT/wElYM5jVdc8Xu
	S2Zl0npSYOC9zZTwfjVb2zmfSmg1dlhGx/FfeVgFqOlr0tgxOxAxxezOZYv3/dwRs8nNGkFPqo5
	5hDy1YtK/LypEAKcv70C4xcmiFNyhrVTp9DL5LE2/y1ekIurYoKpJMnoLUInr+vpa0ouHjKQPeV
	YbG9rEGoh5MqOvRwJqgnYBo1k76wJnyvr3BjC7WBLj9t4i9AqooDycCdnQ9pORmESDn855zzPPk
	kANgABbMZmGoVizTBnLDzcidNAKEEnKFQC1FYwx41QqXNy7orotKGYq28wpIWE+PD6tPpIikMWu
	iggBhyBillQX7M9upMT9e/WtZHQ1Aqy+YVje/OQZne35BW4tBAFqcB/qmEB5N3nib6hI4NlSsx5
	hRmj37c8upCs3nJU6F8kS5LMyRNCtVUbAsHtTk39/KpKL14vUCV7RmxszrJEIctmSTToSKFMNCR
	+/lxHJIUb1usCvG0NLmijOIXwui8HfRPJ96xqn0NSCh0D52tkSUwDRs5r7G0B10wlqZLG9Oe6Kz
	3zTaXIExiA8bVyFeH+kEb/78wZ7PUYofGB2ESYy/kDtG9wmnDsaVDWtAS/L9m9bCILJ9ZKaDteB
	sZB9wMeZHUrwj2Q82
X-Received: by 2002:a05:600c:8b6b:b0:4bb:5e8c:13bc with SMTP id 5b1f17b1804b1-4bbba61a187mr227240565e9.7.1796124040889;
        Tue, 01 Dec 2026 03:20:40 -0800 (PST)
Received: from ?IPV6:2a02:3033:27e:6449:f0e2:6233:74e1:8263? ([2a02:3033:27e:6449:f0e2:6233:74e1:8263])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853ca452sm957337835e9.15.2026.12.01.03.20.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 03:20:40 -0800 (PST)
Message-ID: <5b1dadfb-1da7-4372-bae7-4475604ac55f@suse.com>
Date: Tue, 1 Dec 2026 12:20:39 +0100
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] USB: cdc-acm: Add MISSING_CAP_BRK quirk for the CH347F
To: Weihong Guan <weihong.guan@gmail.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, stable@vger.kernel.org
References: <20261130044249.178335-1-weihong.guan@gmail.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <20261130044249.178335-1-weihong.guan@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 30.11.26 05:42, Weihong Guan wrote:
> The WCH CH347F (1a86:55de) presents its two UARTs as CDC ACM
> interfaces whose descriptors advertise only line coding
> (bmCapabilities 0x02), yet it carries out SEND_BREAK: on (0xffff)
> then off (0) drives a BREAK on the UART. Since 66aad7d8d3ec ("usb:
> cdc-acm: return correct error code on unsupported break"), cdc-acm
> refuses TIOCSBRK on such a device with -EOPNOTSUPP, so
> tcsendbreak() fails.
> 
> The CH343 had the same trouble and got MISSING_CAP_BRK in
> 14ae24cba291 ("usb: cdc-acm: Restore CAP_BRK functionnality to
> CH343"). Give the CH347F the same quirk. Match its control
> interfaces by class: its interface 4 is vendor-specific (SPI, I2C,
> JTAG), and a plain USB_DEVICE() entry has cdc-acm probe it and fail.
> 
> Tested on a CH347F EVT board, each UART wired to a CH583 whose
> serial bootloader is entered by a BREAK: without the quirk
> tcsendbreak() fails with -EOPNOTSUPP on both ttyACMs; with it the
> BREAK reaches the CH583 every time on either UART, and the
> bootloader's test suite passes on each, 61 of 61.
> 
> Fixes: 66aad7d8d3ec ("usb: cdc-acm: return correct error code on unsupported break")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5.5
> Signed-off-by: Weihong Guan <weihong.guan@gmail.com>Acked-by: Oliver Neukum <oneukum@suse.com>
