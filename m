Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797671888;
	b=wCTFwGDHm9vs4Jb8EGTjxKZCFHU6h0dX8BMXxc2ibnJR5GBNTF5baXS2NxbGxrP55JE5
	 t3VygE+89Ytv0CD9+8oUQMaYgKgRmgJHf0Kjz4j/XtQC70T971ufNT1RKwVFAZc5tN2AL
	 CdbftwkEir45TT+EHUsVyHO61YITmIUAYGbpRF/KJ6kq3HcrnGYFtWub/k4HV5owm5DWa
	 Y7CG5XR1BBignp8LEmZlHKunO3EgJkuu4RrVaZrBBKRyNZ0XGEROeW0ojqqEbZuVq6UXw
	 KBts5YWejTvaqeEWk8WXWqkna9GB+u8WLhqeBDTf16I92M0uzEWYZLGy4iY3OPrNFeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797671888;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=j6r4LGtBnfAPSd2XY5QHr1++xzEPqNOsU6VIn897IrI=;
	b=4esIVDLBm/jg3Daxi+JggwCZ/WQLO4EtYGjQT8Ilqt1Z1LAZD3yj/iWVO88C8lOBuk4b
	 Lnhex+zpZ/HkmAJ2amkF/3XKBH35lDB9TDYF//R57bYIfPe+ly6aS+JA+m8TscK3LUtho
	 qpRDbxZtuHyh4HD4CoK/XdC2xTR6H0dC5JqkRpSkmftdiKNV9nhu/LbnMqUwltA6z/kjN
	 gAoD3ucRL2maJOKHDHe4XzZjX2UXfSDqoFXhRNCdzvavnCBNMFKHXDiwfiiOrjY9FfMoW
	 yOPQvgbftVMXRRJsxnAN+42XJ5IyMoDj/qVl+dT/Ka+ID/IYVE5fn4GUB4XInWJQFag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.zgclab.edu.cn;
	spf=pass smtp.mailfrom=mail.zgclab.edu.cn;
	dkim=pass header.d=mail.zgclab.edu.cn header.i=@mail.zgclab.edu.cn header.a=rsa-sha256 header.s=dkim header.b=VMEpxIeE;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A42D1606A332;
	Sat, 19 Dec 2026 09:18:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A42D1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.zgclab.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.zgclab.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.zgclab.edu.cn header.i=@mail.zgclab.edu.cn header.a=rsa-sha256 header.s=dkim header.b=VMEpxIeE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.zgclab.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=j6r4LGtBnfAPSd2XY5QHr1++xzEPqNOsU6
	VIn897IrI=; b=VMEpxIeEO1eyNTvhycYRrvcLTqZ1Lv3AGdmdkKW5P0rrX65RBy
	4FHmxxV0Ziu3la0EUPf+oNTHiKZKqq6asF63+I5tadYcWPTbBMgWBD83kc7Owvp5
	MsbdnpZlFojvKfjKNRbYvRKcX99zyN9mErFt65c6+HzgQgBhnNxpZCV6U=
Received: from [58.206.202.11] (unknown [58.206.202.11])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQAnsr3ESyZr5WQCAA--.6525S2;
	Sat, 19 Dec 2026 17:17:56 +0800 (CST)
From: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-usb@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/2] usb: dwc3: meson: g12a: fix remove() teardown
Date: Sat, 19 Dec 2026 17:17:59 +0800
Message-ID: <179767187900.6360.16732337258896453912@mail.zgclab.edu.cn>
In-Reply-To: <179767017329.10732.17414628640517495332@mail.zgclab.edu.cn>
References: <179767017329.10732.17414628640517495332@mail.zgclab.edu.cn>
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
X-CM-TRANSID:yAQGZQAnsr3ESyZr5WQCAA--.6525S2
X-Coremail-Antispam: 1UD129KBjvdXoWrur1UAw4UCr1fZr4DWFyUWrg_yoWktwb_uF
	yrC397Kw15ZFsIkFySkrnFyrWUGayj9FW7ZF1vqr18tryDZrn8XF48ury3uFW8uFWjkrn8
	GrWjvryFqw4akjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbh8YjsxI4VWkKwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVWUJVW8JwA2z4x0Y4vEx4A2jsIE14v26r4j6F4UM28EF7xvwVC2z2
	80aVCY1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28I
	cVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx
	0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwACI402
	YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_GFWl42xK82
	IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC2
	0s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMI
	IF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF
	0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87
	Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUg_gCUUUUU
X-CM-SenderInfo: pzdqwxbusqjlo62juzldeovvfxof0/1tbiAgQGD2slsS91wwAAsp

Two fixes for missing cleanup and incorrect ordering in
dwc3_meson_g12a_remove():

 1. The OTG ID interrupt is requested with devm_request_threaded_irq() and
    is only released by devres after remove() returns, so it stays live
    while remove() disables the clocks. A pending ID-change interrupt in
    that window reads the glue registers with the clocks off, causing an
    asynchronous external abort. Patch 1 stores the interrupt number and
    frees it with devm_free_irq() before any teardown.

 2. The vbus regulator enabled by probe() is never disabled on removal, so
    VBUS stays powered after unbind. Patch 2 enables vbus only in host
    mode and disables it on removal, which also fixes the peripheral
    (USB_DR_MODE_PERIPHERAL) case where probe() used to enable the
    regulator even though a device port must not drive VBUS.

Patch 1 also removes the race that patch 2's vbus disable would otherwise
have with the OTG ID interrupt thread.

Haoran Wang (2):
  usb: dwc3: meson: g12a: free otg irq before disabling clocks
  usb: dwc3: meson: g12a: disable vbus on removal

 drivers/usb/dwc3/dwc3-meson-g12a.c | 28 +++++++++++++++++++++-------
 1 file changed, 21 insertions(+), 7 deletions(-)

