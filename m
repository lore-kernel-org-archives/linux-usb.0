Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798710172;
	b=RM3P+Hqd/7W0JY/xSYynl53ieTJDMCWE//e3wyb0DTq0P0pN4cq4LjMAXUFKmd4Gc+5P
	 Wjq5IB1HhoY93CtgAI9kNjCffbXCTkf9rMwhsw1VhzEMyl0LuaJ5JvealvfHT1VFf2gkr
	 KQboiQPGzBTSYEyMmyunA1UcEDc8MSxAmZE6fi54SzmxohG6jvYU+cgH6m9yEhgXflnCL
	 3Ygx++kVl7ECHSTQ9afNtVOJP8cD1Ejfv6QSidI8MLz4gpQ7Sl27sz6DF6ceKCj5Cm9bF
	 JgdWCNH78rO93mA4k96w4M3US6JKnlseU+iLQdBS/J8FTed2TcvmS5dpq5CfRyzcFlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710172;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LIB28jeVyc9W+g4UxozvPRVkQQDBt4rg9HR5dSE1ytM=;
	b=gBehKjoi1QRyf1aQgg7NO8FDbq5PX+JKq+4qN/rPUo37jccUK7T2FYAOCQUcweWPz7lt
	 neccuDAFTJkZiUQ1XzoKqKIXIqRpiOJLCm/K88UcJi8TIRVxTU5kbip8GIa8VTYSYGdZN
	 nBJJuxRsT6REe33IhgH1bJutUmvN27J4AiGQwLeiHdLSehidj+y7M+uZQUpMlyjsgZdUi
	 RDRloOvB1v5qqlIx4i0xawGoDozjRkHzqrkE1fcdpG82gaCayPLG3/0JVIVO2UZAAsc5D
	 oWFrp+utu4fusru9WRat8JcBPe87/Apu2eg3tNemWEKl86AHkjWqNNWUgBP8TiTor9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kSocrAmk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F1AD606A687;
	Thu, 31 Dec 2026 09:42:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kSocrAmk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798710172;
	b=MlP/SmdDKbmiBxy88qZJV29pczOynVnzavsgNk2mLphHu8+bTp5yoR/5saorLYzUgIxA
	 z4r4TfLOmRzajb5G/0mF8Ea5YzG+U0ucy/Gt2r/Mq4i6sEcFO6gwqdF31SPnH3+ohv6WN
	 SjphN4R9E+G05qzIVwVZLfvqJcuHgPhjR+m3LMn+aqDGInUvVGvdTrMHcGVIF3TikcCzj
	 iHYxZzjW++tTxFXoJjIUoPtciY8Np8OYjv4HzNUCbg0FvG3k6XIZjx+nlc4mcumnZz2Or
	 nDQWtKfgYjFSBBwRUq2pP4wGW3qPrJHbg0Yr1/TPhy/mFxciyuWDL6TQ1xnvvajZYmw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798710172;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LIB28jeVyc9W+g4UxozvPRVkQQDBt4rg9HR5dSE1ytM=;
	b=wPRvAn9jHo6i4SSNvqpJylDnRWaOPDEL4HFiEBHbJDZU1niF8/x2czTd0pDrPIJHcByy
	 vMzGio7EEWN/UfdYabQfIw8WDUjeMmKm0TqVUC843vpNf1yf25rRCM4eHe8o+io6gujtS
	 GvloUzjzqs/qtrtQH+7QbaKdKSiyTprWKHgEc6WALwG2KZsDJ+0Rgfe4rVIF6HEmXhLAJ
	 kdGolnREfPMUJwrOw0LMfi52xCQGqo6VvnJlYva5ZVqhATenR/ciTwBHQdkPUh/X+evlC
	 6IHPeJTlkQc4h51HEa6P4qOvg98wG52/qYo+5UhlC1f/xCdS2xPT55W0UMCtRek18EA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8B7D71F000DD;
	Thu, 31 Dec 2026 09:42:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710172;
	bh=LIB28jeVyc9W+g4UxozvPRVkQQDBt4rg9HR5dSE1ytM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kSocrAmk1SuTkJRfKZ/aZDtgM7DD1A2LvjslCMzeVhBaukhL3sln8sVdOAsMroVeK
	 e20CKBE4bUlNQC5tX9DPfEAjV4HISi8cSzJUDfT76RjqJWESn8d//5GKqk/6rYIV9H
	 rpHJNaRpNdvn79GVh5jljn56VsBTVklGM5QouRJPXP5iaGyrRCsuqCX9xFwunL/G//
	 9L4yBxjuNJRFYNAGKv8jOOsc2yx0yQfZeb2s1eBr+CSNVncOegKk1dfgHqLiS4t08I
	 6cMn4x7MBC6FJX6YR0wR/S+BesbBrbgjWUgC744Mj3t6UX2nY599hT3J1t+EKpwxKI
	 eDYQVVjD3yC5A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1885D58E29;
	Thu, 31 Dec 2026 09:42:51 +0000 (UTC)
From: George Moussalem via B4 Relay <devnull+george.moussalem.outlook.com@kernel.org>
Date: Thu, 31 Dec 2026 13:42:43 +0400
Subject: [PATCH v5 03/13] phy: qualcomm: qcom-uniphy-pcie-usb3-28lp: Remove
 unused of_device.h header file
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
Message-Id: <20261231-ipq5018-usb3-v5-3-487dc1ef1241@outlook.com>
References: <20261231-ipq5018-usb3-v5-0-487dc1ef1241@outlook.com>
In-Reply-To: <20261231-ipq5018-usb3-v5-0-487dc1ef1241@outlook.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Nitheesh Sekar <quic_nsekar@quicinc.com>, 
 Varadarajan Narayanan <quic_varada@quicinc.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <quic_wcheng@quicinc.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-usb@vger.kernel.org, 
 Stanislaw Pal <kuncy7@gmail.com>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
 George Moussalem <george.moussalem@outlook.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798710168; l=1009;
 i=george.moussalem@outlook.com; s=20250321; h=from:subject:message-id;
 bh=dDUkFeVD6PRJ4JJSnyXC+jGdxj3QpNoMtvDiQdWpkyE=;
 b=TDFA6SA30/ASy8dLZ1sgJErGDnx2bLreQYQYRVYlNVyDhO8fcoFDPZBGhG3KrfM11NlT0h55X
 XWZ+XYPenEhD5L2sj7lAWOVFXtf5TuvENGsbUOMKOvBcroLuOwoPleN
X-Developer-Key: i=george.moussalem@outlook.com; a=ed25519;
 pk=/PuRTSI9iYiHwcc6Nrde8qF4ZDhJBlUgpHdhsIjnqIk=
X-Endpoint-Received: by B4 Relay for george.moussalem@outlook.com/20250321
 with auth_id=364
X-Original-From: George Moussalem <george.moussalem@outlook.com>
Reply-To: george.moussalem@outlook.com
Content-Transfer-Encoding: 7bit

From: George Moussalem <george.moussalem@outlook.com>

Drop the unused of_device.h header file as the of_device_get_match_data
declaration was moved to of.h in below commit:
commit 82174a0a9c5c ("of: Move of_device_get_match_data() declaration")

Tested-by: Stanislaw Pal <kuncy7@gmail.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: George Moussalem <george.moussalem@outlook.com>
---
 drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c b/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c
index 7f3500318dd4..5f1470a8b9cf 100644
--- a/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c
+++ b/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c
@@ -10,7 +10,6 @@
 #include <linux/io.h>
 #include <linux/mfd/syscon.h>
 #include <linux/module.h>
-#include <linux/of_device.h>
 #include <linux/of.h>
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>

-- 
2.53.0


