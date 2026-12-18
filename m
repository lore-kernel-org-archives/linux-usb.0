Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578853;
	b=m3VseridNzyr2P+/cTzz/Xl5q8ssz0Y8jOLLncEx1m4O3UaPMIsdqplPfLULDX2n5lji
	 FuXLXukdjCxQ4AJLxK704O+CNmO/p4rc3fNcnXrs1tQDM2ZL/iTYZdiPeDZz3EdA9Uyfb
	 cHOmnsDy6Va/uOjz1M1gfL7aeO/+r8WTU4OGRfUTN7Orko5XEYA23EvSRzw2SMB2hqRGt
	 PC5o4EnGstQs23mc1M9XjwxCzFfCKXDJ9LhGqDTpvxgoLwGoLewDY4MW5jwbCeKNX3QfJ
	 C8YuGQuuiFJJFcKwNfNrwl0rbOlBSvzPZwsJ2wbniEJiQVLwPcsKexJF4/Q3VYSR2fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=k0r8wOy/5FrAc20wkbneEbtqh9yc62/kvHBnWTgif6I=;
	b=UCOUBSU/MIiagrJU4u9sD4Er3V+LrE5GjFyQ54KmaTQ/b1qaZTBj0vv+PDKGlzfg9wqj
	 kxvp+n3HokmuMBCPMuip4Ncb1GU4zU3ACCcX59B3u26lx3HdiJubMLacMtkcSSrrDzFsO
	 81VxlPxtLrmqtjuNH77bSSXKqFkEvM7+KCLcvB2XO8lAPSsuhSRAsjlp63+OO/dmBMPvf
	 r6AwVCe5UV7dr6YQ1gYUi1L6Gu+5cmUG7k03BlPVVmYdllZTRNakaWniLfta4sFw9MHJ/
	 WWfGWjKWy118BfVu1Klamc7cWCA4FZjW0LHtAc4ENHSg1Sdpm861J1zWnYeOcoOaEDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Q2So6MEk;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A203606A683
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 07:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A203606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=Q2So6MEk
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b8eab3b6b5so1606775a91.0
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 23:27:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797578852; x=1798183652; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k0r8wOy/5FrAc20wkbneEbtqh9yc62/kvHBnWTgif6I=;
        b=Q2So6MEkvDrnsdGgu00JU96QpH7hIpQpO+I0ZoAjUPBqiquAPNBOvQIWi/rf0RoUj/
         b/84nRoatipxLicghR7WgqzOZc/UZYu+xLRIvcdJlop5xDiGjepcmQBNdF5Xkobf70Ur
         RvWKxYvuXcdM2KG503K4dflEjbeH9+xuZh98d/oAXoWSA3qp6iRjrIQeTzfjEwy6S+eS
         L/aqDlB+wQSDLE2CWe4OQ2p+7nTBwvWgVpRE4MNT45Mk3wch+zRBtrkBXhxqFGj7ljxO
         E4XqsfHi83ijgoX7M25+AGoSjtjVvIdug8o+DYtOeXasCGopjWDftVyAxG7HdX0ETLwl
         Kypw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578852; x=1798183652;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k0r8wOy/5FrAc20wkbneEbtqh9yc62/kvHBnWTgif6I=;
        b=z8Ifuz8w06zlEYvjL5tN4wlWy4BnaEzPQGLwMZPBpm2xsNWlIErvQuAObyGKd3ebZX
         C24QSkjDNoAVbOEqtAsMMKdYRmYZb05gIWksdTZMcuj/aTX8vIoc8GY361rkxbz/NRSE
         WWwIuMBlUFfSeUVquj/lu6ZzOlEr0GUjdOUuUOuB5Ws/q7AgQeIqrK2emq42vjpDQE/a
         waR96CwrWoDWHFsEXwNUpK8OUe4mZnNb1LNR5isvDmI/TvtX/Q/SJuXiDEHIec8R7d3Y
         aSha6JJeQYMqDCdCLHg0Od91uTzV2L+HncLweASI4k665mGnanIx+FooAojGYZbwPilE
         dcpA==
X-Gm-Message-State: AB4q+uGwC62gf+UwUo+DXy2ZAUTDEKifFP3czHz/1UY4kn8DWvN7SdGd
	hAlQms7xAtWbkQ05yAH0/1Rg0A9uUwmQSCdiCYzAtkWKIpLi36Yjuo310ygGnySkDl0=
X-Gm-Gg: AZFdTZcL5MtiYzITIMRSfOaa0I2v1pTdiq4WH1ob0g7bwAyggPcqkqF9MoTYwOqG4MA
	OeMt41iYgC/FXm0wJbJRY2b1jOBopzSfkTHTQdC/5ouSYg0ejv0BIYIUqLGJVkp+9wj7IYYPb11
	iWxs8MsqOdk5oBsAVq0+CRGInb4R9wDHkjBOCASt+pnFY3rzs8/JJOBKKCw3+WSLFTm4SoBqU3q
	EykDO4gr9jiidZ6W1npq+Jjo0c+tyYuFrpjQSo7WNebNLM752cAsPKYxdUldLS3Ix9h1Gf9SavV
	lZM0WlbB5r1+yJOUse3gk3e+jWpEpCGqe8MS9QYss2SQSLx6ZWp3jIDSpXlOfTUbIU2pdo7/l7t
	tdu3LFvYritl/+VpM9sryTKKC/gymJZPNs5c/gttwrrYFTSNSzfRXHEdw9u0IyBIspV6dzYY77a
	Z8q+Syyq3xAoJMwQgnT1qJLmBSKvIXyU7doGa7daAMJU0X6kRTHonyEAjRE+4qJgSsuj+1XhcCa
	Rn93fRWT3VieJeHScPcbElr1B4YuA82rLL2Fdtlri+mh38jckZOXwx79AnaMWcxp0TvV5si4UBO
	P9imOkwNwaP2OStkReYaU3PYjVnKDBKuE9ZrL4ONFcSvgx4+ILShDkO89I2WUWcfJEYGx/1HCUY
	13Nx/z4xxBuzxsUPjJRgCf92cO/MgXGEjjxt0W4AssmN66GEQsjenzhyg
X-Received: by 2002:a17:90b:3904:b0:3ab:c80:9370 with SMTP id 98e67ed59e1d1-3b96fe3a22emr3296043a91.20.1797578852473;
        Thu, 17 Dec 2026 23:27:32 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98db76246sm1066809a91.4.2026.12.17.23.27.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:27:32 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org
Subject: [PATCH] usb: gadget: f_ncm: use hrtimer_start() to restart TX timer
Date: Fri, 18 Dec 2026 07:27:31 +0000
Message-ID: <20261218072731.3477427-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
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

ncm_tx_timeout() invokes ndo_start_xmit(NULL, netdev) without holding
u_ether's locks. eth_start_xmit() checks list_empty(&dev->tx_reqs) under
dev->req_lock and returns NETDEV_TX_BUSY when the freelist is empty. Before
ncm_tx_timeout() reaches hrtimer_forward_now(), a request can complete and
another CPU can enter dev->wrap() (ncm_wrap_ntb()) under dev->lock and arm
ncm->task_timer via hrtimer_start().

Calling hrtimer_forward_now() on an already-queued timer triggers
WARN_ON(timer->is_queued) in hrtimer_forward().

Rearm ncm->task_timer with hrtimer_start(data, TX_TIMEOUT_NSECS,
HRTIMER_MODE_REL_SOFT), matching hrtimer_setup() and ncm_wrap_ntb(), and
return HRTIMER_NORESTART instead. __run_hrtimer() drops cpu_base->lock
before calling the callback and permits concurrent hrtimer_start(), which
serializes on cpu_base->lock and safely updates an already-queued timer.

Fixes: 78585f90feb3 ("usb: gadget: f_ncm: restart the TX timer if the TX freelist is empty")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
Notes:
- Target tree: gregkh/usb.git usb-linus (currently at v7.4-rc7,
  base-commit below).
- Runtime testing: tested this identical diff on an NPCM7xx (ARMv7) board
  running v7.4-rc7 using a configfs f_ncm gadget bound to dummy_hcd
  (high-speed, 480 Mbps). Held bulk IN unread over usbfs and sent
  1400-byte raw Ethernet frames from the gadget netdev (181 accepted, 319
  busy) to exhaust dev->tx_reqs, held 80 ms, then drained 114 bulk-IN
  transfers (538,128 bytes) while concurrently sending 200 more frames.
  Kprobes recorded 492 ncm_tx_timeout() entries and 395 hits on the
  NETDEV_TX_BUSY branch calling hrtimer_start_range_ns() with 300000 ns
  and mode 5 (HRTIMER_MODE_REL_SOFT), with no WARN_ON or kernel warnings.
- Downstream testing: the identical 3-line change also ran on downstream
  Linux 5.15 and 6.12 gadgets after hitting
  WARN_ON(timer->state & HRTIMER_STATE_ENQUEUED) under TX stress on 6.12
  (renamed to timer->is_queued on v7.4).
- Not exercised: a deterministic injected race where ncm_wrap_ntb() arms
  ncm->task_timer on another CPU strictly between ndo_start_xmit()
  returning NETDEV_TX_BUSY and hrtimer_start().
- Build testing: compiled drivers/usb/gadget/function/f_ncm.o on v7.4-rc7
  with ARCH=i386 W=1 KCFLAGS="-Werror" under both CONFIG_PM=y and
  CONFIG_PM=n (0 warnings), and cross-compiled/booted for ARMv7 (NPCM7xx,
  GCC 15.1.0, CONFIG_PREEMPT_VOLUNTARY=y) on v7.4-rc7 with 0 warnings in
  touched files. Not compiled for ARCH=x86_64 or ARCH=arm64.
- Tool-assisted preparation: Gemini assisted in porting the downstream fix
  onto v7.4-rc7, drafting the commit message, and running checkpatch.pl,
  compile checks, and the v7.4-rc7 dummy_hcd verification script.

 drivers/usb/gadget/function/f_ncm.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/gadget/function/f_ncm.c b/drivers/usb/gadget/function/f_ncm.c
index 5b28b871b0f3..68600bc5b0fd 100644
--- a/drivers/usb/gadget/function/f_ncm.c
+++ b/drivers/usb/gadget/function/f_ncm.c
@@ -1160,10 +1160,9 @@ static enum hrtimer_restart ncm_tx_timeout(struct hrtimer *data)
 		 * This will call directly into u_ether's eth_start_xmit()
 		 */
 		ret = netdev->netdev_ops->ndo_start_xmit(NULL, netdev);
-		if (ret == NETDEV_TX_BUSY) {
-			hrtimer_forward_now(data, TX_TIMEOUT_NSECS);
-			return HRTIMER_RESTART;
-		}
+		if (ret == NETDEV_TX_BUSY)
+			hrtimer_start(data, TX_TIMEOUT_NSECS,
+				      HRTIMER_MODE_REL_SOFT);
 	}
 	return HRTIMER_NORESTART;
 }

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

