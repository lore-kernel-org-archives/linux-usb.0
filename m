Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798710177;
	b=rjU10ezzXt6e8q9wJ6HxFFxnBGcr1I8RcXV7Z89AlOiiMkT4jkYD8/rykXvUDydEZVsC
	 C9ZUyf7syFXBeF2hFgkW48hNkPsOPWViAul9teh/vSpDevRusVQyk3HySq2/e0PiRY2aa
	 bp9oz7sRrlNo8IfZGkOOSdwCmOP+KJMTdqKX5pVeayqpvAm34IKUxVNZD+0L6ao0wev7y
	 tLcX5zzkk11zCnCo6neQAYQzYaGlPZknGIKT2lBCogkeHTt07pggDHW77DyyJDC0iZzC6
	 R3WwwlrCm5IvMZME/497lqVubK9ONBvr5HIgkitebQ5f6fW4pGKBciu//Ot8Oh/wpgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710177;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9YBhkwxw+9x6iMNUnGhMqglMHSH7L8n+47+295VwbnY=;
	b=dk4tgcajRm6vXnyV5gVtMoX8tHOolz5N/CXWozWI7nI+pkpSBsBjJYVv+WwPq7SzkD15
	 VHzPBEtQpwYUVLQyqEZqlTcqOMXhyhAHvWqtBRJQjYG2IThT7nArn44cke7mIFxr4DDHb
	 q2sIi18heV7pezawm6Boexn3Lazca3edJzuO/5Zv9e1n2R5khP0vOAtUnYQUFkKYaCq53
	 4QnYK2jpIrxn8CJ22KYOpTh6HSAgV9VmDOFlzDc9SCfpytsX7V70fi35v39ZLOwKSDIT5
	 z+EQrtY10UKOS0uvC8WCFXq/Ctj6jLLdeRpVJx8u7QtmvVwyFcxLDl6efJ4kdU7iTYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MU2zPps5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A67A60A260B;
	Thu, 31 Dec 2026 09:42:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MU2zPps5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798710177;
	b=TI3VAd27gt443+GQjBwaUrUVkFj9CflB9mKp70kdeJof5c2n2W8NwBlkaWBa2yXc0cEg
	 b54rH2SU+vYVyY1MPlXx7OhVg7b0rHXWIItgh/O5DP/lqlRlDsLX4UHWFoB2sUcRVFRe6
	 XLdoHrqI+rNdGT937Nj06J3zuNcSBizU9ukHFQ7cgevtB5JM9r7loilbi8LA48i5G4mF5
	 7ITxmkUMXx1pp7OfL1PwYRNAaXOGkpRC6k7fJdQyGuYjF9oBAjgRSu58nimNI12Qq29qQ
	 lovP5GkVUPAnC6Kh2E98GgxOfIjdbWVbyhqh7f984xdUD6+NM05dUVtk/g83D0seHcw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798710177;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9YBhkwxw+9x6iMNUnGhMqglMHSH7L8n+47+295VwbnY=;
	b=DXjvVR5jl5Ua08iU1JO1sFQRLATljl1VBkrnvgGNy6ITs60S6w22mDlSJ7H8H7mIQIEj
	 jTT2lPTY5bYHguhi7stq9lfZzJRlqZGxE78HHAnMDhOi33NH8L2dH/IfozDU32ge1lKXw
	 pjOzpX3mF8LDRRTfQ22gAqAQiIHVi9YpWi3HRXHZDV56FL1e2OWRL5wRswtwF5TRjq1OX
	 GoT2B9GmH3aazLayJ32wQB4EAnZQqZ2+KMvHfmufy43XZS1j2T0s18TTwOQJJ0yx6LptA
	 xTykp0NGVDag0OdbDQT6NU7llhssxXl1yquOJNk1oUFSg1XpvSR0vrxj3XwvDtgI8KQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 374991F00AED;
	Thu, 31 Dec 2026 09:42:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710177;
	bh=9YBhkwxw+9x6iMNUnGhMqglMHSH7L8n+47+295VwbnY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MU2zPps5YZQmfJMKPF+dKi8i0lxM6qFp4ydTYTQMn9kUBckZxrHKxAQd1mDkyK0fs
	 T9Ipj+DHa1E7hAsVsjZzAcUA6KtK5Tj4PYwecoE+w0kaZMYvzz6Q8TUVYzPN2JQhWA
	 mGGxEtXbgM7HU018oWymQ6+4X6ObGdsFJ+iYlxs+UlIo22jScJy80g0Flz+cn3n0F/
	 +0pfP8vc3Vxx6c2xD0stGiMN+z334K4d1Ao+kDLJP6eOPxIvhU670tMGMt9YM7BN9b
	 OnkRPotZcIixssXW1LrtG9nVUcibv+HNhyQYEY09h9ly6yJsP6mKlid03QoaSz9R/q
	 Pd4uHXAHkoRpw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B636E58E4D;
	Thu, 31 Dec 2026 09:42:53 +0000 (UTC)
From: George Moussalem via B4 Relay <devnull+george.moussalem.outlook.com@kernel.org>
Date: Thu, 31 Dec 2026 13:42:53 +0400
Subject: [PATCH v5 13/13] arm64: dts: qcom: ipq5018-rdp432-c2: Enable USB
 Super-Speed PHY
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
Message-Id: <20261231-ipq5018-usb3-v5-13-487dc1ef1241@outlook.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798710168; l=1184;
 i=george.moussalem@outlook.com; s=20250321; h=from:subject:message-id;
 bh=CrKnifkZDurS6OkzeK5u09Yd4qMJeuhJLDI3X4Pls5M=;
 b=VqD06/BTf+srmC7/zCljb3oMkJp6mWImwrCRKz6RkIUi/1FQGW2/UZPgL4qKAV4s2jJOEfnKI
 FZjD+GRrHmLBcBybYNSKJcWOX7BDxFG6s6ReVhHozZHNP5ZGl63Wk+K
X-Developer-Key: i=george.moussalem@outlook.com; a=ed25519;
 pk=/PuRTSI9iYiHwcc6Nrde8qF4ZDhJBlUgpHdhsIjnqIk=
X-Endpoint-Received: by B4 Relay for george.moussalem@outlook.com/20250321
 with auth_id=364
X-Original-From: George Moussalem <george.moussalem@outlook.com>
Reply-To: george.moussalem@outlook.com
Content-Transfer-Encoding: 7bit

From: George Moussalem <george.moussalem@outlook.com>

Add the 5V supply regulator and enable USB Super-Speed PHY support.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Tested-by: Stanislaw Pal <kuncy7@gmail.com>
Signed-off-by: George Moussalem <george.moussalem@outlook.com>
---
 arch/arm64/boot/dts/qcom/ipq5018-rdp432-c2.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq5018-rdp432-c2.dts b/arch/arm64/boot/dts/qcom/ipq5018-rdp432-c2.dts
index 1c1006ec50ca..451a07031d63 100644
--- a/arch/arm64/boot/dts/qcom/ipq5018-rdp432-c2.dts
+++ b/arch/arm64/boot/dts/qcom/ipq5018-rdp432-c2.dts
@@ -22,6 +22,14 @@ aliases {
 	chosen {
 		stdout-path = "serial0:115200n8";
 	};
+
+	regulator_fixed_5p0: regulator-s0500 {
+		compatible = "regulator-fixed";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		regulator-name = "fixed_5p0";
+		gpios = <&tlmm 24 GPIO_ACTIVE_LOW>;
+	};
 };
 
 &blsp1_uart1 {
@@ -129,6 +137,12 @@ &usbphy0 {
 	status = "okay";
 };
 
+&usbphy1 {
+	vdd-supply = <&regulator_fixed_5p0>;
+
+	status = "okay";
+};
+
 &xo_board_clk {
 	clock-div = <4>;
 	clock-mult = <1>;

-- 
2.53.0


