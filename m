Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797166053;
	b=zbIMtqEt96+kZzmD1oWvJ6A5GfQEMa1lx7zAhmtFP4UdPPeoD+EAQlKkthpSZtLbhlQD
	 aISTaJxlVN6AyuFbSx0I53uUC4U2PsyTZWsgs24NtrfpKnCHQchCPeOgzQ6WDZBVAz+/1
	 47HuJnaMinqc5IugK0NUsxTM/Q1tEYTxjHkrMbfbJ/pCKeHnpl+W/bL8yCbllBtCX1zNF
	 kLN9lUJLch3W/B1VLhYaZ2eLRT3K277FVfH9FIwgKETcVQqMhh9uiX4zDvReCzzDbiJoT
	 7/VRuR7c/+dVeYHYdfhjWlyE+YZzjp7v9d6rH+ZRRGw7dP0zis0y9DIfqAuGkBA8N+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797166053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=ThoMQ2oL7QsFn5QdxsBvvSr29FMQMajifPq2nn2xB7g=;
	b=3h4g/myUyJyerP2K+zY1EuzgOzuYtGlgW13gmePc0atoD8ZJ3CuxwB1AkSS8CWN40iPL
	 O37Neo92Am4Rr48uwuCzKPUDcGKo0SKZq5JBcYMCKwxtG118Ne4NMGljF6lzEkifqqyB/
	 ik21ZgCyfGi+YGZ+mtqew8Hm+jtsyGCvRyCqyPaRx7Zmj0/TasrsGy0n0MYsWkihSQPhF
	 kuOQP+cVxlrOPA6HVK39TP7JZ9zmLMblWzJhioo0rLuSXbFl9vI3arniuhndFgeq9w+hN
	 wVbqeQKzluS8PutbwczN16hT6l9XLRrZ4NS6BMqW0msZv9R5hiUdqwElaQBFv2/n6rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrMAyP1S;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B6F1606A682
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 12:47:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B6F1606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrMAyP1S
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-18818daa3e7so602086c88.0
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 04:47:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797166052; x=1797770852; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ThoMQ2oL7QsFn5QdxsBvvSr29FMQMajifPq2nn2xB7g=;
        b=BrMAyP1SXRVtaHfUYVBf0zBp/4emfPjy9TvPXs0dH6QrFJXEohKbl7U1fgELFApf/K
         l7ktqLXs+2FEJQjVcwwRQNNvKve1uvRhIUA1YhM6z4yBFlvK5L9oMiIh5d1xF3HN1H3Z
         PPJSebyZ4p0bqT+FheTkFbi0UYyML34XBM0xcmXpvAIyQCw+Hw7C7rS9BAFC+p4fUUoo
         WxtZLB/LPB1V5RunnJhR+rhnDUcP+xnsjckfU6Vsfkwap/UknaM0DSkPW92fsxV5QvHi
         OS5J6TeJGLzRDKAEHtgtqwUMlSob8BsV2t56G85NMyu1sXry2FZ8PGOwsc4azudYccpn
         A5dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797166052; x=1797770852;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ThoMQ2oL7QsFn5QdxsBvvSr29FMQMajifPq2nn2xB7g=;
        b=Wp8/3NiU5hBz2qf7DLGPrG5ifxdqAfbD0kKq4az7iProyjqb0jAkDvLb0aeKwQpXn+
         a8yczhLVi340oXvUMeRbHwuQt6hXwrlCcHO5XYDv/bVBfjng/LwCspUNM9fXXGBL15zu
         gCAsOg1KrBxuYTQyMdzmhi/Cdx41bcG1xNPE5ZEvgQpHhETFPRailtK8J9G0KXA5TQZG
         yhErA4ftA+RWgL9twoe12jFlErwNqdpAL8Zw84DEAJsCQVSYS0AeoVb3VUtpE/fwRp/c
         tdpxqr98LZAcmSL7Dp5F4IsIuP6gsmmwpiWO2rJqCOhHcBvCqna76b4uTSLzm6LObiV4
         f2Fg==
X-Forwarded-Encrypted: i=1; AL+hErFx9HNReGEw9RixFLo8ys380oL0lJ8QO32rkmsQRIjl/S+LdhyW1I+UXEw9HL7zn+1spDV7RQjMnYY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+j7AMpCWcr8TnsonnC7lPNY1EpvxxFNnWfWybQWMrm+WlzxkZE
	JZK8OYWDLdr766XzEqfTJYJBKPmhINYRRiG28grywwhbiK/si8JWTZmr
X-Gm-Gg: AZFdTZeaXZ4p97r3sN62PH1HANLo0giIUZS++6U3KyW3oaey9scpWace+qQ+lYYOdN5
	cvgdjkkT3rb3IQ44Yt+sAgfM6JCdYdW+rhEk2mKSKkk5WxsIbZsnIwUTApw9DANN9sDWf1F63Gk
	y18/c/B+tF9igZKs63+7PXAMv3Or8v7pdU5g0MCWqTetcZQXS0oNGXta+AuVcQhpoe91jFGVTMn
	bo5prtxtOIPaQwFpzbeuNGEN9ENvU1Ge7jdBUeiglq0oC/joB/Mkc9B3iy7VX17A3+Kj4pt4JW1
	MrxrS+G7IhjoHLPkj0+FQR42mfjKLH9BjoAjDuaESI3BRXqWMZZBW/0IjtfTkEelpSYBia8UPLB
	hCGA7btxiA0nK336CJ/HqsGh+ex4vxHF3tHpT2mV22s7w1sgt6CNpaI53m9/K1fyoOAcb6h6WRM
	/imGAHlnllGtCLryhzLSShXPN4XN8O7Wlgz1LUQuL1SszwR9iYF/TRPlMBOILLyJprvxoR5qDFs
	/bGhV2Kn741zJnJ3L8Ei0Ivor3cVu9NTSqk+sVIzxgV16rT7b9AOymrTVoaDJCjJrhHknX9Q3OZ
	H5iba6jtefrAh8k5PLYjd9YvxCtCuq4xDupKjhsQbZogTFT9B9Qcu9pimUTbMGHLT0YqWZ3/03c
	eJUeU9NWHmu6w4fsxPCSFsOoNK9wwcOekWlI=
X-Received: by 2002:a05:701a:698d:20b0:1b5:4d7b:9ea8 with SMTP id a92af1059eb24-1b6216c00f8mr3530883c88.20.1797166052087;
        Sun, 13 Dec 2026 04:47:32 -0800 (PST)
Received: from [192.168.0.254] (KD059138194111.ppp-bb.dion.ne.jp. [59.138.194.111])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62f33632fsm5585036c88.4.2026.12.13.04.47.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:47:31 -0800 (PST)
From: Lee Youngjoon <getfeus@gmail.com>
To: Pengyu Luo <mitltlatltl@gmail.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Hans de Goede <hansg@kernel.org>,
 Ilpo =?utf-8?q?J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, platform-driver-x86@vger.kernel.org,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v5 3/3] usb: typec: ucsi: gaokun: Defer missing USB events per connector
Date: Sun, 13 Dec 2026 21:47:00 +0900
Message-ID: <179716602067.49732.13724476436304219675@gmail.com>
In-Reply-To: <179708174101.96393.7071592579081158475.b4-review@b4>
References: <20261205002923.1370-1-getfeus@gmail.com> <20261205002923.1370-4-getfeus@gmail.com>
 <179708174101.96393.7071592579081158475.b4-review@b4>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Pengyu,

Thanks for explaining how the first USB event was used to confirm
that PAN notifications were enabled.

> We need one usb event only, then the fallback is
> retired.

I went back to a November 24 trace from a pre-v5 test kernel on my
MateBook E Go. With a USB-C to HDMI cable, I saw this sequence on the
same right-hand port in one boot (seconds since boot, hex bytes).

  426.140  USB event 0x22
  426.144  0xd3 read    port_updt=02  port data=09/19  HPD high
  455.891  connector change (0x21), unplug
  457.919  fallback     port_updt=02  port data=02/00  HPD low
  508.789  connector change (0x21), replug
  510.815  fallback     port_updt=02  port data=09/19  HPD high

The driver saw no further 0x22 in that interval. I can't tell where
the notifications went missing. Retiring the fallback after the first
0x22 would have skipped both reads. That's why I'd keep it available
for later connector changes and cancel only the pending check for the
port handled by a USB event. I agree this deserves a short comment.

> If the port is already in queue, should we refresh/stack the ddl for
> the same port?

v5 keeps one work item per port. A new change on that port moves the
deadline to two seconds after the latest change, to give its USB event
time to arrive. Repeated changes could keep postponing the read.
The trace above doesn't settle whether we should extend the deadline.
Would you prefer to keep the first deadline when a check is pending?

Best regards,
Lee Youngjoon
