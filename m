Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305061;
	b=zoyGhGR0z40GtpOprvgY35Vwk4OL6sUHdDNKAh5vaJkPvj29xkt81TA27dH1hPnDC7YS
	 lLbK7rGGCF43ddhM+XXRtbHaKF60T97u5iRQ1R80CuTziHK5Rvt9+G8WiCJRnBDn1lbRB
	 kXBEIrFymiRMDD/XcgpoHGcHa3U/oh5+HtZPEvU8E5LSOhqUcAIl40YL+joudISusNUqb
	 g/K3qCpHmQzouwPz11fbbbAixt8FHrdnUsl0yIYO1m4SzIGcXzwFPUE3peuyVcawic/Cp
	 ornTRqkT43XJHtpY9rxy0zAq+RHQxh3PpFJ/NIkPkLdIKusiq7FnQtfX5mJBUngfWDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305061;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=FyDDj0WcOy7t3SDmk/aGpsiz8mwqqX/pFoSiNtAZo5I=;
	b=v4Ql/bj1yPxhF9sBt/CD/qgdcFDdQJPFMQLhAkceQKm6dE6/J+pK2Q5XhQnEZIZvU9js
	 /ROm45AHexpHbMD3WGQRLaCfIdw2w9PuIuwtObblvBOzRB4Jusl3WF1lcwrb2Qm02PE8m
	 IAY4R5NF8b8Y9maLpqqtRp8z6Bp6lw3JfMrcGcVO9bFK8vXacZuEdJypp/SboXdwAdnxE
	 gi6aOmxby+cNo655npyPKeOaXVlBgCEhg7m8F47PTckAemvv5l7k8g02SzCXQuZKzNo5t
	 HrgEOO1P3EcFtnJEATsLO3TLsIN3eeKCwny/CG4URfaUN9a+dUv0wkqbdaYo0bb0hHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=fD7+qNJV;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FC1F606A337;
	Thu,  3 Dec 2026 13:37:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FC1F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=fD7+qNJV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796305059;
	bh=f7W8klFZxt7KhBJ/NwrdvrMswey4xOKkSS4dsSGE2aY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=fD7+qNJVQlD6c3UMRdUds3j7lJ3PgnD89qN/kaHvFE2jFqbIVjQSsIXvs0EET2nMV
	 FiWkGeedViDzPtrdzGctrYkKVe2H96IBnelgXHoNpML/qZtRPYdCQWWn2vItwZCplj
	 F41a+cu3H3tEtUxK+lBoeFEqhay9+zCHLZskJ9CiIQ7kSunCrtYmCIjFdxpteytbSp
	 83Fmcx8KWOkNp9sbKY4FCSz6EfOXJqqf5K6rj+J6y1Us4YXTC7r/J50IxcgvmCQp6I
	 Qyu0fn9+1xI3hK2WanyWVdazTNvOAa9enBAjnj/VcQgZmsp4ICeD8sttNtgLY0BS1x
	 DRIxOgORyhmvA==
Received: from yukiji.home (unknown [100.64.0.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: laeyraud)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 04B9317E0CE6;
	Thu, 03 Dec 2026 14:37:38 +0100 (CET)
From: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
Date: Thu, 03 Dec 2026 14:37:25 +0100
Subject: [PATCH v2 2/3] usb: mtu3: add MT8189 remote wakeup support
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
Message-Id: <20261203-mt8189-add-usb-support-v2-2-9021c5fe2acc@collabora.com>
References: <20261203-mt8189-add-usb-support-v2-0-9021c5fe2acc@collabora.com>
In-Reply-To: <20261203-mt8189-add-usb-support-v2-0-9021c5fe2acc@collabora.com>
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
 Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796305057; l=1343;
 i=louisalexis.eyraud@collabora.com; s=20250113; h=from:subject:message-id;
 bh=f7W8klFZxt7KhBJ/NwrdvrMswey4xOKkSS4dsSGE2aY=;
 b=RcLuxPMMiu0EcvcEsJ25jP5+CylCIFBNDrseVsQimJzcAF6BlUOEWWsVyiAnWuucfIQXp4qzW
 K3k6Jj5SauYC2aoqzgl70l5c9UnTnDhcFwtNpFxJc3cX7IP4uYQSHzN
X-Developer-Key: i=louisalexis.eyraud@collabora.com; a=ed25519;
 pk=CHFBDB2Kqh4EHc6JIqFn69GhxJJAzc0Zr4e8QxtumuM=

Add specific register definitions and handling to support
remote wakeup for the MT8189 SoC.

Signed-off-by: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
---
 drivers/usb/mtu3/mtu3_host.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/usb/mtu3/mtu3_host.c b/drivers/usb/mtu3/mtu3_host.c
index 8138b3f3096a..e7ab0fe81b73 100644
--- a/drivers/usb/mtu3/mtu3_host.c
+++ b/drivers/usb/mtu3/mtu3_host.c
@@ -30,6 +30,10 @@
 #define WC0_IS_P	BIT(12)	/* polarity */
 #define WC0_IS_EN	BIT(6)
 
+/* mt8189 */
+#define PERI_WK_CTRL0_8189	0x0
+#define WC0_IS_EN_P_89		BIT(18)
+
 /* mt8192 */
 #define WC0_SSUSB0_CDEN		BIT(6)
 #define WC0_IS_SPM_EN		BIT(1)
@@ -70,6 +74,7 @@ enum ssusb_uwk_vers {
 	SSUSB_UWK_V1_7, 	/* mt8196 IP0 */
 	SSUSB_UWK_V1_8, 	/* mt8196 IP1 */
 	SSUSB_UWK_V1_9, 	/* mt8196 IP2 */
+	SSUSB_UWK_V1_10,	/* mt8189 all */
 };
 
 /*
@@ -126,6 +131,11 @@ static void ssusb_wakeup_ip_sleep_set(struct ssusb_mtk *ssusb, bool enable)
 		msk = WC1_IS_EN_P2_96;
 		val = enable ? msk : 0;
 		break;
+	case SSUSB_UWK_V1_10:
+		reg = ssusb->uwk_reg_base + PERI_WK_CTRL0_8189;
+		msk = WC0_IS_EN_P_89;
+		val = enable ? msk : 0;
+		break;
 	case SSUSB_UWK_V2:
 		reg = ssusb->uwk_reg_base + PERI_SSUSB_SPM_CTRL;
 		msk = SSC_IP_SLEEP_EN | SSC_SPM_INT_EN;

-- 
2.56.1

