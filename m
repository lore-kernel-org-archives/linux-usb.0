Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801860;
	b=JyYcr+QFqOaEcSyk29DkMp3SMbaUg213Xv20MMrqdmDOigh1fa7mcHcBNnDF6nphXZi0
	 9dPpqSf/4sLWrytPOTt3wfU8uAxpWhneK1ZuJAD61FML/BOCNYaxn+eIaq6L3ADmIhWM1
	 GS2/YKLKASH2s2Qr2pg+tCichsKM4CbyD0lQRriJ5pKac5DzcD3orfhE6UMl9PsdnKvQI
	 rWs5777yxrmJK/tl+9Ief3xqJ5vXtH/ZNXWL836iHBUmtzFSCvztNtQeHAc98we88npRR
	 fTCqgq+lT7nTjZKMi80qYhINoaJUSQwwD9ylVhXdsddt8AmI3uo1vovnB8eAsgqzaSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:In-Reply-To:References;
	bh=cL3oOCzYSQ477GBeWQKA4ltrk13gm0HLfzyU4CsTfaw=;
	b=GEwAHe8vv6Fh23Y8CQDqdLEXZgLwYXdHH3fpM6/MVYggQcYBFENWF0SZ7F/pEi0myYVz
	 2esmXnN/ZkbspVy3W6qJMr6DyoHXNuOaGfHPHB/eLD68qXBHTUhVx4A8N21kYdiEVH6W0
	 IfjrXetplrcheTFGrFmc0enkgJuMOUZaYjFrHurLZrxjFYgfpuYA8N/sGXR88TdQjpxH9
	 7BA1CcpGtAGCUiNs65w13DZL6QmG7NCU7cKc7miEzaXdXbEXf3Z8wVT4VGHio3/cS0qK7
	 VeWFjPHRIq8MPC2czqvjwQkDk3WsOpJ1rvDY5h7PG1lI+pWKDt++tWxgfL2a7OmBCUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rNs3Ie0v;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9296606A32D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 07:37:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9296606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rNs3Ie0v
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cd69954c755so323004a12.3
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 23:37:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796801859; x=1797406659; darn=vger.kernel.org;
        h=references:in-reply-to:mime-version:content-transfer-encoding
         :content-type:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cL3oOCzYSQ477GBeWQKA4ltrk13gm0HLfzyU4CsTfaw=;
        b=rNs3Ie0vaCM+NGWBQ2xzjoxYiimZTfsLwQ8MiBSWBA4rRdpOZIJfoi4LUJ9+3L2EYa
         gj8Xl8k0s1PFoA44A0r8nBiCxosdo1O7BjoWKCNCmtzi8Cm44deKvpwsLkGTpNRzY6rc
         B53ePOVkR1y6f8hHl95p+57tFlDEk2jy9CJFjzCyxKCWoY/SM6C2wgiXKfs4iVC8xVCW
         1ZWaCWvKST36dIxGXjRoe3bFD9MeqewXIRFYyudxXHOeVI47aSLw7Q8wMc0+ZzYZ1xfb
         5EanMpSNKVGtIlQxsat4wW1QyVHRmsf6kAte0D4iYCkQvwYG7c5SOI0+rvMHFqzFIDZa
         4X2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796801859; x=1797406659;
        h=references:in-reply-to:mime-version:content-transfer-encoding
         :content-type:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cL3oOCzYSQ477GBeWQKA4ltrk13gm0HLfzyU4CsTfaw=;
        b=NY3F25YWVDCKcxr2IMcU2Nn203k9vg/Efsy3KyRHNgCt29QW5aCaiQE6WOJRtAaFCU
         5FbNWrSIhWaBESQC2sSVe7kOtmEAUUIjXn3QITuy+I1QqQgHdZsGrcsCD6Ak/2SWyAEQ
         eiaVLZJ+avgKdDrxCkj5dtAOjAnihsIg37LrMMxahQNc86YC8rtSPBllCDK4WUwEOtAT
         ZloryWQ6YHst7Zl33UA+JcHrJRGl732hyW3A+twhnqw7x+JTwXML8oCZVHvnUDQRypdW
         ZeXgNun+kOtVFCh2jyuHduuvRz0zRoXO+umCrmpX5aYVgrcSqZ6t6k6uFH0JgRTnDuZ9
         vz4w==
X-Forwarded-Encrypted: i=1; AL+hErHQLOu2EZF0i81rlddhqQZnTu62ibyEctpUUJnDNVfEfEyIRH9ueweDs1DV6lH32Iuazne5brWThvM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Djp9MupLDCdSXYjlZIDOXTD58TaX/AFjPZwL7xXtK7mL4437T
	dPTwBkhD9pEaUOh8v8Vo+Csz6jvihmDD/Vz/J1G7AwYBk5BQACRHpUKvBkNVmCdolvWE
X-Gm-Gg: AZFdTZe0VBCkO52YFTg9zyifaSO4pwP9uK6kFiCj42hL/QRnMD9EDUhLHjXxsIr189e
	xR1/OwHdA2UQpZhA8vDp1R8ur3ZjxlsgVD6J8RRoFJv/FYgR2xq9z9lRyVxYeq/0Hp5vsVhOBZg
	x+v98QttpeeGKS7neLlj9RKhpLoJ6KgYoHjDfkzg8WouKmcwINbH6Wf0lDY8M+RW5dufnzE34IR
	gAvNO9gDiqMNaKJvvcy0BMdvhoVbe/gMqVg+a6oto4+H8QdX6Yrl3U0psx0V2dEiQXMnhJgMGzi
	2Rljhcqp+dkWW/RWs8kokuwZni7GJX/ybRCleIajrYA4zKp4dIKmIfRN6vHXoe/fWZ1gZS6fy7h
	WM1DUUXXVUpAaZMK8WCjUra4puCagAT5O+Fv83hwQvsFhPgLoH8ozPW98w/LjIaTHuf+IhiU2ci
	9UfBhOxg5GSnWKGEN30QzRclhAImrYR8A+hYCKcVUj4E043nuQP7BQ9OlpueUYBVdPqDE5RbuhZ
	uvdeaQlmlmkW0FQrP/2pTa2etBKRKlSWXOu+F/50lwNj7QF2HrbwARoNxiHGELBS6cF8vIH96wm
	hxUiX8gdhnuWRb3NEbvuA2Qd8qYjNJAtAh2zEyr2rO0IpcimjsadtFR/aE7zzhx2rVCKh2wJHzm
	ckHrqoCpL
X-Received: by 2002:a05:6a21:7d0b:b0:41b:3e36:6179 with SMTP id adf61e73a8af0-41c5a710d81mr2142559637.23.1796801858860;
        Tue, 08 Dec 2026 23:37:38 -0800 (PST)
Received: from [127.0.0.1] (ec2-54-184-168-44.us-west-2.compute.amazonaws.com. [54.184.168.44])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17949c806sm270073a12.18.2026.12.08.23.37.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:37:38 -0800 (PST)
From: Ibrahim Zain <zeroxjacks@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Sasha Levin <sashal@kernel.org>, linux-usb@vger.kernel.org
Subject: Re: [PATCH 6.12.y] Backport request:
 de92fb3fc2bd20ac9ad267af4dfb075b8e792fbc ("usb: gadget: f_tcm: Track BOT
 command kref")
Date: Wed, 09 Dec 2026 09:37:38 +0200
Message-ID: <179680185802.1191.7296202344396469524@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To:
 <CAH+LAqQKAp2sex4F2CBb2S00Cwgkkhp+PPLknv2Aj-+5LL5gTw@mail.gmail.com>
References:
 <CAH+LAqQKAp2sex4F2CBb2S00Cwgkkhp+PPLknv2Aj-+5LL5gTw@mail.gmail.com>
 <2026-12-08-1-daily-reply-0002@kernel.org>

A measured note on the impact of the backport requested in this thread.

Reproduction: vanilla linux-6.12.y at 9d1a0a88d90a (6.12.121), dummy_hcd link,
in-kernel usb-storage as the host, KASAN build. The allocation is in
usbg_send_read_response(), the free in usbg_release_cmd() reached from
target_put_sess_cmd() in target_complete_ok_work(), and the copy out of the
freed buffer happens later in dummy_timer while the IN request still points at
it.

What the host actually receives, same tree built without KASAN so that the freed
object can be reused:

- 2000 READ(10) commands of one 512-byte block, with a second block carrying a
  known pattern as a control: 1969 of the 2000 responses carried bytes that did
  not come from the backing store. The pattern block came back with the file's
  own bytes in place from offset 16 onward, which shows the data phase had
  copied the file's data and that the buffer was overwritten afterwards.

- With the device side keeping 512-byte objects allocated in the same slab (a
  user key: 24 bytes of kernel header and 488 bytes of payload we control) and
  20000 reads: 2435 responses returned one of those objects whole, the first hit
  on the second read. The host received 24 bytes of kernel header followed by
  488 bytes the device side had written.

- On the KASAN build, where the quarantine prevents reuse, 1979 of 2000 reads
  still returned 8 to 16 bytes of post-free bookkeeping in place of the first
  bytes of the data, including a direct-map heap address.

- Control, the same tree with only this patch applied: the pattern block came
  back byte for byte and all 2000 reads returned the file's zeros, with no
  foreign bytes at all.

So a host, which is the side that drives a device in gadget mode, can read
memory the device never sent: allocator bookkeeping and a heap address on every
read, and whole objects it can shape when the device-side heap is arranged for
it. Whether that is enough to go beyond disclosure depends on what else the host
can arrange on the device, which I have not measured.

Nothing about the patch or its applicability changes; this is impact evidence
for the request already queued for 6.12, 6.6 and 6.1.

Thanks,
Ibrahim Zain <zeroxjacks@gmail.com>
