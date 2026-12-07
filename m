Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796630125;
	b=SIs7YyGJ94rbmfi+h9wIdnjp2YtSiHaZAMC7ba5M8Pu8xjIv8k2MVNBXs/XcWlRL7/6o
	 wD5QaX6tfC2w1sdv3vvBW1fPvB7NRF9xQ6Dp5FZpusJNyVky4WKbCeEKAQDd9X/ZZCRbS
	 LnDIuE5zIS38GHUCm/Kj33iS7C3t54bu6D4mZD7ROJk4RMkal9ujz6t5f0Juau++0j5Y6
	 xp8N4TdcZelqaDboQMKDnbfFKKsW8cZ9rrj6LsfuwU3/k5AStnHL1Ynr/KnfZlyNGgHn9
	 m6xRLng9zVMDZAiwo1tXVyho4BmK+rOgwKpCS1nQzgYI3xH+I7MfflQw4ha7Euup5qw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=YOWO8TAO3mzeRdeHpPm3BXpbiPiwwRsk5YP0PNnDA0g=;
	b=XyC64vI2zYmDCm25qTs+Q/AQWZJMoJGQPjuQ4Ri8ZRJQ4GHJSjbUVvMw0YXOyFXXPax/
	 u2HE4/gJqyRxMBgHngPuj8M37JmmvJcWmfKfjq2hoqnS3UjNEQNdiS9zKvwAvWGNOtb7p
	 vFF9fneXmu4oID+s0nMr8ZoJvWl032qeK3XYWPZhu3qUkwYGBKIvzYEdw/XytT06iYJf2
	 R2N1x541K3ynv/FYJ/JMGFNvJX9/v5SY5kCFT9OmvFpQcE1EVchMYV6kuLa3HV0MsL3Vf
	 5dczxhh62d74u0aNbjwXoGfLltSbSIRdc05hvvfCRSbaTb50+kClBZkp4Xc7WmV9RMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2412LWg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86300606A31F
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 07:55:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86300606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V2412LWg
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-93a40a9a01aso493773385a.0
        for <linux-usb@vger.kernel.org>; Sun, 06 Dec 2026 23:55:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796630124; cv=none;
        d=google.com; s=arc-20260327;
        b=CzFmzc4JXec4xdXqloDM0SzSZVL3kDSvp1he/bpnbymCkQFzgafrw18SfPw8homMnq
         MqpbhjQi81kHJ6NRdyPD2Ab61zW3KrmxP7VjgGpnh08CPv9r+xSAGgHI2rASqU4i9lLh
         RKiumKXVqtfg+WA043s+Vd4qECy73BxrdxZp5IH2o7MfVp3Wt1hZNj5cs8hzB1cQyiMV
         05ENnbnyD7kc34X/T93o7mF8TlQBl0tBs7kP7ZgT6LUvP/10aeN/yT+01xvd/qUqu3Vd
         aBrkM6H+/2pKDkrlz/ALAaGaU60ub5pkL3ps7Dtr0zpu27UnkSTGtIZfizUo0z86tRVM
         h1Gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=YOWO8TAO3mzeRdeHpPm3BXpbiPiwwRsk5YP0PNnDA0g=;
        fh=7Hn2cXL25EdNEUnAzrgWsoVjFGiVTQvURWVgLWnZns0=;
        b=VPgzd+lNV46/NyF7uDscV8piigEKfztNsmiCc7wymJ+GOkNPVcg9Tc7TIa5htSKIeT
         8T8vSt1eurG7shU2fDuVZAm3PQBPU9RMRI7Do6TJS3b592LklZXDVgilNEVnkFv2beXQ
         EvgehEE3u6ZonfHbJEOIZDnYkKSI7VrFUZF/qKj6UN9yer/iZWLQx7LtopNcyf16VqSa
         3kFRBQW20dOlASCgawnki3uLVe/OPzFsXQoNdSTS9hH9XsEDk9cTAGnerAn0LbdyxUBL
         zqDqQXEeIzOzAMeWYowRf81shxGbLr+nyp2zZEXK7PK8Be9rFpzchq38VYWq845Nzcfh
         OHuQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796630124; x=1797234924; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YOWO8TAO3mzeRdeHpPm3BXpbiPiwwRsk5YP0PNnDA0g=;
        b=V2412LWgYrKXV7L8HzGpKwwEJ7h6snzcMQBAJ/ErwcCpv46v6EqO9SvrnfrVgPpfEL
         pggtOVI6TrnGc5bUzvC6OlA+JL9ZJWFMBY504Jvmaqm/Uo1NinyU2TKE+i30VM/vYjHe
         7cTANjwKHGXewQcSLh98XPmWarKUvyFbdB3qiNrPfWz7tyQPa1Rhx3fbLRI4wnWl0rbG
         y2xdZXVBKsfCL7gk/bhUzOIM01fEaaIZKLVuGesLnZj4xKQUaIEEQdVVQZO7xoFDBjxO
         fRMlfPLQCWZD8NZ3k2Fw2BDjv78l/iZGk6fJpsa8q1Mf8bqf1gFG5RNFTcMGLz6Q5w+N
         C6+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630124; x=1797234924;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YOWO8TAO3mzeRdeHpPm3BXpbiPiwwRsk5YP0PNnDA0g=;
        b=X7K6a7H/VA7xrFVl6WhrBk7E51KwIr0oi+cWKtfEgEPfehrKWa9tk1DtdiJ+A6d8zH
         pWzN/4H3xjCk9yv8BFFB1ZkboY8MufdIv55X2jGW3rkvBZ3K++2NJfqDGqhQ8w+NwQjQ
         aTj0vrOmKfYNuwh9SOyucFIRJM24P+YRSGDjKfbxyFuatvSD4BrJ0MCiWVaQPrWjyPqB
         ERaOW1VKp7CHzfSH+CdHjQsqqMqziuInf8r9z9JnEpsbVahw/rEOfeDkSRrNQN3MQrmp
         B2+DzE5PgHew93ykUTzGG7vL+UQ7JzASl0CCxpogoHiEtS1k8HKNvKXqzZVOHQN50hRS
         nfqA==
X-Gm-Message-State: APuU4Z8kAwU2kvtxRkU9VHnACC4A36GUghsqa+WQ5Unmc+AbsUJEm8rc
	neNSyfeTjtGRpVpH7NyyMGfvSbwuKv8nfCx0I6rn42WxQ/h0RGUD9A7JUyYVl3ja4khIEhOmOgW
	wvAOaLeW2nJVsSddRIKNHyKJuFZNOZuM=
X-Gm-Gg: AZFdTZeWo8u6CSdzlFcpJdKWHMgBELOq4gR2NpIS640yJ9lfIPNJrKYwRVJTKNeR/1v
	AXGVtiJUgUHQhrdcdA6Ta5f7RXfrapumJIHl5lCfaGHr115jEDLGGSd0VmKF/vTIQ3wz8E7Noos
	xG1saIJEykjnJOGz6cW+pyVdjYcGQiB5XJ45vpMzqiRB1E7dG7Lis56wcjL4MbQBW2man3Ad2Y3
	s0dB7E7J2MB/OKwLz0OxPIOLD1tbd0XbTc8tkOK0woLdc0EY9DluYkGnS4Nn0joVyyIidonDsLJ
	CMoVHA9+tWJ4Yey7HPzvcBSXEFJNpJS6upxyPm+Y0SLgqdKWvR5hxqXf4+xzeJr6eLgcXnIpDzI
	luY7CCF4vo9rJwk74EJwRGkuKGoDJqTxJFwVT
X-Received: by 2002:a05:620a:468c:b0:94a:68ac:6232 with SMTP id
 af79cd13be357-94a721861bfmr2078081485a.1.1796630124351; Sun, 06 Dec 2026
 23:55:24 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 6 Dec 2026 23:55:22 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 6 Dec 2026 23:53:51 -0800
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Tasos Kozis <tasoskozis@gmail.com>
Date: Sun, 6 Dec 2026 23:55:22 -0800
X-Gm-Features: Aa3M54ryhERVjHD8W7Hpn84j_kRA836rYSlGizIjqCnftaNqPlcJgysg4YhZTfs
Message-ID: <CA+ycdsQXYY-2C21e_V0hXZJ=xZ76eWx-mtsgHcu6xZXwrKBFEw@mail.gmail.com>
Subject: [BUG follow-up] CH340G bulk-IN -EPIPE: successful local RX recovery
 on Raspberry Pi 4
To: johan@kernel.org
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

Following up on my December 5 report about recurring CH340G bulk-IN
STALLs on Raspberry Pi 4 (Linux 6.18.65+rpt-rpi-v8, 1a86:7523,
endpoint 0x82), I now have hardware test results from a locally built,
AI-assisted experimental ch341 module (rxfix-0.1).

The local approach is scoped to the selected CH340G and uses a delayed
worker, RX URB poisoning, usb_clear_halt(), unpoisoning and RX
resubmission, with bounded retries and lifecycle synchronization. The
original error logging is retained.

As of December 7 at 09:52 EET:

stalls=5
clear_attempts=3
clear_failures=0
restart_submissions=3
submit_failures=0
data_recoveries=3
pending=0 awaiting_data=0 exhausted=0

The data_recoveries counter requires receipt of new non-empty RX data.
At the first observed recovery, the userspace bridge remained active
with its original December 5 08:30:03 start timestamp; no service
restart occurred during that incident. The bridge currently reports
receiving data.

These are preliminary results from one physical setup, not proof of
the cause of the initial STALL, comprehensive safety validation, or a
proposed upstream-ready patch. The STALLs still occur.

Would this evidence be useful for the upstream bulk-IN recovery work
discussed in September 2026? I would be happy to provide the local
source diff and test material for review if useful. I would appreciate
guidance on a supported upstream solution and possible stable
backport.

Thank you.
