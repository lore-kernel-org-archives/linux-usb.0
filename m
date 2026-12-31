Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798710174;
	b=Ir1NKYGCatousYqh6vHwFA2fdA6npb3p+Jk2iHdGIu1MCySAG1vRL6NTW0lDGKpalSfF
	 JNMUd2x0QKOmyE394vxM2LktZWWr76B7UCvm9ONmg71mZAUGv/F2CFAjTWGtJNW0dJ/tm
	 PZOVnJhr3p3Ne4qfGIAJSXTXLuvt0gMbgI5Z5wnvdX11GofxcwFCro89ape9jp7edm9rU
	 Sny8aQeaTJkmUs99iJYBofYUiKIZ1dqPZDKjNhFppWOL3xcacpsrxLgsdpa1gDTadZYHI
	 FUQqMzQA911yKuoPtuq6yAU+R3MNxNskVNxgevJupbLRkJBvgqEwgybk/62yfy0Wh9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710174;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Nq5rVgry3PyTjAvFpg/yfFzY8PEF80kZIMrFgS408cE=;
	b=m48Gii7q6yyEkwb/SWOq1TVNrfhypMKwrrAJUMcpnmLPGjhvqt9266/7feuTQxiAED+L
	 5NUCNFKRIwN8GaC8UkninchhjUO2hQtxTAa9TCo0n2Cl1F+K/94YryrcJy+UADpk+winP
	 Ol1vBJHy9T3ltkELiXk+6TufmHK4yCOP2okSUgdl+CUt7yeVC+lyd/BblZz02DD/YiX/S
	 wRs46HkMQ3rjVb3muQnHwYWwMxbVXHf1ARLwKpF4VAe6sK5pH04g2J/hWUj72XEUNlrnJ
	 f2kuaKqSVA3M2NOteKmdJqkJeAVjAN+KzMkJR1Ra2TiRz6A88jca0WvYm4rIdWKkXiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLHPgg3p;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAF7A606A69A;
	Thu, 31 Dec 2026 09:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLHPgg3p
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798710174;
	b=0T/r+XLYAUoUnDxZ/qp1FZd/3o/5jedUtMKZ+V2DgBZt8b7CK9IAUKimjWcW1q0uzfNP
	 0p1SVeGG5Lkrg6Wv0v7SSBVqDQpJ8XeYmzAZ6mUc5a28vOlk1HVWAuZGiPHYz7NYEee8Q
	 kJkR+yEZFlirBJCd0vq5vDAy7w21vFWLXp2i0y6bwEsUHoVFXm6Lhzndjb8VHVNiqbodc
	 ySPiUukxTAq6Gt28YnAFsqN5PigiQ5n2RujNdP74TB/ZfkDiRswVIbx7fTnKDV3du2Che
	 tGcOWPlalj+nQUzjeiXMhH7dSM5ubBepNzBUssLaa2akX/IbxTmyb3ZlzDpnPV9x9WQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798710174;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Nq5rVgry3PyTjAvFpg/yfFzY8PEF80kZIMrFgS408cE=;
	b=QyfCdOO9NO+Oh5nd9tehl0PPrSdwaG7te27+nDp3bN+Cf76PkKCmFRs3g0SttP/MHtMt
	 QwW1uTupt5VG3FLpzdARyfjnL+ltySn1D/A4l3rXUHBQoEDSuIiSl5/2vvZKjP5tXgqxd
	 NHG7UhNAowF0S6uUHqfa5f0S4+z8xm5/OevWyiFE5XditkpFoQDsyNDEZ3zSUQRK474hl
	 F3egcFh9ahSR4OhWsAKKwTg5rZ69R2cmYd8naquqA5k80iWxYkQ5J7VFFU3XDPTE3WO2G
	 i4N62pEXqkvX3HZewez3mHf22sMAgLuzgjgPgpsiJaL6LfI6ekgIWaHCeuU/eVqx2zA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DA4861F008B3;
	Thu, 31 Dec 2026 09:42:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710174;
	bh=Nq5rVgry3PyTjAvFpg/yfFzY8PEF80kZIMrFgS408cE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QLHPgg3p2YnQ8hN7TkEbmUJ9XQPO6XivI3yYYMIhZ0R9m0LJGxYrQd7cM1KqtXQ1/
	 ZqM0SIoIQ+7ECd0631R1qb5fXCkIylFDInU3ryEaRuEO4OOH0ohTMRf0sSWS6WQmN1
	 +opCGQqzSAKIQcwPuckJBsCAFB4SH41iXUFN+2CI/1Bg5nmWhRe+LCY1fVK8CKn5/X
	 zVdyMA/v3Q5RnGKboaQXVwtGz8I96pd2r+digkuWliIc8I7NNi8bnBnwnEdTzp5rQY
	 99dHiGBXxvhjHn+t0z/74p07FIwDBfoLSWHiUI7ArIxlJG+e/eUWRQhKd/4ucctKE1
	 fOKPoWkpMq+aQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2358E58E38;
	Thu, 31 Dec 2026 09:42:52 +0000 (UTC)
From: George Moussalem via B4 Relay <devnull+george.moussalem.outlook.com@kernel.org>
Date: Thu, 31 Dec 2026 13:42:47 +0400
Subject: [PATCH v5 07/13] phy: qualcomm: qcom-uniphy-pcie-usb3-28lp: Assert
 reset on clock enable failure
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
Message-Id: <20261231-ipq5018-usb3-v5-7-487dc1ef1241@outlook.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798710168; l=1022;
 i=george.moussalem@outlook.com; s=20250321; h=from:subject:message-id;
 bh=JI7l+WS7HbICgSdN9rRki/zsTP6rnovVUHcB7nooYvA=;
 b=CT4T3R9JIYy0+1cowIDigNFZShTPi3BBPbz6tsVf1YTKYWqX6mLXxnspE9CzXGA+fWeuxv3pv
 fVYkSB4yAc4Aw336HhIZcIb9nGOewIOGJvZmw35wwKkyz+guAwjpmTw
X-Developer-Key: i=george.moussalem@outlook.com; a=ed25519;
 pk=/PuRTSI9iYiHwcc6Nrde8qF4ZDhJBlUgpHdhsIjnqIk=
X-Endpoint-Received: by B4 Relay for george.moussalem@outlook.com/20250321
 with auth_id=364
X-Original-From: George Moussalem <george.moussalem@outlook.com>
Reply-To: george.moussalem@outlook.com
Content-Transfer-Encoding: 7bit

From: George Moussalem <george.moussalem@outlook.com>

When the PHY fails the enable clocks, it leaves the PHY out of reset.
Fix this by asserting the reset before returning the error.

Tested-by: Stanislaw Pal <kuncy7@gmail.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: George Moussalem <george.moussalem@outlook.com>
---
 drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c b/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c
index 2531c1856dba..49cfc8fbfa67 100644
--- a/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c
+++ b/drivers/phy/qualcomm/phy-qcom-uniphy-pcie-usb3-28lp.c
@@ -164,6 +164,7 @@ static int qcom_uniphy_pcie_power_on(struct phy *x)
 	ret = clk_bulk_prepare_enable(phy->num_clks, phy->clks);
 	if (ret) {
 		dev_err(phy->dev, "clk prepare and enable failed %d\n", ret);
+		reset_control_bulk_assert(phy->num_resets, phy->resets);
 		return ret;
 	}
 

-- 
2.53.0


