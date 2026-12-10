Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912495;
	b=wvK22sRn4RQw+if/xkWYak5nYlYhU7nMVPZYgtfYMHMdyomLCeI3h3AJe7yj496GI26T
	 NkX5dEkNURq3gVryUWePKWQF4ykpEyYW5abVep3NjV8zgRokMj4EaGgTxFODTWRLWydvf
	 Tj514RjoKFJPjPzndnIwpbDOeZMzFWGESvAg3Qzop4fD5p/VlkviT1rOoknM9R5eduUjX
	 vsi+hibgb0lFeOc3uiAuXfTydXWJIDcyH+5KnoUjMGLQgIOOuixg/PdCTDAk7Ss8YPz5Y
	 BNVfVvxohtFm4qPyAED1Rk7tQZXdrWI6dKE/ScajTElxpZCrA5+qoSgwpO+bPu9T5Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=8b3ohC3jpdkYiuwRaefCqaOLaz/crAiVxPqDCG4GDeg=;
	b=rBeuzekwIpjG7rsdYPR7ysbQV6pa8HKN8Wu5ytaGczDLTZa/VQFoXG5bKGMM2rabbO+p
	 Ye5d+dO48sf16v6BnCik1Iftt3HYXBgXvfxPbHKpUFdyxpYhIYARA3ftzJteatm9qa8p1
	 Mq5drGRYmGtPyq0B6kCp/nbYfhGGPEo8rL1tgUQbf7bTVTOqWhZH0pXRbfH0o3pFv7fGT
	 Jvt/IZiJ+v0apZCjI77lSqIVbK1CQXlyWou9VQKPP0v3fkKGFbC0nwlNhn/PkTU0YjjmX
	 lzG8oTqz/mKgrqYGMtccVlfRlDQmOU17bI5dHfKP3RRvs1v5tVqOPfi66AYZk9W2tjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X4pIxQPX;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E79F6606A689
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 14:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E79F6606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X4pIxQPX
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso4147945e9.0
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 06:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912493; x=1797517293; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8b3ohC3jpdkYiuwRaefCqaOLaz/crAiVxPqDCG4GDeg=;
        b=X4pIxQPXky2bY7qYF+hjOD78NdL1ELGF8FtxOxS9KyGGUBkY9w7QGQi/99oQTUMz4C
         6CaHUk/1BhGV60cahmyRkthys5fMIy/uJW8ScDhv/SXLWtmb2I/eNDOprwSDg8o4mvUH
         DxaPyH2YFVTecOJqbzoafS9Zkyt5Ggm+Y9ruOvXyexikjA41PRgP8XyPbdPFr/VSDduE
         XbZBk1uNLbMxXmUbZSbnoQV/z8eHaaCQF2mgHJVoRmVWynQx7hSWQzQSvvj9aaEx+WGY
         mLXivvr4LTxQnYhDTn/JmxgT9l1B7gXMT72bY4YOWsHfW76DvlxQLraCioHAI3qH+VUC
         ttNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912493; x=1797517293;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8b3ohC3jpdkYiuwRaefCqaOLaz/crAiVxPqDCG4GDeg=;
        b=CfWkulaKy3T6jM4N6TDqEBG4/YigrtbmHURQYcyQ8K+W5pBVUsaPSdYPi7/1U8Sh9b
         sPjMyG7OACsXwsaylVIWpBEjiq4o4cP9G4kUXs/M1jcyrCPKrCeQcfWuB222zUOSQoKD
         7Df87tMPPKQDQTMiKuIgxAuvnf+ZVx06GO34O9YsL4SCT3v2RVB9yV+d2WeO4yvhT/lB
         UvIvRejwnjGV9Ru53S2DdIYtE8XQ9Ft+DslqtFYEUIplw2nvgUbpApnfmpyIO6FsM1Vl
         aqFSa6pOoGavaoVcbfnqFibGsdwjWd3Lp4Q7PxKIBqVeRjRZ+M3ijF/iNdAnKngYlHt8
         3lUw==
X-Forwarded-Encrypted: i=1; AL+hErHKuazQ/wM2kPOt1i3q3Eu5MzrAdIqacLqENqX7wRa4zBfkbwd6iM7vN4ha9CVAVzJbMUItyOSmjdA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9UqTAfSo3RE4cxhWdLrjVAdjG7PQT9RpGOfTs0q2G93RgC+uO3
	Zhcs0dm2iZay1/b23iuYUu+sJ4BmNGOu4VlriiHn0y4OX0Yy68R/k8cA
X-Gm-Gg: AZFdTZcVIMs8XNx70YJinhAXJcQgQJHsxmzwZk5ogyh7MFBIsjKG9vTYJRdNB9R/knO
	i5fNMeTO/nq4fEb9kKGiwV0NyImtyFolq80SegDDWzr8NLJMCMnc+2vNblWQOfLE/PwkcWFLKSY
	XYpMZBY7ntvJY58q2NigKjHAiBAt39vw9zloueRoLDMIXrCjKtGvi9Ep7dc1lEK81imvmR0k8GG
	ag0Wf5e0V7Ku6ABgqI3Kg05wk6JXk/V3uic7C9KC4EYgFW58FfGv+ttuy9g7pzl6XaFgDqDPpdc
	jBgnGGLLv/kE9xXHRpQtoKcgvkttC2iqHOnpBPQrVEclP5jP32mIGqRh1YW02/A5QjSNND04UKg
	LxKD780TZqhCcjr3xIW/rFVZqgja8QmAGfiylk5juk1PXkZi2/sJRZVro+eLe5KNqCX81U7PVu0
	9CBLV5eQyPidUuLTlqidfG+iWjV9+SAREQpaINiavtDRIEZE1ACvAUOZYmd+MGg5YFcQuZX3JPc
	45/QdPvkvvpcgC/nYJOhGO08asoWXU2Bye5dwyKH/LzkdFLyri8m3UsPHkhFKyThWJ7Kjoi6GXb
	Y37ZWLfAwtyr9dxyUGq+IB36bg993fAY0eIQ8i3tOGP9YmbjA+EyZcaCTrVxBC40RxXhZ2jT7va
	u
X-Received: by 2002:a05:600c:3b83:b0:4bc:1f4e:ba0c with SMTP id 5b1f17b1804b1-4bc1f4ebccdmr30694645e9.12.1796912493325;
        Thu, 10 Dec 2026 06:21:33 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:32 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:45 +0000
Subject: [PATCH v5 05/10] dt-bindings: phy: qcom,sc8280xp-qmp-ufs-phy: Add
 Halliday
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
Message-Id: <20261210-halliday-dts-v5-5-43cdd5b695dd@gmail.com>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
In-Reply-To: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-crypto@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=1066;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=m1sk2hA+3Nxq6t+0dlLFRrQWhQuwxbCLoMu+SE1/ne0=;
 b=TZtxs0l5jlX/tdV3NkOSVg5cQIp+kbW+dRZwweqy730O0zsLzCsOm4II9vimNB+bVfDYD7VQZ
 IMhKSOjAvzICYluZ190nux/I9bIGUYCpPjlzbR8VFLRxVQD+1RaebNb
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the QMP UFS PHY on the Qualcomm Halliday SoC, which is
compatible with the SM8450 one.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
index 10435a0b5230..a42bba9b550d 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
@@ -28,6 +28,10 @@ properties:
           - enum:
               - qcom,qcs615-qmp-ufs-phy
           - const: qcom,sm6115-qmp-ufs-phy
+      - items:
+          - enum:
+              - qcom,halliday-qmp-ufs-phy
+          - const: qcom,sm8450-qmp-ufs-phy
       - items:
           - enum:
               - qcom,x1e80100-qmp-ufs-phy

-- 
2.56.1

