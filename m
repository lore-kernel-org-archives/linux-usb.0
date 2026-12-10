Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897113;
	b=wcFoKQHqJRQmgsRQ9r/2SfoDdQU08KylLszQtxYTgVIiZQtVXbviJZsbPyrozh/SAGsO
	 3dPCjRPRO6qlVYX4iHnWXm3MsbI7sHCe6bN9JAQWhW2RvP3wZqOdtS0/ACQd7w8hA5qvT
	 MBuKubcdO47ilCs4Spq1hNC7oGGkLn4QI8RXacSbm36NCiOUvytFW0PQZZUMV2X9Tm5vH
	 g3bwa7EhcbOt7DQQJtXrGEByB2JdGsRWlNq5xYR/nFoNxKIez1Pn8L4q8lX80txV/UF85
	 wPP5RxMpnkdTTQtvj/GdxRZATvb6leVqjKDEChKgjMIPNDCUo0byWv5trVb4W6y34gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897113;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=TCEf3nJBK9Lk15plCHN0vdyd2+G0oduJg5ZJtJaYnzY=;
	b=Z1FYYk7VbN6S1ZtOs3y+Y4IqFxLfAO8Brlowmg4wVsxfNttIY8mzgtVESzygNAFPfSuh
	 YpJmjlVAR48pk7aQ/OwAqTOWSqCG52EKpI1mRFFyyCJGZ1uulswxGYNt7mWP2UlMgD7HU
	 cAsX66ZfYe/bXT5XvpkvNQ8ncLN/Wc/7BchjrB8uOrJaXJ2rBUWhzyC89xXE16V41bGSx
	 MmVUrD4N0fWKIYL8JwSFtanGt8VKouZDcN/y6TasepF8H9zcZ9l0oBzJvsC/Sw2D0ZYSU
	 qaGoHELCEXiwTN/XKbZ1Kmd9KSwYculRmUyncDReFjWuPTiVgCCZwv3PiU2hS6y/1xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=eUF5E94q;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BC1860A2600;
	Thu, 10 Dec 2026 10:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BC1860A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=eUF5E94q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796897107;
	bh=kk+SHk9mTOjFoTS+9q1+6e38urXhXVPYHD5lA3Fg55o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=eUF5E94qeXQMvXGyZTRScS515BWwR/sNipatuIlGDapxt+miuzEdjVw8h/d49nMId
	 CFfzIvYtHL1s9ooK38Mv+lWuvSpaU2KC+4HOulR6f5QMixLm4elLflTiNl+nweG/Ax
	 hmpBvsBuu0/Xw1sSUdWM8fQWpZOZsJx5oYw1v6ZAnslf4CrH45BokrtaI5D5W0rJxS
	 gGbHuOcKkKw+IXlTHwnATSu9dF3KtdhU/3O6P5WlCSr2td1ZZnRCNHWx2gHiTwzxje
	 ua50ctBy3WdRhkPnu4exW6vllevRNUtpqHlEaC6KRHkbpTRLjUkks6BB1Lz6aBM4mq
	 TNA+khssP5Mcg==
Received: from yukiji.home (unknown [100.64.0.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: laeyraud)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id B1E6817E0183;
	Thu, 10 Dec 2026 11:05:06 +0100 (CET)
From: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
Date: Thu, 10 Dec 2026 11:03:52 +0100
Subject: [PATCH v3 4/4] usb: xhci-mtk: add MT8189 remote wakeup support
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
Message-Id: <20261210-mt8189-add-usb-support-v3-4-c013073fe561@collabora.com>
References: <20261210-mt8189-add-usb-support-v3-0-c013073fe561@collabora.com>
In-Reply-To: <20261210-mt8189-add-usb-support-v3-0-c013073fe561@collabora.com>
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
 Conor Dooley <conor.dooley@microchip.com>, 
 Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>, 
 Mingjin Ge <mingjin.ge@mediatek.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796897103; l=1677;
 i=louisalexis.eyraud@collabora.com; s=20250113; h=from:subject:message-id;
 bh=brUDzx5RGJLEedSt33UcCGdWZXDTRix4LcANZKteGJI=;
 b=gK8+A3e0jzjpkBqEOMVhA5llgs0RbWDypNsMHD1UOcq67++/7Nr4zpWJJNScEYaqYy2Tf2wCc
 j5wtFebdEQrDNOpQgofYOUjxSM+wuMFsR/ja4N7B+K3UpUFTHuVWJaI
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

