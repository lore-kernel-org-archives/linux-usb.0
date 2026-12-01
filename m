Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130975;
	b=GqHFuxF/RnM9fYJ7vSl1BmQgTuuIYcp9frxDq1+V3YBnZMoCZJnhEo4tOpXqIxzqhCWQ
	 vSGG6l9H8M9aDMLu/n0KcDhNjkIw+1ytuyxRHS9W+rlUIwbqPVaQiv74JdbGYBa2x66n6
	 /53spokSOdex2IV3dBXyllIx5c9dnHSIpd7WiSTh8Z+L9oV0bAed9VsnafdSLBQ0WIFC1
	 paIfPGZ19Oa2GTUZX9BRq+FN+2ofqZQJjLhBYVFT4qzsi0HUZhKivmWZa0d09vAtEC6Kx
	 OD+oRrOifvbSDlngHMJWoVN3g38Sd0jc3n9ByiNW0/oqOKSehEYi3WaOPl25fy8CxBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130975;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=IAS6kWqOPghx70oR0+R5/5O3ZzyKdbTAzi7H1QXmvTU=;
	b=0cXPc+zXuH1xl3YeNIKC+JwkPPrnBdtVv+JSizvJ70r61T2Y6BSf1GboLl9biQ3DYyfs
	 4c+WZLp+aVabnPhbIlw6TZL7t/zGV9xdKv2Tu/+G/ubi7LsfeMjDgZsHx2BgkbYRnKQgy
	 wqkOfq2bXGJpAat5N0s2SZ7XgVe9Lz2b09nk/+TTiUREiL+5tXLOzqPOUduSbbI71cKmw
	 p7QbUgIK87fWYW7S3lF1mG+oBcsB+kshnJMEZ1RTBqFXEUEse7AOPN7xR5vYfBcwyxVXm
	 5OWu3PkSNuCQ9DALFyKjLvGoPyUaFA5xQbucQc3KJ3yox7xrVu+VqW0n3Xt0xeOzTjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BMwSTJEk;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA76F606A32A
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 13:16:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA76F606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BMwSTJEk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=IA
	S6kWqOPghx70oR0+R5/5O3ZzyKdbTAzi7H1QXmvTU=; b=BMwSTJEklA1dfRgomI
	2Xgew8k29ezmvjTPMss4UWAfZYdPq7boqdqccaDi6iZtqsGLGVP90eM5vKWZJfmp
	g3GUnwes83SJFvxDPpvgr2b9GFSDovjB7pWxHm7ZhjfHZjDCM/0rtGOWPf0xr0qN
	PtnfYmTivx6NBgFmRGyN1s5p4=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgC33z5ayA5rXTmJJQ--.10181S2;
	Tue, 01 Dec 2026 21:15:08 +0800 (CST)
From: Wanhui Fu <fuwh1120@163.com>
To: nkapron@google.com,
	gregkh@linuxfoundation.org,
	johan@kernel.org,
	u.kleine-koenig@baylibre.com,
	balbi@ti.com
Cc: linux-usb@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Wanhui Fu <fuwh1120@163.com>
Subject: [PATCH 0/3] usb: gadget: fsl_udc: Fix resource management
Date: Tue,  1 Dec 2026 21:14:58 +0800
Message-Id: <20261201131501.3418743-1-fuwh1120@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:PigvCgC33z5ayA5rXTmJJQ--.10181S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrZFWxJrykJw1Utw45JFyxXwb_yoWfKFg_ua
	yFgFy7Wr13Jasa9Fy2ka1fAFW8WF4UJ34DGF1DKrWSkFWxtF15XF1vkrWavr43Za1DArn5
	Cws7Aw4fuw1xAjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7xREHq2JUUUUU==
X-CM-SenderInfo: xixzxiqrsqqiywtou0bp/xtbC7RynR2sOyFyhsQAA3w

This series reworks resource cleanup during probe and removal in the
Freescale USB2 gadget driver.

The cleanup review also found that an error path in struct_udc_setup()
frees coherent DMA memory with kfree(). Patch 1 handles this separately.

Patch 1 fixes the DMA queue head cleanup in struct_udc_setup().
Patch 2 fixes the gadget lifetime and resource leaks on probe failure.
Patch 3 moves IRQ registration after resource allocation and before the
queue head address is written to the controller.

Compile-test passed.

Wanhui Fu (3):
  usb: gadget: fsl_udc: Fix incorrect freeing of DMA queue heads
  usb: gadget: fsl_udc: Fix gadget lifetime and probe resource leaks
  usb: gadget: fsl_udc: Register IRQ after allocating controller
    resources

 drivers/usb/gadget/udc/fsl_udc_core.c | 99 ++++++++++++++++-----------
 1 file changed, 58 insertions(+), 41 deletions(-)


base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
-- 
2.25.1

