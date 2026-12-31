Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798710179;
	b=H52/7K0I0DXRtE7JKV2UT9O+vlOuThVNDBtRMl4hk0pF89qsjX93GaHDSNJ0dOWuSmjh
	 GqiOy3Ba6ca6sJ7BDsa13o/OTUJt6NQgjJm6e9bekRINWpJCP0W/+bmeuUAAgDyIIhA1c
	 czy7sPDp3Z+Vl1idwIvi++lHn6FNDDILlktb2y36DgeCl76xcgFjbipm00wAoPslrmSH8
	 JUO6+nrwQuxfr5vVLsJG8J1jS6/vp+lj1pX3Fwsb5W/XIfBrTM646wpKmUUFk30ir4x8h
	 l8g7sMjH5i33FhCWVmLzcGAgc46FHnBprAOiSpSwx0jgx+6iASzlfMBrdmj4OH1mGlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710179;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ByprGGLrllugEFcpUHbXmRgCuD24skBHexWgoLxzBm8=;
	b=E6UwSElzPSGW440JipDcr585GtzhYh80N6hy+tbGr9N1eq0NKRNj3mZ1zfApymEFupuf
	 ZsM9FdDnSNgdF0csefo1m+wtl1I2U5hXTMt3blPvjY8TmNKz25TBb8SF5gW9jtCANFSPE
	 etxVVJwaR6tixAJf6b+DRJkNF0dWzf7NbVN7KKBzbeX/478riOeuA/r1Jf4Y9TGvKvM9f
	 qUPhLFqzwPAM/uShPmgxxxTCaS81qfLUevBcCS/yY4pY1swL5mma+XRti0q9gBqI6RInK
	 f4gKqLpPU2N+RCW74wwuNuRaWxhcj/Ts3+LAWwd1zmtIPS1W+VcxGRhYF8f0Y3SsHag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UctMWKfz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B658E606A699;
	Thu, 31 Dec 2026 09:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UctMWKfz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798710179;
	b=FFYqrtgPt8ucHc2yRa1RlJgYISkNs/FmrNmASfr1n7gJOJe9w2ipnM3asEsg4b5JgnCF
	 Naj5pn611MkyVmMU3CAOWNA/FLrDW7LPLrM8z7yNwqwtPgXtN2e69/97UBbnMwfWweVEj
	 qcEC3I2RGnTNMN9VXRt3pivPy4YQjPylR8X0f9GooKmRcU94xuM1qtLWUD1tqAikK8s8r
	 t6fLdV/o6MBuvjB9gIwBryBkPCk+cLJmfmDHrM+bcRS6L/Q1JVak7bdBKI+ujp4vTQyuY
	 KN0BfsQhmtkzOnNatolhvSu65nArMbM8SbeLSDgPCz5bUAjRm50XoRq9NIAj6ryj3mg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798710179;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ByprGGLrllugEFcpUHbXmRgCuD24skBHexWgoLxzBm8=;
	b=cd9FS/NwBV/fcxj8WJhM1Ga7bDulzejno8PEgej6O/0u2P/OD6+THqWfFp0NDZmD+8pO
	 Df3AnRarurKC33pfDfXB1+r41Z6Tl8A6lmjF9X81wn31CxZz0o70/4HCbcGlFrWeHKf+j
	 5LsOr7F7/eSeXdt8ePAdrnwsBTCdVaKrL15RlD7iXZabK3y4R00tUtK53aUjDB4790szv
	 Mn6ynBJYGsdYR5NCtICdnY/O1M8qMvOytU+fn2oPpEHwfq+oxOSnvNak5lDS1G9G1O+e4
	 0GUszzindBJ/zJoC/oVvtfTvtDRy6jdTsLUzZ/uZgQLNtWXkUVAtOT0Z3jGaMxF39hg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E5FF11F00AEA;
	Thu, 31 Dec 2026 09:42:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710179;
	bh=ByprGGLrllugEFcpUHbXmRgCuD24skBHexWgoLxzBm8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UctMWKfz0Ivkqvadh7ElsmqxXxz40jkXqORpyKCKZdNf2Kmr2/qeSlZfeNVNuCVOP
	 PyaKWfKwM3GbRr6plqkPzzG/AZTIqWrmYwWEbIt+gLOsTdUUDsBJ0U5ANdOw1SVMxy
	 cFrxVbfFs2FbjbJNQtZJ6ZNMi4w85dP0knc4Lh9fhcNeNWxQpJZo0u0YqthSDfIDFt
	 OiMIAQiRIy146BHqIRXAYJ+hDNvI3PIMNeciSah71iIrci2ONnT1dcI9Wf8awUfAbC
	 0X8bG9DL6A2BqVzfiRLL5wjBFMSqwIRGxGh875X03GWp0i5ZM5JamTWiEiiyUdbUJt
	 cccK2tqbcBEfw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 73F5858E4A;
	Thu, 31 Dec 2026 09:42:53 +0000 (UTC)
From: George Moussalem via B4 Relay <devnull+george.moussalem.outlook.com@kernel.org>
Date: Thu, 31 Dec 2026 13:42:52 +0400
Subject: [PATCH v5 12/13] arm64: dts: qcom: ipq5018: Add Super-Speed UNIPHY
 to USB node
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
Message-Id: <20261231-ipq5018-usb3-v5-12-487dc1ef1241@outlook.com>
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
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Stanislaw Pal <kuncy7@gmail.com>, 
 George Moussalem <george.moussalem@outlook.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798710168; l=983;
 i=george.moussalem@outlook.com; s=20250321; h=from:subject:message-id;
 bh=p8kgA7gKQ31WtQfLhGiXMdtMaCjck8PhG4G6RRUyweE=;
 b=GbJRMyoq2jbcYjlS7l4skbnnIxB8uMeG7qQEYBtbsUO5+RL/ib3fzKicWT6is8ZoUA1ewRYHH
 0gqZhDVb9lMDKFCWTjcNMlKs0IbG+IuGGm7q+H9vW7IDq87qsRpITRo
X-Developer-Key: i=george.moussalem@outlook.com; a=ed25519;
 pk=/PuRTSI9iYiHwcc6Nrde8qF4ZDhJBlUgpHdhsIjnqIk=
X-Endpoint-Received: by B4 Relay for george.moussalem@outlook.com/20250321
 with auth_id=364
X-Original-From: George Moussalem <george.moussalem@outlook.com>
Reply-To: george.moussalem@outlook.com
Content-Transfer-Encoding: 7bit

From: George Moussalem <george.moussalem@outlook.com>

Add the USB3 UNIPHY to the USB controller node for USB3 support.
In addition, switch to the pipe clock supplied by the USB3 UNIPHY
instead of the UTMI clock.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Tested-by: Stanislaw Pal <kuncy7@gmail.com>
Signed-off-by: George Moussalem <george.moussalem@outlook.com>
---
 arch/arm64/boot/dts/qcom/ipq5018.dtsi | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/ipq5018.dtsi b/arch/arm64/boot/dts/qcom/ipq5018.dtsi
index 409978aaabb7..4be39d25256e 100644
--- a/arch/arm64/boot/dts/qcom/ipq5018.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5018.dtsi
@@ -643,10 +643,8 @@ usb: usb@8a00000 {
 
 			resets = <&gcc GCC_USB0_BCR>;
 
-			phys = <&usbphy0>;
-			phy-names = "usb2-phy";
-
-			qcom,select-utmi-as-pipe-clk;
+			phys = <&usbphy0>, <&usbphy1>;
+			phy-names = "usb2-phy", "usb3-phy";
 
 			tx-fifo-resize;
 			snps,is-utmi-l1-suspend;

-- 
2.53.0


