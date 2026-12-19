Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.101.248.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797670186;
	b=XbxQLH7XOQ0q/vqpM3bWFIe/ipDwqpE4TccnWY8nFzDzsCIWAk2cuTi3f5LQccBzWD87
	 Ng74gXWc8AifQOzJdDlxW46ND33dJkGEKdgmUtj8iQWth0X0fXDJZCCnG8xLf4dhZTnRu
	 9qn5HWoRY3U1WqeM6xFr7iqFbjALw4omsdHEPJY3P9pS4Bpj5wlg7tUoP9fJAeQjuaNFH
	 VDXnBeEUH3AghDdwa3LFPVk3zopB4K250ZKqeRtgIW59gXm+oasUsXowXh5h9g3bjOFZX
	 lfVLIzJxPXAKF/I2TgKOUn4fOvfXkc1gocTEVP2Oy0fGaRTH0ziLoKUdoIJ6wCzvhzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797670186;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=zrx0L4GDyRt/3jGCKoicfACTn6gC44x5FVG+nWJOjgM=;
	b=JEsSfL9iqDwOXhjd1xqp0nuNSRP6WHb+D0QQoNQuHGOornasIT/Ko0YhpZpDOPbm8/qr
	 hAOsRcZwJmCYoB4HwvoYx9AUqE0TWx/6skQSNRboBfUZryV1RQ37oFCK0siYZt6kc3vzH
	 XbRetKACN4Oxl1zuHTACfnpoTAJgPEW3qzj9g0YW+BruJp6NiZrpaWhxzxK2wbsy2mbNb
	 NW4K7/UEzTTJC1WJI3234WIOVxwzafsXs+lKwdR162kGwLVgqXYYsfLRuNohrdHB6Zs33
	 YDdUXmUwUpOxVv6C2b9AOExrCyAl/XcpBpXOiiOIhPsaZusXoToJfsBOshYUkYrHWvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.zgclab.edu.cn;
	spf=pass smtp.mailfrom=mail.zgclab.edu.cn;
	dkim=pass header.d=mail.zgclab.edu.cn header.i=@mail.zgclab.edu.cn header.a=rsa-sha256 header.s=dkim header.b=UNWswmAX;
	arc=none smtp.remote-ip=46.101.248.176
Received: from zg8tndyumtaxlji0oc4xnzya.icoremail.net (zg8tndyumtaxlji0oc4xnzya.icoremail.net [46.101.248.176])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 804D7606A682;
	Sat, 19 Dec 2026 08:49:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 804D7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.zgclab.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.zgclab.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.zgclab.edu.cn header.i=@mail.zgclab.edu.cn header.a=rsa-sha256 header.s=dkim header.b=UNWswmAX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.zgclab.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zrx0L4GDyRt/3jGCKoicfACTn6gC44x5FVG+nWJOjgM=; b=UNWswmAXKjaS+
	mYLdsSP+AQ217EBWHrpA4xm9WxiK9Ya+JzZjkMp4GCqZL7Jf6e/D6DfGsg5ZD+RB
	OGQ5k2ZRK9/VeVfddxuyUCBCQZHFtc8IOIoMx+F4g0JpTjS0jYhyaxGV6EfdBysk
	0d7oXiivesBMBHBKJ6yGxEu4RUCaG4=
Received: from [58.206.202.11] (unknown [58.206.202.11])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQAHkr0bRSZrGkkCAA--.6170S2;
	Sat, 19 Dec 2026 16:49:31 +0800 (CST)
From: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-usb@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/2] usb: dwc3: meson: g12a: fix remove() teardown
Date: Sat, 19 Dec 2026 16:49:33 +0800
Message-ID: <179767017329.10732.17414628640517495332@mail.zgclab.edu.cn>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:yAQGZQAHkr0bRSZrGkkCAA--.6170S2
X-Coremail-Antispam: 1UD129KBjvJXoW7urW5Cr4UZFW5Kr18GF4rXwb_yoW8Jw1Dpr
	W3XFsYka1DXFyIvay3ZF40yF1rJrs5JayfAFy2g34UCw15tF1jqryxGFWYvFWfKrWfJa1j
	qr4rJa43urykZaUanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBqb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17Mc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lFIxG
	xcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6r43MxAIw2
	8IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4l
	x2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrw
	CI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI
	42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z2
	80aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU5dgA3UUUUU==
X-CM-SenderInfo: pzdqwxbusqjlo62juzldeovvfxof0/1tbiAQEGD2slr-5vgAABs4

Two fixes for missing cleanup and incorrect ordering in
dwc3_meson_g12a_remove():

 1. The OTG ID interrupt is requested with devm_request_threaded_irq() and
    is only released by devres after remove() returns, so it stays live
    while remove() disables the clocks. A pending ID-change interrupt in
    that window reads the glue registers with the clocks off, causing an
    asynchronous external abort. Patch 1 stores the interrupt number and
    frees it with devm_free_irq() before any teardown.

 2. The vbus regulator enabled by probe() is never disabled on removal:
    pm_runtime_disable() and pm_runtime_set_suspended() short-circuit the
    suspend callback that would have done it, so VBUS stays powered after
    unbind. Patch 2 enables vbus only in host mode and disables it on
    removal, which also fixes the peripheral (USB_DR_MODE_PERIPHERAL)
    case where probe() used to enable the regulator even though a device
    port must not drive VBUS.

Patch 1 also removes the race that patch 2's vbus disable would otherwise
have with the OTG ID interrupt thread.

Haoran Wang (2):
  usb: dwc3: meson: g12a: free otg irq before disabling clocks
  usb: dwc3: meson: g12a: disable vbus on removal

 drivers/usb/dwc3/dwc3-meson-g12a.c | 28 +++++++++++++++++++++-------
 1 file changed, 21 insertions(+), 7 deletions(-)

