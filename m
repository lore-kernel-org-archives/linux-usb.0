Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=132.226.202.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797670185;
	b=1zZANQRx8KGnkqOEQFmkqTEmKMccyH5pSV4yiR1sNhxMba7YWD4pYLv5Ug7avxuvqPtk
	 f2CS+CmjKBIeYQ1z3IR/vJ5HHtiY7OaPLfUuIpPFXe7erX9KRSHcHRn9BxKY6z6iaU1Jd
	 1mnDxFjhxZ9jfHr3J26DcHZyp+sS9/Avo4yfliknEz2xIVQtV7NFXstQXetxNIM6/L3ED
	 Nmmpi7U2y1ivwJZUGJpBgaDeAOAz6gzt2ZwYMbVBgO4RrRmEse50wLnIyHmJPhcZa8IpB
	 Ype2+ngeU1Pq42x/3PYllyOYqwQO8388kVBgkGwOzoL2s9dxRb4e+eXQ51QT1ZWpOMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797670185;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=lZ9LjDBC34TqF77TB+xNytz3zE3pYMd6qXnoZODmepE=;
	b=epyr5CftQD/Mbks7I4JukA6f6vm6BGdn97EpeF5mEJ23jA0r7z4bTfBP9g+COo8pp6Jn
	 6+t6yyk8BH09esC2b1517QIp61OA+L7MVqw+zJ1+u4uMJWraH5As/bVJtPuzNBkqW18jv
	 XSEWph8WmN7cLuCwBW5nMWWaDD6rHdLpa97JSE2peAX79HDrfP8JbhmZRe4u2G8oAl913
	 s3SJzT4IeEEWsnBC5SaOIWA3TsgFLzmn80gTJZ9TcCzBCJIs4BaLH74Mfbzx84/I4eru3
	 ouxMXuuHIJ+y5xCFe5Q91pbFS8iao70RaReTPzlur3aj5QDIg4VeA87jAna6TrIuDFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.zgclab.edu.cn;
	spf=pass smtp.mailfrom=mail.zgclab.edu.cn;
	dkim=pass header.d=mail.zgclab.edu.cn header.i=@mail.zgclab.edu.cn header.a=rsa-sha256 header.s=dkim header.b=bO6mttgv;
	arc=none smtp.remote-ip=132.226.202.154
Received: from fraori-sdnproxy-3.icoremail.net (fraori-sdnproxy-3.icoremail.net [132.226.202.154])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E2B83606A32F;
	Sat, 19 Dec 2026 08:49:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2B83606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.zgclab.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.zgclab.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.zgclab.edu.cn header.i=@mail.zgclab.edu.cn header.a=rsa-sha256 header.s=dkim header.b=bO6mttgv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.zgclab.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	Content-Transfer-Encoding; bh=lZ9LjDBC34TqF77TB+xNytz3zE3pYMd6qX
	noZODmepE=; b=bO6mttgv2Zx7ItLEHENBT9ccCS5PM37WcvLsTdv29TXCElcbo9
	RYCwqtL/zWEdL4oUHbuWL4ZIQAG7WegVHkJhyo59mIB9cOC9f2jsrUZQ8gh/GsNd
	rd2utc9izA//9m83JQdYaOqzeMkI21+EiGdFx3fhsow8dZainXEEiKuJ4=
Received: from [58.206.202.11] (unknown [58.206.202.11])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQAHkr0bRSZrGkkCAA--.6170S3;
	Sat, 19 Dec 2026 16:49:31 +0800 (CST)
From: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-usb@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/2] usb: dwc3: meson: g12a: free otg irq before disabling clocks
Date: Sat, 19 Dec 2026 16:49:33 +0800
Message-ID: <179767017350.10732.4839580406209202573@mail.zgclab.edu.cn>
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
X-CM-TRANSID:yAQGZQAHkr0bRSZrGkkCAA--.6170S3
X-Coremail-Antispam: 1UD129KBjvJXoW7WF45Wr1DXryUCF4xCw43trb_yoW8CF1rp3
	yUGa4rCrWjvr4Ig3WxCa1UCa4fJa93Gry8JFyIkw1DGw1ayrW5trykGa45JFs8CFZYka1S
	yrWFy3Wru3yDZaUanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUQSb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26ryj6rWUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUGwA2048vs2IY020Ec7CjxVAFwI0_JFI_Gr1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4j6F4UM28EF7xvwVC2z280aVCY
	1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2
	xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jrv_JF1lYx0Ex4A2
	jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwACI402YVCY1x
	02628vn2kIc2xKxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_GFyl42xK82IYc2Ij
	64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x
	8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE
	2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42
	xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF
	7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUySkVUUUUU
X-CM-SenderInfo: pzdqwxbusqjlo62juzldeovvfxof0/1tbiAgUGD2slsS9wfQAAsT

The OTG ID interrupt handler reads the glue registers and must not run
after remove() disables the clocks. As a devm-managed interrupt it stays
enabled through the teardown, so free it first with devm_free_irq().

Fixes: c99993376f72 ("usb: dwc3: Add Amlogic G12A DWC3 glue")
Signed-off-by: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
---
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

