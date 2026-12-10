Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897112;
	b=ntKmDDiqKYZpZXWB5KEWa++fQg6BlIqje/d7K4jYnIgkwEEYBxba4b007+Vrfw8HUwmp
	 krAiy9nQzKlhMMuXIBXlPGC8BEYg8BDMXmQOlqt2JUqOSJ6VUDd3vwtmOQTNb655XsyzS
	 k9PlCmaSeX3WqbkSe/e1hQXR8fnABNjTVD7Ny7rUs38oFqoD4dXFYqZv9C8fGpRj2PACu
	 kB+vNKOXDiGsbqlLdt0BBKkRUNbQoEVgt7h5gau4PHMaTJXYMfCeCWyybo8TsHwjnyip1
	 GEIZYSrK9JABAh/WhSjgRXcCtMYJNmFUxvTb/6WQCXsR8tarraHX07Fyv+VBF3m9D+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897112;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=FyDDj0WcOy7t3SDmk/aGpsiz8mwqqX/pFoSiNtAZo5I=;
	b=Ai7UTsW+Y6FjQtZ4Ce+QHKROzohoP4qA63IJNB44foptTmPZL2+C+sRjvBy937REsAXc
	 Y62W8xJmej9c9A6Fpy7SljFOc0v81cuVrsyiSJkst2bwuSa9ZbHrN6kUM/brXnuLh+8gj
	 PxOw3wC2pin1tunLE2Qmd3dyQuEF7chIVvHBzxT/E22LaaXEGAd2FsOwVau25dmML9XFd
	 YOb0Sfel5xoZS/1QeaEbvRa8SPMPQZLx6GmucFUQyhdJhZv9USAaKwreuK3U/grHeLO37
	 6z8AAyjl3ZYufZnY5PIdcWYpFRabg2BBVmIrDtAgND30ma0dCyIHFsl0yFSBuaam9xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=isEaic7X;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07817606A68A;
	Thu, 10 Dec 2026 10:05:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07817606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=isEaic7X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796897106;
	bh=f7W8klFZxt7KhBJ/NwrdvrMswey4xOKkSS4dsSGE2aY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=isEaic7XDpm+PpXjNBvsKSrcfofvH96+3s/yWQGNaFdmQsGZ7d2mfXyB/PgW/GSbh
	 UgEN7UvU4OnUvOdfXJLqv2AtElO57ov+9T8rX7pwcHdjAKSuM2T8FuNQR6i2osEWBC
	 ad+C7kFMvTJIX6qm9X6r/9/w9ZZVXGujUDs/HPkknFtTVUjMebd1QganKBv/pdoYSd
	 vMiMpuoF1jGmU/Q/QnvSlrKaOXYQIDIC/9w7DNFPFCEef8zddcg5hgyuqlN1Abw2Ni
	 PcBj1w1j3sHuTlBor/VfaX3kGumNriSfZ19yN9LvRE0A2rlyEzYKu+pS/Upd+MVmUU
	 JNIj2fidkI8QA==
Received: from yukiji.home (unknown [100.64.0.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: laeyraud)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id D434117E0BCD;
	Thu, 10 Dec 2026 11:05:05 +0100 (CET)
From: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
Date: Thu, 10 Dec 2026 11:03:51 +0100
Subject: [PATCH v3 3/4] usb: mtu3: add MT8189 remote wakeup support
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
Message-Id: <20261210-mt8189-add-usb-support-v3-3-c013073fe561@collabora.com>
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
 Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796897103; l=1343;
 i=louisalexis.eyraud@collabora.com; s=20250113; h=from:subject:message-id;
 bh=f7W8klFZxt7KhBJ/NwrdvrMswey4xOKkSS4dsSGE2aY=;
 b=rE3FPBaKuxkFMTNSshMdDAXKFzkfqxWTume9ITUXxWQcCCdlE0vqnAkSEA4qJ9HpO46tIOExZ
 QwCaDghV9NpBwDgzEQnnTlEJcphBJZaOCp0kyKfPalN9FEn4+zOeNkr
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

