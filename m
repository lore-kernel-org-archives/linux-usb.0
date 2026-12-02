Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216131;
	b=fMtFWpVwGNrhIf56+Qz000mCoTqJTLSap8jYgkVMGCCwTAWWU3crybJnjNYn/ToHXyWK
	 p5jgWwwb7zC4qjV1xWhDZJXAEFo8XB+thiJaTccVLG7gNPtrrEWpi2clxe7/A+ZcNePSY
	 7cbNlaP1uBGpVsP+6kn1dRzRjUL40n/KkDZLfptuMQkWZN5PLt07D7z2Boax4X9w7J57o
	 gtmcdBk4GiFMpZ+rEK3t/9uHfCTuTyP9UdrW06tYlqsAeiQ/6i/8cuP3W5atd0qoW2sDq
	 qwIVqXPNTTZiPjpiNe96tsbKcJZBb07HUc6TiTfDdpvyaMHnhtRv2TzhmPL0svPWwuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216131;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=TCEf3nJBK9Lk15plCHN0vdyd2+G0oduJg5ZJtJaYnzY=;
	b=K4qzeVi099kH2fdzQh5oiXTPP7kP8i++/YXaJvqSFhICPkFghVzrHueuz1PDE0ATAPti
	 7S4m0ipPU/xV5IFPkiJwt2/usLWrk58TwTARq9NWEyPfr1KTdWgkkppQElnl05M230Gae
	 opvF4R4ZfHM3dHhtU1QsGF1jtcXx1dxtTMZzEQe4giOVAp0o6lDFPyn7oN6+m3iHfJ36E
	 phkgaF6EkiBt18V6sWbospH+0emaDTrOq5G0kkUKrPyYQ0WHsSoTj4UEsGejhUe8VWVvg
	 shSRhWIN8lxSMCLK46xJEEuHVQI8qF8SxXMdHDE3RFwKTSR5Ex1D8WGK18/jo49ohzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=XUSIFb1E;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58AB5606A332;
	Wed,  2 Dec 2026 12:55:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58AB5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=XUSIFb1E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796216129;
	bh=kk+SHk9mTOjFoTS+9q1+6e38urXhXVPYHD5lA3Fg55o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=XUSIFb1EEvNDRgLqfYjpdPW82cyWaXcDo54TK+i/XPtRL3UwoCnnJr59klQ9IejUt
	 uBxdfNMdjeHBbp+Y282LK40imzrQwpTQGnLIVVJdg5sUu9TzxMq2mOPVmGeddLhJlu
	 KgaqHu8ZPeBQawat/iSTMts7fm/0DEQqNwVuN3X+9wQjMzUdrQvT79ItGV0Ci0KFoi
	 BlxRDwSoHKw3gz9pqiprMFfwBIFaYCwrF6ZZp7+M+pOBUl0e0RzZff6WVstjhlByif
	 iEOOnN2QK9XNC2x6xp+o/jgy0oEdjPQ9pW6/7oLnFME8ZwqP14dfTLM0KmRGPgct0N
	 APTdK6TEFcfHw==
Received: from yukiji.home (unknown [100.64.0.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: laeyraud)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id EE61817E0A61;
	Wed, 02 Dec 2026 13:55:28 +0100 (CET)
From: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
Date: Wed, 02 Dec 2026 13:55:08 +0100
Subject: [PATCH 3/3] usb: xhci-mtk: add MT8189 remote wakeup support
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-mt8189-add-usb-support-v1-3-5749ab20ec84@collabora.com>
References: <20261202-mt8189-add-usb-support-v1-0-5749ab20ec84@collabora.com>
In-Reply-To: <20261202-mt8189-add-usb-support-v1-0-5749ab20ec84@collabora.com>
To: Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Mathias Nyman <mathias.nyman@intel.com>
Cc: kernel@collabora.com, linux-usb@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>, 
 Mingjin Ge <mingjin.ge@mediatek.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796216126; l=1677;
 i=louisalexis.eyraud@collabora.com; s=20250113; h=from:subject:message-id;
 bh=brUDzx5RGJLEedSt33UcCGdWZXDTRix4LcANZKteGJI=;
 b=+hfVdEIo0/wqiavQBth+aWC9L01ZHD8LWs1wY4hTgpc3Wvhu9tdPFzuDT8FMaNSSLPMckxV6D
 f0Zbs9tQ2GDAL4dlhr10882zxDM0f8CerHXMpu4WbhTd/TZIz77AM9A
X-Developer-Key: i=louisalexis.eyraud@collabora.com; a=ed25519;
 pk=CHFBDB2Kqh4EHc6JIqFn69GhxJJAzc0Zr4e8QxtumuM=

From: Mingjin Ge <mingjin.ge@mediatek.com>

Add specific register definitions and handling to support
remote wakeup for the MT8189 SoC.

Signed-off-by: Chunfeng Yun <chunfeng.yun@mediatek.com>
Signed-off-by: Mingjin Ge <mingjin.ge@mediatek.com>
[Louis-Alexis Eyraud: reworded title and description, modified
SSUSB_UWK_V1_10 value to match MT8189 mediatek,syscon-wakeup
parameter value from bindings]
Signed-off-by: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
---
 drivers/usb/host/xhci-mtk.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/usb/host/xhci-mtk.c b/drivers/usb/host/xhci-mtk.c
index 122104eea048..45ec1e98c287 100644
--- a/drivers/usb/host/xhci-mtk.c
+++ b/drivers/usb/host/xhci-mtk.c
@@ -96,6 +96,10 @@
 #define WC0_IS_P	BIT(12)	/* polarity */
 #define WC0_IS_EN	BIT(6)
 
+/* mt8189*/
+#define PERI_WK_CTRL0_8189	0x0
+#define WC0_IS_EN_P_89		BIT(18)
+
 /* mt8192 */
 #define WC0_SSUSB0_CDEN		BIT(6)
 #define WC0_IS_SPM_EN		BIT(1)
@@ -129,6 +133,7 @@ enum ssusb_uwk_vers {
 	SSUSB_UWK_V1_4,		/* mt8195 IP1 */
 	SSUSB_UWK_V1_5,		/* mt8195 IP2 */
 	SSUSB_UWK_V1_6,		/* mt8195 IP3 */
+	SSUSB_UWK_V1_10 = 110,	/* mt8189 IP all */
 };
 
 /*
@@ -381,6 +386,11 @@ static void usb_wakeup_ip_sleep_set(struct xhci_hcd_mtk *mtk, bool enable)
 		msk = WC0_IS_EN_P3_95 | WC0_IS_C_95(0x7) | WC0_IS_P_95;
 		val = enable ? (WC0_IS_EN_P3_95 | WC0_IS_C_95(0x1)) : 0;
 		break;
+	case SSUSB_UWK_V1_10:
+		reg = mtk->uwk_reg_base + PERI_WK_CTRL0_8189;
+		msk = WC0_IS_EN_P_89;
+		val = enable ? msk : 0;
+		break;
 	case SSUSB_UWK_V2:
 		reg = mtk->uwk_reg_base + PERI_SSUSB_SPM_CTRL;
 		msk = SSC_IP_SLEEP_EN | SSC_SPM_INT_EN;

-- 
2.56.1

