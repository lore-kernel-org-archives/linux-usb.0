Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798823545;
	b=pQ+1WsIxlfgKqNqPE8iSpDoLT2zyMmi1hHE29+NsshkTdewQBd/QOgZOQArIWRWOEMBe
	 c/QwCimGesP3LmWgLyHhfIBV7+FZjRtxHqRPsrU30XqLm7oVuyl7LTnR6rJidBqRZ//Nw
	 X+fIgzSOgjTwi9ev7iJDBu6viu+qKra4Dz4Kcapa4M8kJxzRurn4gNjPaYjcgD1u9UzX0
	 6quk+cFcgFzJeiHAWtviOasT8Ew/CNnL996rwL4FPk72fCKGtqN0xNWyOIakaTEfirDet
	 LMMxvMwvnjrltqkoD0lbGeeuwkMrLna1+/QKHnFWWHOloUHLWGNfGDcwTTqPbIxZVyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798823545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4mx5p3D9/TMwYTRLzNNhQX4nYRHmrSBz5soA03ldfeY=;
	b=hcJZJypleCw7PPR4BfYaHEqER2ATm+qdpsFpDhG3p5u5ILaDtroyhufgXAiiYIcHA760
	 j282+HBAJLP5rjPvzT4kPxCDxvZ75HYflCq4cmF+WMztK2b4QzrXz3m6chvyt8Jyi6alT
	 7TNLux5Ps+EiHbzkKnfvKVZYokg1BB3Sc4Zbam/zi4xKkohGm7bLiqzUAFf8ES0naV8Fh
	 WFm+vE7s3I9NsmZzEMHN5NpOTfd0LUO0qF+aWvPgbvJT/LkY/dEMFM8PzRMlPwzL5Gkql
	 TZ/BCNb12PtaLpHnJV2oZK/0ubtiSyItDVFA6DTVHg7Q831f6sqa+gQzREuqd4Lrfpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i3xNDbex;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E26C4606A683
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 17:12:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E26C4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i3xNDbex
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso5430683b3a.1
        for <linux-usb@vger.kernel.org>; Fri, 01 Jan 2027 09:12:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798823543; x=1799428343; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4mx5p3D9/TMwYTRLzNNhQX4nYRHmrSBz5soA03ldfeY=;
        b=i3xNDbexxJ0rUVD+3aP5b6tiWlTs7DjSanPsa+22zfZK/ath4MlLOXTCO3k2HZOuwM
         luenz4znAOjqdV7tCXx3PKhcImmjUv6EalP7lLpjUEbNuuorW2dH0cB3LjV3uBSzg7FU
         b+HQfRg7ronGB1S1hzwvlgEiPGPSzA0cMEHMgLcerUsxorXvUy9rNZihyAhZZEPcEo3S
         ZOqQJsEnD9K/YDRg4+nPqnqSFubbxEITxLe6dEVMEos4zAgQ5dhCmizU62pWUL+hLqWx
         p8DpnhhSejZzMiAQCfBL6U5t2kuFe1YGS4yGh5yysAfuYMumV6lyAfVOmFX3dgWYaEUp
         ZmYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798823543; x=1799428343;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4mx5p3D9/TMwYTRLzNNhQX4nYRHmrSBz5soA03ldfeY=;
        b=FB9/7QulQT0m3zG2i/2SrW6qI5H0MfZzNZTJ76WN20YO5TgVYZ50yKV4YP1/h8A5pS
         yIqLxyFbHPrB60gZOYzt7tiO/SEAjVYsEC9Cy2esy6SlO1EHkI5PqhjhL5jEzZ7qDCcA
         RC1Pz3KjSMlvl4Iz70lveSgivf1RcXX25sTqvDgq876Ij8Zhur1GYyFtJJpgS4aloP7A
         jPUwCpkTAhmDKPYOEADKRfwj50HnEApM6Rz7mC/FX2ygPLk9OTiURGIxGJhElaMNP9A+
         XPzG4SfLxOmTRnLI7ZBUJgG3YhSNo3/ZfimjqfCg/srY9mCKngfOjU5Gx9jBzs4vx3at
         nZkA==
X-Forwarded-Encrypted: i=1; AL+hErHVuVQsWoZP2C1+MzmC57xDmB35kmCMS/x9EvqlgF5cGSySv50pYk9Wb8dQiNMktA/Y/p4CGUmNRAo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1j357Dw3WmxOFh8u8qEno5Y89OfiArYRyC/tYJzz4gEtIGu9N
	7fRLU0Nzs49dunfT4t0/iaFv6atLqOyNmD/Wsg9dUYy8uj+pQ/Obew8T
X-Gm-Gg: AZFdTZe8dNTYIHS2dTWbKie+qD5hFqRhNyucWr8+eV4X5BZ2qhvPPyOJ53ITStdMXUk
	z5JhZHmX+zoJ8/GE8KB2yGkf1Ev60q8XzUbeYyR/OMBE6qGBVxI0sDAnKzz9ihZZ+SKVrmnSqmz
	Oko8qfbIuiz2vN6Ad3hVFeUn20DATjiukKC/cVSe2SF1JVcuBvMIpaCnFLJxiZH/hZe9bRlXpBX
	m5hfYWbQyTQj0Km4cfvm0h4KO0JXE/2m1NZuruPdKtUbCss8ZrrWPQbnRNxOncKk6ykiQID43+z
	VSLZaNOkZnN4++Y39CR4piJ8gmyf3M87Efg6o1mfNWtY/vy3G6LDxwaAp5nkwIqL2Ssk86geinW
	Gh7rgpSKWST8152KvSiuefB70Tgx+mChOZEWYV19066dwcTQBPpVieqnPUo229tgDf7gFtjX71m
	226PQaRlXBGco5DghjGfnZpdMJd/yfwMHYN2tSvt3SRXoFWe5DH5uEF3DYqpxW1P18ich2OlVCp
	Nk/pISJIwD5MRYQa8bKRnPvnNZIbs5HusbDUkho3GGO86in+k3PIwcLebsXyoev5aiSx7QqEoIW
	SmF7yku8wXDzVFDEbjKlfqe2/+vGFjGP+dK/bfZc+qG1/+yGcm/gxMYbE6ON
X-Received: by 2002:a05:6a00:2d14:b0:8f2:3b33:59e7 with SMTP id d2e1a72fcca58-8f274e1df60mr20118689b3a.25.1798823543128;
        Fri, 01 Jan 2027 09:12:23 -0800 (PST)
Received: from vineet-kernel.. ([27.7.107.200])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm28705190b3a.12.2027.01.01.09.12.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:12:22 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: gregkh@linuxfoundation.org
Cc: Vineet Thakran <vineet789thakran@gmail.com>,
	rafael@kernel.org,
	dakr@kernel.org,
	johan@kernel.org,
	sst@poczta.fm,
	driver-core@lists.linux.dev,
	linux-usb@vger.kernel.org,
	syzbot+cea0030a649d7f1f8039@syzkaller.appspotmail.com
Subject: [PATCH v4 0/2] driver core: bind an already claimed device with drivers_autoprobe 0
Date: Fri,  1 Jan 2027 17:12:05 +0000
Message-ID: <20270101171207.1082417-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When drivers_autoprobe of a bus is 0, an interface claimed before it was
registered is never bound, and disconnecting it dereferences a NULL
pointer. syzbot hit this with cdc_ncm and an emulated device.

Patch 1 turns the bool argument of __device_attach() into flags, with no
functional change. Patch 2 fixes the bug.

Changes in v4 (Greg KH):
 - Split the flags conversion from the fix.
 - The flags argument is u32.

v3: https://lore.kernel.org/r/20261220083029.57763-1-vineet789thakran@gmail.com
v2: https://lore.kernel.org/r/20261219174243.288845-1-vineet789thakran@gmail.com
v1: https://lore.kernel.org/r/20261219171711.234455-1-vineet789thakran@gmail.com

Testing, QEMU arm64, KASAN, lockdep, next-20261211, dummy_hcd with a
software emulated MBIM device, no real hardware:
 - syzbot case, base: null-ptr-deref in klist_put() on disconnect, 3 of 3
   runs.
 - syzbot case, patch 1 only: same crash, as expected.
 - syzbot case, both patches: both interfaces bound, clean disconnect,
   3 of 3 runs.
 - both patches, drivers_autoprobe left at 1: both interfaces bound, clean.
 - both patches, drivers_autoprobe 0 before the device is connected:
   nothing bound, clean.
 - manual bind racing with device_initial_probe() on a platform device
   with drivers_autoprobe 0 (window widened by a test-only delay): one
   probe call with both patches (3 of 3) and on base.

Not covered: KCSAN, buses other than USB and platform, real hardware.

Vineet Thakran (2):
  driver core: pass flags to __device_attach() instead of a bool
  driver core: bind an already claimed device even if drivers_autoprobe
    is 0

 drivers/base/dd.c | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.43.0

