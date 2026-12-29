Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510320;
	b=rGwLlW3cRj8CRacjK7owlPDhYXFX413xI48ELZLPRkLp80hZ/mGu70rOY7PXX1Uh9toe
	 bQ4TwuHoOhstYahuV+A77idleJjgK9wUAol8R5So581gclyWcNO2HuV+/wra5eUS+YtUu
	 WuJW99zxzxEYDf3ZSCif0O4hA/M/YjHi/oXq5CThGNnfLGCDOoS//VDZptW9nQ35MNuL7
	 20Y3fU3N1fh3PTUxbTuZ+VLFQRIWZOCRvc8RdLKGMW9SsEVp0w2/rs1niK2viDEh9GjTG
	 XIO7zsYLcbkCmY9s2EYpPVeifWmrFsPTTIyWs64lVY4tmYh5dTZtbB4RhN24GOP98DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=B2e/pj8lk521/LlkjeJRt7ghS/3vRCx+OILQm5i9R+4=;
	b=HCvsuyudhtj8f5pVSrBLdnxtUj4BA6KsCNLYkGfk+g4lfBFvuw2S0jXijPnjozQKfiY6
	 ORz6JWRnDaZk2sBN+6sEZqvoPytzO9Or/mgLFUnyPWgsYNtys2z7oMOYhFFqLspTvoAZf
	 mGd14+MMPELAX+CDFu3EGsn2w0NU1ttKPTuPulGRXHAnssyBgsGyfkWmp9e1SICboaJH6
	 MRd0Y0IeqUd8wc7mx4XAkQU49xcbkU4myHFzpD/A24zp+8a9KoGpQfo3ax14WRei15yvK
	 0z9Ifut/lqri22O7cLz7W4ZQQ4zmGiSny8fpjGR5QmvbdcT3MIgIrHNpnJ5H7z9ncqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OOiEf7vR;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A47C606A31F
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 02:12:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A47C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OOiEf7vR
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f7656669f6so33369915ad.3
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 18:12:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798510320; x=1799115120; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B2e/pj8lk521/LlkjeJRt7ghS/3vRCx+OILQm5i9R+4=;
        b=OOiEf7vRwbYih+I+jEDSn5XsiJ4R+tv8GwgA62yBuJZlL6OWQsgjYDAGoxDJHyqHWT
         WluQ9QC50nDrBhYG2WxuWzmyUzPlYlyEA3ELMGI303GNVDrV+pLvUoxwmwshey46M+c3
         ECWNXgkzXFwR3TTn4qjhrwUPtrYIhM5ur5vK3gPWaZUwcknutEhuXS3EZFTS4SreTcUj
         Zu5hiHCEDE9Vh7W2FKA+OJm1OJ2xAX6+UyTzEZ4wznzNT3lEX3QAyayxoABRj331cQeB
         HZo8vHQO/86V6j69WOR3m9Ijrwp0z9riWY5Y8HAZP1lFiXApRnxx7m7dTgge+ySpbnB6
         PT6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798510320; x=1799115120;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B2e/pj8lk521/LlkjeJRt7ghS/3vRCx+OILQm5i9R+4=;
        b=y7Z+ZxANbA1+nOnjiQT/W1mA55HGW7p2VyzwaDoMDTsEZPe0dV0Go0vfx1F2/ZG1OM
         F+5IYP39V9rMjvfTeppl/ZCDq5250ne/S/etfW/53iziue4MOUIaUqSdoJqHIkgYngP6
         pPUfDxrHXa3KBfTEk7YaAMIGzMKx58P17aQUOqtbYb5lhCUB6uiIdyCSV7c3pp1aN6pm
         VW1AwRWiYGksvlCe9pSEBl4H3Ktx/rdycXJek+INVg5QTotI18tr9hXTmEUxn9SYLn2H
         gmzFZt7Kp6nLhVkZNqS99mG21dE2JJ1jKAbo+2pEPLz3R0LMxaGOEUXIZqcXKfFjvBGg
         gL3A==
X-Gm-Message-State: AB4q+uFrI8rmAQgL+O+VCoU2v4kC74Uy1OBfSTBxudARPo6S7lKCXX1d
	7ZjMycgyO+o+lx648nODvuedZk9wVq1GgsfgDuXwE4HpHGr+CDlwpI03IRBhjLE/kX82
X-Gm-Gg: AZFdTZdgTg9fYGuVVv1yN8ixW5PyK2h7eSZL3YIhzVh+IAByI8fRwx5AD4ugXoaWd2J
	wUrl/NOuig1rWhQufcz/rJRUNEocsZ+iyqTjyrzycKTzuZSHMxWLqg4xUShp/wIo29mdrakC5GU
	CxTEsT+/h1As5StWpzmzVMupI5EvTfSrPcL9NCoKOB4cBsqQmJIXom0+WFyo+j1GGycNzjOHgm8
	7a1PmU4gKVoNpkEce0FEC+qIMy/i+shTKLoP0sfUOdYPasikecKX/IvNS8HIMMQJtRmjd0qPAdV
	g6kWnR3P6GWB8ENm7a+qsHjJYUYdv/Jhp1hSO1TQVFdsZ+dYGrMPmTe9QRLVCNukkQFEni9jjW0
	bNL46T/rA1PTvjDiCz4LWz3nsHWCnK/RZ/9g22ca6R8VXCq4wNLstvyurlnEghxKcIProSbZsc0
	qs9lH6KiD+VgReg08zYUWDJ1l4NNO8C3uiuPaW43h8uuwZ1lb++COXjTRmr3rodWe+oK0ZkMa4t
	p7Gm6axWO+seXY+oSzsJY3kcALFqkJ48GHnoiUfiFh+RkIObIhh8zQjjKO5ENOeTDo2J8V97r2u
	3fUa7GhniixCJ2Me4VzaamuKxE5z2qxmbfslbPnsnD3x7/8s/vZhTzeu8x0j1roF/22bUGHfY/6
	+kEs8wY8AFBrreS7f4q/9C7jvDLaWzWzkwnitR15NGnYVaxU=
X-Received: by 2002:a17:903:2b0b:b0:2f7:5a2b:1412 with SMTP id d9443c01a7336-2f7721104e1mr166091625ad.1.1798510319616;
        Mon, 28 Dec 2026 18:11:59 -0800 (PST)
Received: from codespaces-14eeeb.x5gaokixv0mufkyoda4j2zltif.xx.internal.cloudapp.net ([4.155.74.50])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f84fadcdeesm4302195ad.71.2026.12.28.18.11.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 18:11:59 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: linux-usb@vger.kernel.org
Cc: nkapron@google.com,
	gregkh@linuxfoundation.org
Subject: [PATCH v11 0/2] usb: gadget: f_printer: stop the soft reset racing a write
Date: Tue, 29 Dec 2026 02:11:56 +0000
Message-ID: <20261229021158.1243-1-zeroxjacks@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <179841219812.1023.10450969136779101254@gmail.com>
References: <179841219812.1023.10450969136779101254@gmail.com>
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
Content-Transfer-Encoding: 8bit

These two patches close the write-side window in the printer soft-reset race I
described on 7 December [1]. I am posting the runs with them, because the series
currently in front of you, v10, does not close that window: the same harness
corrupts the request lists on v10 in three runs out of three.

THE WINDOW

printer_write() takes a request off tx_reqs, links it onto tx_reqs_active, drops
dev->lock and calls usb_ep_queue(). printer_soft_reset() runs from the control
request context and drains tx_reqs_active back into tx_reqs. A reset that lands
between the unlock and the queue moves a request to the free list while the write
is still about to queue it, and the next writer takes the same request off that
list. In v10 the queue is at f_printer.c:822 and the drain at 1190, and the reset
holds dev->lock_reset but not dev->lock, so the two still meet.

THE RUNS

7.4.0, x86_64, CONFIG_DEBUG_LIST, KASAN, PROVE_LOCKING, printer gadget on
dummy_hcd, one process writing /dev/g_printer0 and one sending the IEEE 1284.4
SOFT_RESET class request through usbfs, 150 s cap, same initramfs for every run.

base a79543c10b20 (f_printer.c identical to v7.4):
 1  list_add corruption 8.59 s, writer stopped at 1,024 writes, 109,000 resets, wedged
 2  corruption, 2,048 writes, 100,000 resets, wedged
 3  list_del corruption 8.36 s, wedged
v10 08b0d65e0:
 1  list_del corruption 25.68 s, list_add double add 25.81 s, 1,839,104 writes, 200,000 resets, finished
 2  list_add corruption 21.19 s, 1,906,688 writes, 200,000 resets, finished
 3  wedged at 83,000 resets, 765,952 writes
v11 (this series):
 1  clean, 1,878,016 writes, 200,000 resets
 2  clean, 1,903,616 writes, 200,000 resets
 3  clean, 1,927,168 writes, 200,000 resets

"clean" means no list_add, list_del or KASAN report in the log, and a normal
poweroff at the end of the run.

WHAT THESE PATCHES CHANGE

1/2 keeps the request on no list while the UDC owns it. tx_reqs_active is
replaced by a tx_in_flight count, raised under dev->lock before the queue and
lowered by tx_complete(), which is now the only thing that returns the request to
tx_reqs. fsync() waits on the count instead of on an empty active list, and the
queue failure path uses list_add() rather than list_move(), because the request is
not on a list at that point.

2/2 removes the tx_reqs_active drain from printer_soft_reset(). There is nothing
to drain once a queued request is on no list, and usb_ep_disable() completes every
outstanding request with -ESHUTDOWN, which puts each one back on tx_reqs through
tx_complete(). A write that reaches usb_ep_queue() while the endpoint is disabled
gets -ESHUTDOWN and returns its request to the free list.

WHAT IS NOT PROVEN

Three clean runs are regression evidence for this harness, not proof that the
interleaving is gone: a rarer window would need longer runs or fault injection to
find. I did not count how often the -ESHUTDOWN path is taken during the reset
window, so "clean" means no corruption, not "the error path was never exercised".
The receive side still drains rx_reqs_active in printer_soft_reset(); it is the
same class of problem and a separate report.

[1] https://lore.kernel.org/all/179663633779.1169.4044301468421337171@gmail.com/
