Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.101.248.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627792;
	b=cP2L2hcmpI4C/XnC5Pu2MGlDCdUT7gTurMLUp14QDYwsH3E6G/HdvGuslwePHVTCPRF7
	 fxDdZTsDfvsos52+16kdb08Otty9wDEcZD1CmgSwEw1VzWLGBmkptQUR9gbILNUqH12YF
	 HIqsPzno0NNW8HqwZMUljD0boW97Tg9PvvN+8jYcLj0kNDvxDh/2RGz6WuzBXOIqjD3JB
	 KyztlmY4RkLrV23vhiQrZ13MrEsmqyozXXalJItlVky+HsAWsCO+4dwxCQzOhXhpzDOnV
	 7Z1OA8G4+LMTF75jfGugxYKNunqXLswcukd97r7tXVGE3pU5tYhvlL3uGnJC2FlGVOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627792;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=nbwd4nK70uBfCqKnRyaV96yHGeTfr+yXSuR/g21Kb6s=;
	b=PhA3ZrLWqoiSg0hbsYWh1a4Xb60Ptg+tU+g0+Ee42/CMtTE3YuHOGFuyWFM/3S58xcdH
	 FQAWD5avh633fxtVFqPICY+QQrgj74ueBjKf6n3Hf4Tgv50mgZk7udP47YJsESRCed+80
	 ozG+6FKmd7CQvGe6Wh4Z8VsNQLtQ/KpyqqDwxZVO8oN8YBpqCFs8loEKesLz5pJNBOdg0
	 u803M1R7kwapPotVzgWpnKcVQU8wkvHoiMDFzRCyQPrfuaLlu2xImQ48APiPRs4n+HHkD
	 k8B+IgGDeAMHS+su/TCmsEcsZjZvBysm6W0DpRtfJf4X02ekcWX3ZQ6GDgG/+fb7AuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.zgclab.edu.cn;
	spf=pass smtp.mailfrom=mail.zgclab.edu.cn;
	dkim=pass header.d=mail.zgclab.edu.cn header.i=@mail.zgclab.edu.cn header.a=rsa-sha256 header.s=dkim header.b=SCPrlJYU;
	arc=none smtp.remote-ip=46.101.248.176
Received: from zg8tndyumtaxlji0oc4xnzya.icoremail.net (zg8tndyumtaxlji0oc4xnzya.icoremail.net [46.101.248.176])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7457D606A31D;
	Mon,  7 Dec 2026 07:16:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7457D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.zgclab.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.zgclab.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.zgclab.edu.cn header.i=@mail.zgclab.edu.cn header.a=rsa-sha256 header.s=dkim header.b=SCPrlJYU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.zgclab.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=nbwd4nK70uBfCqKnRyaV96yHGeTfr+yXSuR/g21Kb6s=; b=SCPrlJYUU1XH1
	TBkTQYXjvk8OnPaYYtZHkUvTcYIjOFnqa0LOEKV8ypxlDsEYuzB6Luq2iinme2SB
	R8aVxw+rmLMuSwkGmM8gYQl4bCSztb1OmIstltVRqCICG+zb9c6C/WirJXogMERr
	G7r0ZAGG3gXTe+pGTW1NSG/qTmuU2g=
Received: from dwc3_v2_final.eml (unknown [58.206.202.11])
	by web1 (Coremail) with SMTP id yAQGZQC3Lj88XRZrbVQpAw--.58836S2;
	Mon, 07 Dec 2026 15:16:12 +0800 (CST)
From: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-usb@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] usb: dwc3: meson: g12a: disable vbus on removal
Date: Mon, 07 Dec 2026 15:16:05 +0800
Message-ID: <179662776564.26756.1941470675185888587@mail.zgclab.edu.cn>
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
X-CM-TRANSID:yAQGZQC3Lj88XRZrbVQpAw--.58836S2
X-Coremail-Antispam: 1UD129KBjvJXoW7WFW7CrW3uw43uw18AF45trb_yoW8ZrWkpw
	4jgrWkKw1kZF92va1DC3WUuFyrtwsxG34kGF97K3WDWw13GF1UJrWxGa45XF1kJrs5twnY
	yrZ5tw4UuF4DJaDanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBmb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8I
	j28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jrv_JF
	1lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwAC
	I402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_GF4l42
	xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWU
	GwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI4
	8JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4U
	MIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I
	8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUgF__UUUUU
X-CM-SenderInfo: pzdqwxbusqjlo62juzldeovvfxof0/1tbiAgIOD2sV4tH6AQABs2

dwc3_meson_g12a_probe() enables the vbus regulator, but the remove path
neither disables it nor runs the suspend callback (pm_runtime_disable()
and pm_runtime_set_suspended() short-circuit it), so VBUS stays powered
after the driver is unbound. The probe error path already unwinds the
regulator, but remove() is the missing counterpart, leaving 5 V on an
attached device after the glue driver is detached.

Only disable vbus when the controller is in host mode, matching
dwc3_meson_g12a_suspend(): dwc3_meson_g12a_otg_mode_set() already
disables the regulator when switching to device mode, so an unconditional
disable would drop the reference count a second time in that case.

Fixes: c99993376f72 ("usb: dwc3: Add Amlogic G12A DWC3 glue")
Signed-off-by: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
---
Changes in v2:
- Guard regulator_disable() with priv->otg_phy_mode == PHY_MODE_USB_HOST,
  matching dwc3_meson_g12a_suspend(), so the remove path does not disable
  vbus a second time after dwc3_meson_g12a_otg_mode_set() already disabled
  it when switching to device mode (Sashiko AI review).

The unclocked register access in dwc3_meson_g12a_irq_thread() during
removal that the review also reported is pre-existing and independent of
this change, so it is left for a separate patch.

 drivers/usb/dwc3/dwc3-meson-g12a.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/usb/dwc3/dwc3-meson-g12a.c b/drivers/usb/dwc3/dwc3-meson-g12a.c
index ca07e813fd64..1b5bd088427a 100644
--- a/drivers/usb/dwc3/dwc3-meson-g12a.c
+++ b/drivers/usb/dwc3/dwc3-meson-g12a.c
@@ -847,6 +847,9 @@ static void dwc3_meson_g12a_remove(struct platform_device *pdev)
 		phy_exit(priv->phys[i]);
 	}

+	if (priv->vbus && priv->otg_phy_mode == PHY_MODE_USB_HOST)
+		regulator_disable(priv->vbus);
+
 	pm_runtime_disable(dev);
 	pm_runtime_put_noidle(dev);
 	pm_runtime_set_suspended(dev);

