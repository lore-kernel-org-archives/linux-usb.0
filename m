Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=206.189.79.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797671888;
	b=KmAx6fZwmTvkBESZD2K++MOUnx+l3koIGMhS5VFp8tb2DITSPNzXEQIKO5FW+V/gq1eq
	 bbLLuLtCZODF+7R5PpOTnwj9NQZBM2xINMvqdbEHYSfB9+56NL/fSCywyhaLiSZasKmt0
	 xPMKiw8987nIvbkX74o5ek+OrGYc4ufye5fBFxJdq49uad/0Ddthqh1453Fbb+XRNuDwJ
	 n/qO6Keocqc5MJsHMf50297dJB87VTyrP+JfRLQoCsLD2+NH4UJTDrnoyTfZD0K7yML20
	 X3yDtUpisyIV6vlKuvnmrwuoTKWagiAeYX8Sus1wavly1EAwYNx9Hnv6KfG8t13KA4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797671888;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=PCzHdplGwZWno4QIqYUzn7Kypl5OQ4P7j0Wa5eRtO0I=;
	b=2M6MQUbu4ZQN6veA13wSzu/U1r/nwpMctIGVtl9xi1+Le27at7SVNqvuA/x9qPKfDU7F
	 SHUqZ1pKA3aPmT5vGiGjBnvFGjMgzdE26uQ1SxRiOa6r0VQKOBtFKoSrre+v6wioYvv6M
	 xbsM4HECo+aQmVMNJ4oFpoj6FN98SuIiq8gzm3OzXT9wLZpZEvBrYgACXU/ScuOo86B21
	 AFxZ+vhkNkQ9Glkk1Q4gLCuIhT05OnJtXNHRTMxXNG99mfm2WrFZJBUTQnYWNY2SGql7F
	 +uHJ3LX+p3ghtBlKtB+8JsiXebVwICtkbntWfg1xzJR11o4Eh8M/E5hAse6upbPnHnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.zgclab.edu.cn;
	spf=pass smtp.mailfrom=mail.zgclab.edu.cn;
	dkim=pass header.d=mail.zgclab.edu.cn header.i=@mail.zgclab.edu.cn header.a=rsa-sha256 header.s=dkim header.b=LLS0+ieR;
	arc=none smtp.remote-ip=206.189.79.184
Received: from zg8tmja2lje4os43os4xodqa.icoremail.net (zg8tmja2lje4os43os4xodqa.icoremail.net [206.189.79.184])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5E556606A331;
	Sat, 19 Dec 2026 09:18:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E556606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.zgclab.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.zgclab.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.zgclab.edu.cn header.i=@mail.zgclab.edu.cn header.a=rsa-sha256 header.s=dkim header.b=LLS0+ieR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.zgclab.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=PCzHdplGwZWno4QIqYUzn7Kypl5OQ4P7j0
	Wa5eRtO0I=; b=LLS0+ieRMxJzvlTbr56HoMapJB2ZIf3XfE+WpGPFVyVipAQr7+
	Q2FwVjWlinSQgwfI++LOQqlIJqFsHXwZBxRzTvYWFSpheC+z5fOczHNdhLFtUnrD
	OhJok+YS2CNdqZEYvV8ZqSSCs532YieCn9/THjtDE7OxRmCRebd6AMeB8=
Received: from [58.206.202.11] (unknown [58.206.202.11])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQAnsr3ESyZr5WQCAA--.6525S3;
	Sat, 19 Dec 2026 17:17:57 +0800 (CST)
From: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-usb@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4 1/2] usb: dwc3: meson: g12a: free otg irq before disabling clocks
Date: Sat, 19 Dec 2026 17:17:59 +0800
Message-ID: <179767187924.6360.2749675307906188842@mail.zgclab.edu.cn>
In-Reply-To: <179767187900.6360.16732337258896453912@mail.zgclab.edu.cn>
References: <179767187900.6360.16732337258896453912@mail.zgclab.edu.cn>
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
X-CM-TRANSID:yAQGZQAnsr3ESyZr5WQCAA--.6525S3
X-Coremail-Antispam: 1UD129KBjvJXoW7WF45Wr1DXryDKr1rZw1fZwb_yoW8uF48p3
	yUGa9YkrWqvr4Sg3WxCa1UCayfJan3Gry8Ja4xKw1DGw1ayFW5tryxGa45JFs8CFZakanY
	yrWFyw1ru398AaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUQSb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_JFI_Gr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4j6F4UM28EF7xvwVC2z280aVCY
	1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2
	xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2
	jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwACI402YVCY1x
	02628vn2kIc2xKxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_GFWl42xK82IYc2Ij
	64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x
	8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE
	2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42
	xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF
	7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUyBMNDUUUU
X-CM-SenderInfo: pzdqwxbusqjlo62juzldeovvfxof0/1tbiAQEGD2slr-515wAAsE

The OTG ID interrupt handler reads the glue registers and must not run
after remove() disables the clocks. As a devm-managed interrupt it stays
enabled through the teardown, so free it first with devm_free_irq().

Fixes: f90db10779ad ("usb: dwc3: meson-g12a: Add support for IRQ based OTG switching")
Signed-off-by: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
---
Changes in v4:
- Point the Fixes: trailer at f90db10779ad ("usb: dwc3: meson-g12a: Add
  support for IRQ based OTG switching"), the commit that added the IRQ
  handler, instead of the original glue commit (Sashiko AI review).
Changes in v3:
- New patch. Fixes the OTG ID interrupt handler racing with remove(): it
  stays enabled until devres cleanup runs after remove() returns, so it
  outlives the clock and PHY teardown and would also race with the vbus
  disable added in patch 2. Free it before any teardown (Sashiko AI
  review).

 drivers/usb/dwc3/dwc3-meson-g12a.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/usb/dwc3/dwc3-meson-g12a.c b/drivers/usb/dwc3/dwc3-meson-g12a.c
index ca07e813fd64..b30c3478e82c 100644
--- a/drivers/usb/dwc3/dwc3-meson-g12a.c
+++ b/drivers/usb/dwc3/dwc3-meson-g12a.c
@@ -255,6 +255,7 @@ struct dwc3_meson_g12a {
 	struct phy		*phys[PHY_COUNT];
 	enum usb_dr_mode	otg_mode;
 	enum phy_mode		otg_phy_mode;
+	int			irq;
 	unsigned int		usb2_ports;
 	unsigned int		usb3_ports;
 	struct regulator	*vbus;
@@ -596,6 +597,8 @@ static int dwc3_meson_g12a_otg_init(struct platform_device *pdev,
 						IRQF_ONESHOT, pdev->name, priv);
 		if (ret)
 			return ret;
+
+		priv->irq = irq;
 	}
 
 	/* Setup OTG mode corresponding to the ID pin */
@@ -835,6 +838,14 @@ static void dwc3_meson_g12a_remove(struct platform_device *pdev)
 	struct device *dev = &pdev->dev;
 	int i;
 
+	/*
+	 * The OTG ID irq handler reads the glue registers and touches the
+	 * PHYs, so free it before disabling the clocks and tearing down the
+	 * PHYs.
+	 */
+	if (priv->irq > 0)
+		devm_free_irq(dev, priv->irq, priv);
+
 	usb_role_switch_unregister(priv->role_switch);
 
 	put_device(priv->switch_desc.udc);

